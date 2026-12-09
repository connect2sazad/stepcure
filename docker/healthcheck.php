<?php
try {
    $db = new mysqli(getenv('DB_HOST'), getenv('DB_USERNAME'), getenv('DB_PASSWORD'), getenv('DB_DATABASE'));
    $db->query('SELECT 1');
    $socket = fsockopen('127.0.0.1', 80, $errno, $error, 2);
    if (!$socket) exit(1);
    fclose($socket);
} catch (Throwable $e) { exit(1); }
