<?php
if (!defined('DB_SERVER')) {
    require_once(__DIR__ . '/../initialize.php');
}

/**
 * Result wrapper mimicking mysqli_result for Cloudflare D1 REST API responses.
 */
class D1Result {
    private $rows = array();
    private $position = 0;
    public $num_rows = 0;

    public function __construct(array $rows = array()) {
        $this->rows = array_values($rows);
        $this->num_rows = count($this->rows);
    }

    public function fetch_assoc() {
        if ($this->position >= $this->num_rows) {
            return null;
        }
        return $this->rows[$this->position++];
    }

    public function fetch_array($mode = 3) {
        $assoc = $this->fetch_assoc();
        if ($assoc === null) {
            return null;
        }
        if ($mode === 1) { // MYSQLI_ASSOC
            return $assoc;
        }
        $numeric = array_values($assoc);
        if ($mode === 2) { // MYSQLI_NUM
            return $numeric;
        }
        // MYSQLI_BOTH (default)
        return array_merge($numeric, $assoc);
    }

    public function fetch_all($mode = 2) {
        if ($mode === 1) { // MYSQLI_ASSOC
            return $this->rows;
        }
        return array_map('array_values', $this->rows);
    }

    public function data_seek($offset = 0) {
        $offset = (int)$offset;
        if ($offset >= 0 && $offset <= $this->num_rows) {
            $this->position = $offset;
            return true;
        }
        return false;
    }

    public function free() {}
    public function close() {}
}

/**
 * Connection wrapper mimicking mysqli over Cloudflare D1 HTTP REST API.
 */
class D1Connection {
    private $accountId;
    private $databaseId;
    private $apiToken;

    public $error = '';
    public $errno = 0;
    public $insert_id = 0;
    public $affected_rows = 0;

    public function __construct($accountId, $databaseId, $apiToken) {
        $this->accountId = $accountId;
        $this->databaseId = $databaseId;
        $this->apiToken = $apiToken;
    }

    public function real_escape_string($str) {
        $str = (string)$str;
        return str_replace(
            array('\\', "\0", "\n", "\r", "'", '"'),
            array('\\\\', '\\0', '\\n', '\\r', "\\'", '\\"'),
            $str
        );
    }

    public function query($sql) {
        $this->error = '';
        $this->errno = 0;
        $this->insert_id = 0;
        $this->affected_rows = 0;

        $translatedSql = self::translateSql($sql);
        $url = 'https://api.cloudflare.com/client/v4/accounts/'
            . rawurlencode($this->accountId)
            . '/d1/database/'
            . rawurlencode($this->databaseId)
            . '/query';

        $payload = json_encode(array('sql' => $translatedSql));
        $responseBody = false;
        $httpCode = 0;

        if (function_exists('curl_init')) {
            $ch = curl_init($url);
            curl_setopt_array($ch, array(
                CURLOPT_RETURNTRANSFER => true,
                CURLOPT_POST => true,
                CURLOPT_POSTFIELDS => $payload,
                CURLOPT_HTTPHEADER => array(
                    'Authorization: Bearer ' . $this->apiToken,
                    'Content-Type: application/json',
                ),
                CURLOPT_TIMEOUT => 30,
                CURLOPT_CONNECTTIMEOUT => 10,
            ));
            $responseBody = curl_exec($ch);
            if ($responseBody === false) {
                $this->error = 'D1 request failed: ' . curl_error($ch);
                $this->errno = curl_errno($ch);
                curl_close($ch);
                return false;
            }
            $httpCode = (int)curl_getinfo($ch, CURLINFO_HTTP_CODE);
            curl_close($ch);
        } else {
            $context = stream_context_create(array(
                'http' => array(
                    'method' => 'POST',
                    'header' => "Authorization: Bearer {$this->apiToken}\r\nContent-Type: application/json\r\n",
                    'content' => $payload,
                    'timeout' => 30,
                    'ignore_errors' => true,
                ),
            ));
            $responseBody = @file_get_contents($url, false, $context);
            if ($responseBody === false) {
                $this->error = 'D1 HTTP stream request failed';
                $this->errno = 1;
                return false;
            }
        }

        $decoded = json_decode($responseBody, true);
        if (!is_array($decoded) || empty($decoded['success'])) {
            $errMsg = 'Cloudflare D1 error';
            if (isset($decoded['errors'][0]['message'])) {
                $errMsg = $decoded['errors'][0]['message'];
                $this->errno = (int)($decoded['errors'][0]['code'] ?? 1);
            } elseif ($httpCode >= 400) {
                $errMsg = 'HTTP ' . $httpCode . ': ' . $responseBody;
                $this->errno = $httpCode;
            }
            $this->error = $errMsg;
            return false;
        }

        $stmtResult = $decoded['result'][0] ?? array();
        if (isset($stmtResult['meta'])) {
            $this->insert_id = (int)($stmtResult['meta']['last_row_id'] ?? 0);
            $this->affected_rows = (int)($stmtResult['meta']['changes'] ?? 0);
        }

        $isSelect = (bool)preg_match('/^\s*(SELECT|PRAGMA|WITH|EXPLAIN)\b/i', $translatedSql)
            || (bool)preg_match('/\bRETURNING\b/i', $translatedSql);

        if ($isSelect) {
            $rows = isset($stmtResult['results']) && is_array($stmtResult['results'])
                ? $stmtResult['results']
                : array();
            return new D1Result($rows);
        }

        return true;
    }

