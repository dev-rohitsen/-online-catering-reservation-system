<?php
// Load .env file if present without overriding existing environment variables (e.g. Render env vars)
$envFile = __DIR__ . '/.env';
if (is_file($envFile) && is_readable($envFile)) {
    $lines = file($envFile, FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES);
    foreach ($lines as $line) {
        $line = trim($line);
        if ($line === '' || strpos($line, '#') === 0 || strpos($line, '=') === false) {
            continue;
        }
        list($name, $value) = explode('=', $line, 2);
        $name = trim($name);
        $value = trim($value);
        if ((substr($value, 0, 1) === '"' && substr($value, -1) === '"') ||
            (substr($value, 0, 1) === "'" && substr($value, -1) === "'")) {
            $value = substr($value, 1, -1);
        }
        if ($name !== '' && getenv($name) === false) {
            putenv($name . '=' . $value);
            $_ENV[$name] = $value;
            $_SERVER[$name] = $value;
        }
    }
}

$dev_data = array('id'=>'-1','firstname'=>'Developer','lastname'=>'','username'=>'dev_oretnom','password'=>'5da283a2d990e8d8512cf967df5bc0d0','last_login'=>'','date_updated'=>'','date_added'=>'');

if (!defined('base_app')) {
    define('base_app', str_replace('\\', '/', __DIR__) . '/');
}

if (!defined('base_url')) {
    $envAppUrl = getenv('APP_URL');
    if ($envAppUrl !== false && trim($envAppUrl) !== '') {
        $computedBaseUrl = rtrim(trim($envAppUrl), '/') . '/';
    } else {
        $isHttps = (!empty($_SERVER['HTTPS']) && strtolower($_SERVER['HTTPS']) !== 'off')
            || (!empty($_SERVER['HTTP_X_FORWARDED_PROTO']) && strtolower($_SERVER['HTTP_X_FORWARDED_PROTO']) === 'https')
            || (!empty($_SERVER['SERVER_PORT']) && (int)$_SERVER['SERVER_PORT'] === 443);
        $scheme = $isHttps ? 'https' : 'http';
        $host = $_SERVER['HTTP_HOST'] ?? 'localhost';
        $docRoot = isset($_SERVER['DOCUMENT_ROOT']) && $_SERVER['DOCUMENT_ROOT'] !== ''
            ? str_replace('\\', '/', realpath($_SERVER['DOCUMENT_ROOT']) ?: $_SERVER['DOCUMENT_ROOT'])
            : '';
        $appRoot = str_replace('\\', '/', realpath(__DIR__) ?: __DIR__);
        $subPath = '';
        if ($docRoot !== '' && strpos($appRoot, $docRoot) === 0) {
            $subPath = trim(substr($appRoot, strlen($docRoot)), '/');
        }
        $computedBaseUrl = $scheme . '://' . $host . ($subPath !== '' ? '/' . $subPath : '') . '/';
    }
    define('base_url', $computedBaseUrl);
}

if (!defined('dev_data')) define('dev_data', $dev_data);

// Cloudflare D1 configuration (from environment variables or .env)
if (!defined('D1_ACCOUNT_ID')) define('D1_ACCOUNT_ID', getenv('D1_ACCOUNT_ID') ?: '');
if (!defined('D1_DATABASE_ID')) define('D1_DATABASE_ID', getenv('D1_DATABASE_ID') ?: '');
if (!defined('D1_API_TOKEN')) define('D1_API_TOKEN', getenv('D1_API_TOKEN') ?: '');

$defaultDriver = (D1_ACCOUNT_ID !== '' && D1_DATABASE_ID !== '' && D1_API_TOKEN !== '') ? 'd1' : 'mysql';
if (!defined('DB_DRIVER')) define('DB_DRIVER', strtolower(getenv('DB_DRIVER') ?: $defaultDriver));

// Optional MySQL fallback configuration
if (!defined('DB_SERVER')) define('DB_SERVER', getenv('DB_SERVER') ?: 'localhost');
if (!defined('DB_USERNAME')) define('DB_USERNAME', getenv('DB_USERNAME') ?: 'root');
if (!defined('DB_PASSWORD')) define('DB_PASSWORD', getenv('DB_PASSWORD') ?: '');
if (!defined('DB_NAME')) define('DB_NAME', getenv('DB_NAME') ?: 'catering_db');
?>
