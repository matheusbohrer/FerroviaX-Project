SET NAMES utf8mb4;
CREATE DATABASE ferroviax CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ferroviax;

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

CREATE TABLE `itinerario` (
  `id_itinerario` int NOT NULL,
  `id_usuario` int NOT NULL,
  `id_trem` int NOT NULL,
  `dia_itinerario` date NOT NULL,
  `horario_itinerario` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `sensores` (
  `id_sensor` int NOT NULL,
  `tipo_sensor` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `local_sensor` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `data_sensor` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `sensores` (`id_sensor`, `tipo_sensor`, `local_sensor`, `data_sensor`) VALUES
(1, 'sensor de temperatura', 'terminal 1', '2023-10-15');

CREATE TABLE `trem` (
  `id_trem` INT NOT NULL AUTO_INCREMENT,
  `nome_maquinista` VARCHAR(50) NOT NULL,
  `destino` VARCHAR(100) NOT NULL,
  `horario` TIME NOT NULL,
  PRIMARY KEY (`id_trem`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


CREATE TABLE `usuario` (
  `pk_usuario` int NOT NULL,
  `nome_usuario` varchar(50) DEFAULT NULL,
  `email_usuario` varchar(50) DEFAULT NULL,
  `senha_usuario` varchar(200) DEFAULT NULL,
  `foto_usuario` varchar(255) DEFAULT NULL,
  `cargo` int DEFAULT '1',
  `linha_maquinista` varchar(50) DEFAULT 'Nenhuma',
  `horario_maquinista` varchar(50) DEFAULT 'Nenhum',
  `indentificador` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

ALTER TABLE `usuario`
  ADD PRIMARY KEY (`pk_usuario`);

ALTER TABLE `usuario`
  MODIFY `pk_usuario` int NOT NULL AUTO_INCREMENT;

CREATE TABLE alertas (
    id_alerta INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(255) NOT NULL,
    descricao TEXT NOT NULL,
    linha VARCHAR(120) NOT NULL,
    tipo VARCHAR(50) NOT NULL,
    data_alerta DATETIME NOT NULL
);

CREATE TABLE alertas_recebidos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  fk_usuario INT,
  fk_alerta INT,
  titulo VARCHAR(200),
  descricao TEXT,
  linha VARCHAR(100),
  tipo VARCHAR(50),
  data_recebido DATETIME
);

CREATE TABLE avaliacoes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fk_usuario INT NOT NULL,
    estrelas INT NOT NULL,
    comentario TEXT,
    data_avaliacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (fk_usuario) REFERENCES usuario(pk_usuario) ON DELETE CASCADE
);

CREATE TABLE suporte (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fk_usuario INT NOT NULL,
    assunto VARCHAR(200) NOT NULL,
    mensagem TEXT NOT NULL,
    data_envio DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'Aberto',
    FOREIGN KEY (fk_usuario) REFERENCES usuario(pk_usuario) ON DELETE CASCADE
);

-- Contas de demonstração. A senha das três é "ferroviax".
INSERT INTO `usuario` (`pk_usuario`, `nome_usuario`, `email_usuario`, `senha_usuario`, `foto_usuario`, `cargo`, `linha_maquinista`, `horario_maquinista`, `indentificador`) VALUES
(1, 'admin', 'admin@example.com', '$2y$10$04BeDlVdWhI0wj1SXy/Y3eDN8NipY.ODrnM432YIfaIXW/msHptSe', 'uploads/foto_12_1758981995.png', 2, 'Nenhuma', 'Nenhum', NULL),
(2, 'usuario', 'usuario@example.com', '$2y$10$04BeDlVdWhI0wj1SXy/Y3eDN8NipY.ODrnM432YIfaIXW/msHptSe', 'uploads/foto_12_1758981995.png', 1, 'Nenhuma', 'Nenhum', NULL),
(3, 'maquinista1', 'maquinista1@example.com', '$2y$10$04BeDlVdWhI0wj1SXy/Y3eDN8NipY.ODrnM432YIfaIXW/msHptSe', 'uploads/foto_12_1758981995.png', 3, 'Linha Azul', '08:00 - 16:00', 1);

ALTER TABLE `itinerario`
  ADD PRIMARY KEY (`id_itinerario`),
  ADD KEY `id_usuario` (`id_usuario`),
  ADD KEY `id_trem` (`id_trem`);

ALTER TABLE `sensores`
  ADD PRIMARY KEY (`id_sensor`);


ALTER TABLE `itinerario`
  MODIFY `id_itinerario` int NOT NULL AUTO_INCREMENT;

ALTER TABLE `sensores`
  MODIFY `id_sensor` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;


ALTER TABLE `itinerario`
  ADD CONSTRAINT `itinerario_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`pk_usuario`),
  ADD CONSTRAINT `itinerario_ibfk_2` FOREIGN KEY (`id_trem`) REFERENCES `trem` (`id_trem`);

ALTER TABLE alertas_recebidos
  ADD CONSTRAINT fk_receb_user FOREIGN KEY (fk_usuario) REFERENCES usuario(pk_usuario) ON DELETE CASCADE,
  ADD CONSTRAINT fk_receb_alerta FOREIGN KEY (fk_alerta) REFERENCES alertas(id_alerta) ON DELETE CASCADE;

COMMIT;