    public function close() {
        // Stateless HTTP connection
    }

    /**
     * Translate legacy MySQL queries used by this app into SQLite/D1-compatible SQL
     * while preserving string literal semantics (including MySQL backslash escapes).
     */
    public static function translateSql($sql) {
        $sql = trim((string)$sql);
        $tokens = self::tokenizeSql($sql);
        $out = '';

        foreach ($tokens as $tok) {
            if ($tok['type'] === 'single_quote') {
                $out .= self::mysqlLiteralToSqlite($tok['value']);
            } elseif ($tok['type'] === 'double_quote' || $tok['type'] === 'backtick') {
                $out .= $tok['value'];
            } else {
                $seg = $tok['value'];
                $seg = preg_replace('/\brand\s*\(\s*\)/i', 'RANDOM()', $seg);
                $out .= $seg;
            }
        }

        // Convert unix_timestamp(expr) -> CAST(strftime('%s', replace(expr, 'T', ' ')) AS INTEGER)
        $out = self::replaceFunctionCalls($out, 'unix_timestamp', function ($arg) {
            return "CAST(strftime('%s', replace(" . $arg . ", 'T', ' ')) AS INTEGER)";
        });

        // Convert md5('literal') -> '<md5hex>' if present in SQL
        $out = self::replaceFunctionCalls($out, 'md5', function ($arg) {
            $trimmed = trim($arg);
            if (strlen($trimmed) >= 2 && $trimmed[0] === "'" && substr($trimmed, -1) === "'") {
                $inner = str_replace("''", "'", substr($trimmed, 1, -1));
                return "'" . md5($inner) . "'";
            }
            return 'md5(' . $arg . ')';
        });

        // Convert MySQL INSERT [IGNORE] INTO table SET col1 = val1, col2 = val2 -> INSERT ... (cols) VALUES (vals)
        if (preg_match('/^\s*INSERT\s+(?:(IGNORE)\s+)?INTO\s+([`"\w.]+)\s+SET\s+(.+)$/is', $out, $m)) {
            $ignore = !empty($m[1]) ? 'OR IGNORE ' : '';
            $table = $m[2];
            $assignments = self::splitTopLevelCommas($m[3]);
            $cols = array();
            $vals = array();
            foreach ($assignments as $assign) {
                $eqPos = self::findTopLevelChar($assign, '=');
                if ($eqPos !== false) {
                    $cols[] = trim(substr($assign, 0, $eqPos));
                    $vals[] = trim(substr($assign, $eqPos + 1));
                }
            }
            if (!empty($cols)) {
                $out = "INSERT {$ignore}INTO {$table} (" . implode(', ', $cols) . ") VALUES (" . implode(', ', $vals) . ")";
            }
        }

        return $out;
    }

