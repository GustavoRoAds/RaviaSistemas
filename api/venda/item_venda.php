<?php
header('Content-Type: application/json; charset=utf-8');

session_start();

if (empty($_SESSION['usuario_id'])) {
    http_response_code(401);
    echo json_encode(['erro' => 'Sessão expirada']);
    exit;
}

// Os itens são gravados junto com a venda pela API venda.php.
http_response_code(405);
echo json_encode(['erro' => 'Utilize a API de vendas para registrar os itens']);
exit;
