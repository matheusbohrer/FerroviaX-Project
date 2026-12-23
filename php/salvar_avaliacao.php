<?php
require_once "buscar.php";

if (!isset($_POST['estrelas']) || !isset($_SESSION['usuario_id'])) {
    exit("erro");
}

$estrelas = intval($_POST['estrelas']);
$user_id  = $_SESSION['usuario_id'];

$stmt = $conn->prepare("INSERT INTO avaliacoes (fk_usuario, estrelas) VALUES (?, ?)");
$stmt->bind_param("ii", $user_id, $estrelas);
$stmt->execute();

echo "ok";