    private static function tokenizeSql($sql) {
        $len = strlen($sql);
        $tokens = array();
        $buf = '';
        $i = 0;

        while ($i < $len) {
            $ch = $sql[$i];

            if ($ch === "'") {
                if ($buf !== '') {
                    $tokens[] = array('type' => 'code', 'value' => $buf);
                    $buf = '';
                }
                $start = $i++;
                while ($i < $len) {
                    if ($sql[$i] === '\\' && $i + 1 < $len) {
                        $i += 2;
                        continue;
                    }
                    if ($sql[$i] === "'") {
                        if ($i + 1 < $len && $sql[$i + 1] === "'") {
                            $i += 2;
                            continue;
                        }
                        $i++;
                        break;
                    }
                    $i++;
                }
                $tokens[] = array('type' => 'single_quote', 'value' => substr($sql, $start, $i - $start));
            } elseif ($ch === '"' || $ch === '`') {
                if ($buf !== '') {
                    $tokens[] = array('type' => 'code', 'value' => $buf);
                    $buf = '';
                }
                $quote = $ch;
                $start = $i++;
                while ($i < $len) {
                    if ($sql[$i] === '\\' && $i + 1 < $len) {
                        $i += 2;
                        continue;
                    }
                    if ($sql[$i] === $quote) {
                        $i++;
                        break;
                    }
                    $i++;
                }
                $tokens[] = array('type' => ($quote === '"' ? 'double_quote' : 'backtick'), 'value' => substr($sql, $start, $i - $start));
            } else {
                $buf .= $ch;
                $i++;
            }
        }

        if ($buf !== '') {
            $tokens[] = array('type' => 'code', 'value' => $buf);
        }
        return $tokens;
    }

    private static function mysqlLiteralToSqlite($literal) {
        $inner = substr($literal, 1, -1);
        $len = strlen($inner);
        $decoded = '';
        $i = 0;

        while ($i < $len) {
            $ch = $inner[$i];
            if ($ch === "'" && $i + 1 < $len && $inner[$i + 1] === "'") {
                $decoded .= "'";
                $i += 2;
                continue;
            }
            if ($ch === '\\' && $i + 1 < $len) {
                $next = $inner[$i + 1];
                switch ($next) {
                    case '\\': $decoded .= '\\'; break;
                    case "'":  $decoded .= "'"; break;
                    case '"':  $decoded .= '"'; break;
                    case 'n':  $decoded .= "\n"; break;
                    case 'r':  $decoded .= "\r"; break;
                    case 't':  $decoded .= "\t"; break;
                    case '0':  $decoded .= "\0"; break;
                    default:   $decoded .= $next; break;
                }
                $i += 2;
                continue;
            }
            $decoded .= $ch;
            $i++;
        }

        return "'" . str_replace("'", "''", $decoded) . "'";
    }

    private static function replaceFunctionCalls($sql, $funcName, callable $replacer) {
        $pattern = '/\b' . preg_quote($funcName, '/') . '\s*\(/i';
        $offset = 0;
        while (preg_match($pattern, $sql, $m, PREG_OFFSET_CAPTURE, $offset)) {
            $matchStart = $m[0][1];
            if (self::isInsideQuotes($sql, $matchStart)) {
                $offset = $matchStart + strlen($m[0][0]);
                continue;
            }
            $argsStart = $matchStart + strlen($m[0][0]);
            $depth = 1;
            $i = $argsStart;
            $len = strlen($sql);
            $inQuote = null;
            while ($i < $len && $depth > 0) {
                $c = $sql[$i];
                if ($inQuote !== null) {
                    if ($c === $inQuote) {
                        if ($i + 1 < $len && $sql[$i + 1] === $inQuote) {
                            $i += 2;
                            continue;
                        }
                        $inQuote = null;
                    }
                } else {
                    if ($c === "'" || $c === '"' || $c === '`') {
                        $inQuote = $c;
                    } elseif ($c === '(') {
                        $depth++;
                    } elseif ($c === ')') {
                        $depth--;
                    }
                }
                $i++;
            }
            if ($depth !== 0) {
                break;
            }
            $argStr = substr($sql, $argsStart, $i - 1 - $argsStart);
            $replacement = $replacer($argStr);
            $sql = substr($sql, 0, $matchStart) . $replacement . substr($sql, $i);
            $offset = $matchStart + strlen($replacement);
        }
        return $sql;
    }

