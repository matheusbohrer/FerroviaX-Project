<?php
require_once "../php/buscar.php";

header("Content-Type: application/json; charset=utf-8");

$acao = $_GET['acao'] ?? '';

// Criar e apagar estações é só para administradores (cargo 2).
if (in_array($acao, ['salvar_estacao', 'deletar_estacao'], true) && ($_SESSION['cargo'] ?? null) != 2) {
  http_response_code(403);
  echo json_encode(["erro" => "Sem permissão"]);
  exit;
}

switch ($acao) {
  case 'listar_estacoes':
    $sql = "SELECT * FROM estacoes";
    $res = $conn->query($sql);
    echo json_encode($res->fetch_all(MYSQLI_ASSOC));
    break;

  case 'listar_rotas':
    $rotas = $conn->query("SELECT * FROM rotas ORDER BY id")->fetch_all(MYSQLI_ASSOC);
    $stmt = $conn->prepare("SELECT e.id, e.nome, e.latitude, e.longitude, re.ordem
                            FROM rota_estacoes re
                            JOIN estacoes e ON e.id = re.id_estacao
                            WHERE re.id_rota = ?
                            ORDER BY re.ordem");
    foreach ($rotas as &$rota) {
      $stmt->bind_param("i", $rota['id']);
      $stmt->execute();
      $rota['estacoes'] = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
    }
    unset($rota);
    echo json_encode($rotas);
    break;

  case 'salvar_estacao':
    $nome = $_POST['nome'];
    $lat = $_POST['lat'];
    $lng = $_POST['lng'];
    $stmt = $conn->prepare("INSERT INTO estacoes (nome, latitude, longitude) VALUES (?, ?, ?)");
    $stmt->bind_param("sdd", $nome, $lat, $lng);
    $stmt->execute();
    echo json_encode(["status" => "ok"]);
    break;

  case 'deletar_estacao':
    $id = $_POST['id'];
    $stmt = $conn->prepare("DELETE FROM estacoes WHERE id = ?");
    $stmt->bind_param("i", $id);
    $stmt->execute();
    echo json_encode(["status" => "deleted"]);
    break;

  default:
    echo json_encode(["erro" => "Ação inválida"]);
}

