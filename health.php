<?php
header('Content-Type: application/json');

if (isset($_GET['db']) && $_GET['db'] === '1') {
    require_once __DIR__ . '/config.php';
    $res = $conn->query('SELECT COUNT(*) AS categories_count FROM categories');
    if ($res && $res->num_rows > 0) {
        $row = $res->fetch_assoc();
        echo json_encode(array(
            'status' => 'ok',
            'driver' => defined('DB_DRIVER') ? DB_DRIVER : 'unknown',
            'categories_count' => (int)($row['categories_count'] ?? 0),
        ));
        exit;
    }
    http_response_code(500);
    echo json_encode(array(
        'status' => 'error',
        'error' => $conn->error ?: 'Database check failed',
    ));
    exit;
}

echo json_encode(array('status' => 'ok'));