    private static function isInsideQuotes($sql, $pos) {
        $inQuote = null;
        for ($i = 0; $i < $pos; $i++) {
            $c = $sql[$i];
            if ($inQuote !== null) {
                if ($c === $inQuote) {
                    if ($i + 1 < $pos && $sql[$i + 1] === $inQuote) {
                        $i++;
                        continue;
                    }
                    $inQuote = null;
                }
            } elseif ($c === "'" || $c === '"' || $c === '`') {
                $inQuote = $c;
            }
        }
        return $inQuote !== null;
    }

    private static function splitTopLevelCommas($str) {
        $parts = array();
        $len = strlen($str);
        $depth = 0;
        $inQuote = null;
        $start = 0;
        for ($i = 0; $i < $len; $i++) {
            $c = $str[$i];
            if ($inQuote !== null) {
                if ($c === $inQuote) {
                    if ($i + 1 < $len && $str[$i + 1] === $inQuote) {
                        $i++;
                        continue;
                    }
                    $inQuote = null;
                }
            } else {
                if ($c === "'" || $c === '"' || $c === '`') {
                    $inQuote = $c;
                } elseif ($c === '(') {
                    $depth++;
                } elseif ($c === ')') {
                    $depth = max(0, $depth - 1);
                } elseif ($c === ',' && $depth === 0) {
                    $parts[] = substr($str, $start, $i - $start);
                    $start = $i + 1;
                }
            }
        }
        $parts[] = substr($str, $start);
        return $parts;
    }

    private static function findTopLevelChar($str, $target) {
        $len = strlen($str);
        $depth = 0;
        $inQuote = null;
        for ($i = 0; $i < $len; $i++) {
            $c = $str[$i];
            if ($inQuote !== null) {
                if ($c === $inQuote) {
                    if ($i + 1 < $len && $str[$i + 1] === $inQuote) {
                        $i++;
                        continue;
                    }
                    $inQuote = null;
                }
            } else {
                if ($c === "'" || $c === '"' || $c === '`') {
                    $inQuote = $c;
                } elseif ($c === '(') {
                    $depth++;
                } elseif ($c === ')') {
                    $depth = max(0, $depth - 1);
                } elseif ($c === $target && $depth === 0) {
                    return $i;
                }
            }
        }
        return false;
    }
}

class DBConnection {
    private $host = DB_SERVER;
    private $username = DB_USERNAME;
    private $password = DB_PASSWORD;
    private $database = DB_NAME;

    public $conn;

    public function __construct() {
        if (!isset($this->conn)) {
            if (defined('DB_DRIVER') && DB_DRIVER === 'd1') {
                if (D1_ACCOUNT_ID === '' || D1_DATABASE_ID === '' || D1_API_TOKEN === '') {
                    echo 'Cloudflare D1 credentials are not configured.';
                    exit;
                }
                $this->conn = new D1Connection(D1_ACCOUNT_ID, D1_DATABASE_ID, D1_API_TOKEN);
            } else {
                if (function_exists('mysqli_report')) {
                    mysqli_report(MYSQLI_REPORT_OFF);
                }
                $this->conn = new mysqli($this->host, $this->username, $this->password, $this->database);
                if (!$this->conn || $this->conn->connect_error) {
                    echo 'Cannot connect to database server';
                    exit;
                }
            }
        }
    }

    public function __destruct() {
        if ($this->conn) {
            $this->conn->close();
        }
    }
}
?>
