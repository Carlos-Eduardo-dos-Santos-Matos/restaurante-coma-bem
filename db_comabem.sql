CREATE DATABASE IF NOT EXISTS coma_bem;
USE coma_bem;

DROP TABLE IF EXISTS tb_avalliacao;
DROP TABLE IF EXISTS tb_restaurante;

CREATE TABLE tb_restaurante (
    id_restaurante INT            PRIMARY KEY AUTO_INCREMENT,
    nm_restaurante  VARCHAR(100)  NOT NULL,
    rst_latitude    DECIMAL(10,8) NOT NULL,
    st_longitute    DECIMAL(10,8) NOT NULL,
    tp_culinaria    VARCHAR(100)  NOT NULL
);

CREATE TABLE tb_avalliacao (
    id_avalliacao      INT          PRIMARY KEY AUTO_INCREMENT,
    nm_prato           VARCHAR(100) NOT NULL,
    ft_prato           VARCHAR(225) NOT NULL,
    vf_recomendacao    TINYINT      NOT NULL CHECK (vf_recomendacao BETWEEN 1 AND 5),
    fk_int_restaurante INT          NOT NULL,
    CONSTRAINT fk_restaurante
        FOREIGN KEY (fk_int_restaurante)
        REFERENCES tb_restaurante(id_restaurante)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

INSERT INTO tb_restaurante (nm_restaurante, rst_latitude, st_longitute, tp_culinaria) VALUES
    ('Sakura Sushi',        -23.5505, -46.6333, 'Japonesa'),
    ('La Trattoria',        -22.9068, -43.1729, 'Italiana'),
    ('Maison Francaise',    -25.4284, -49.2733, 'Francesa'),
    ('Tokyo Ramen',         -19.9167, -43.9345, 'Japonesa'),
    ('Ristorante Toscana',  -30.0346, -51.2177, 'Italiana');

INSERT INTO tb_avalliacao (nm_prato, ft_prato, vf_recomendacao, fk_int_restaurante) VALUES
    ('Temaki de Salmao',    'fotos/temaki_salmao.jpg',  5, 1),
    ('Spaghetti Carbonara', 'fotos/carbonara.jpg',      4, 2),
    ('Crepe Suzette',       'fotos/crepe_suzette.jpg',  5, 3),
    ('Ramen Tonkotsu',      'fotos/ramen_tonkotsu.jpg', 4, 4),
    ('Risotto ai Funghi',   'fotos/risotto_funghi.jpg', 3, 5);

SELECT * FROM tb_restaurante;

SELECT
    r.nm_restaurante,
    r.tp_culinaria,
    a.nm_prato,
    a.ft_prato,
    a.vf_recomendacao
FROM tb_avalliacao a
INNER JOIN tb_restaurante r ON a.fk_int_restaurante = r.id_restaurante;

SELECT
    r.nm_restaurante,
    a.nm_prato,
    a.vf_recomendacao
FROM tb_avalliacao a
INNER JOIN tb_restaurante r ON a.fk_int_restaurante = r.id_restaurante
WHERE a.vf_recomendacao >= 4
ORDER BY a.vf_recomendacao DESC;

UPDATE tb_restaurante
SET tp_culinaria = 'Japonesa Contemporanea'
WHERE id_restaurante = 1;

UPDATE tb_avalliacao
SET vf_recomendacao = 5
WHERE id_avalliacao = 5;


DELETE FROM tb_avalliacao
WHERE id_avalliacao = 3;

DELETE FROM tb_restaurante
WHERE id_restaurante = 5;


-- Criação dos usuários do banco de dados
CREATE USER IF NOT EXISTS 'dev_comabem'@'localhost'     IDENTIFIED BY 'SenhaForteDev123!';
CREATE USER IF NOT EXISTS 'suporte_comabem'@'localhost' IDENTIFIED BY 'SenhaForteSup456!';

-- Nível Hierárquico 1: Desenvolvedor (Privilégios Totais de CRUD)
GRANT SELECT, INSERT, UPDATE, DELETE ON *.* TO 'dev_comabem'@'localhost';

-- Nível Hierárquico 2: Suporte (Privilégio Apenas de Leitura/Consulta)
GRANT SELECT ON *.* TO 'suporte_comabem'@'localhost';

-- Aplicar as alterações de privilégios
FLUSH PRIVILEGES;