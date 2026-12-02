<?php
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "bd2526"; // Confirma se este é o nome da tua base de dados

// Criar a conexão
$conn = new mysqli($servername, $username, $password, $dbname);

// Verificar se deu erro
if ($conn->connect_error) {
    die("Falha na conexão: " . $conn->connect_error);
}

// Suporte para acentos e caracteres especiais
$conn->set_charset("utf8");
?>