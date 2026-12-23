<?php
// Inclua depois de buscar.php em toda página de administrador.
// Só o cargo 2 (Admin) passa; qualquer outra pessoa volta para o login.
if (($_SESSION['cargo'] ?? null) != 2) {
    header("Location: ../php/telalogin.php");
    exit;
}
