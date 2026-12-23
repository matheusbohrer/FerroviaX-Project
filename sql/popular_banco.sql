-- Dados de demonstração. Rode depois de ferroviax.sql e trem.sql.
SET NAMES utf8mb4;
USE ferroviax;

-- Mais dois maquinistas (senha: "ferroviax")
INSERT INTO usuario
    (nome_usuario, email_usuario, senha_usuario, foto_usuario, cargo, linha_maquinista, horario_maquinista, indentificador)
VALUES
    ('maquinista2', 'maquinista2@example.com', '$2y$10$04BeDlVdWhI0wj1SXy/Y3eDN8NipY.ODrnM432YIfaIXW/msHptSe', 'uploads/foto_12_1758981995.png', 3, 'Linha Verde', '10:00 - 18:00', 2),
    ('maquinista3', 'maquinista3@example.com', '$2y$10$04BeDlVdWhI0wj1SXy/Y3eDN8NipY.ODrnM432YIfaIXW/msHptSe', 'uploads/foto_12_1758981995.png', 3, 'Linha Vermelha', '12:00 - 20:00', 3);

INSERT INTO trem (nome_maquinista, destino, horario) VALUES
    ('maquinista1', 'Curitiba', '08:00:00'),
    ('maquinista2', 'Belo Horizonte', '10:30:00'),
    ('maquinista3', 'Natal', '12:15:00');

INSERT INTO sensores (tipo_sensor, local_sensor, data_sensor) VALUES
    ('Umidade', 'Terminal 1', '2025-11-03'),
    ('Luz', 'Terminal 2', '2025-11-10');

INSERT INTO alertas (titulo, descricao, linha, tipo, data_alerta) VALUES
    ('Atraso na Linha Azul', 'Trens com 15 minutos de atraso por manutenção na via.', 'Linha Azul', 'Atraso', '2025-11-24 08:10:00'),
    ('Linha Verde normalizada', 'Circulação normal em todas as estações.', 'Linha Verde', 'Aviso', '2025-11-24 09:45:00');

INSERT INTO suporte (fk_usuario, assunto, mensagem) VALUES
    (2, 'Horário do trem', 'O horário da Linha Vermelha mudou?');
