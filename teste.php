<?php

require 'conection.php';

$stmt = $pdo->query(
    'SELECT * FROM produtos'
);
$produtos = $stmt->fetchAll();

