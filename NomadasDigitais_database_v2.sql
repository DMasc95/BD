-- CRIAR A BASE DE DADOS 
CREATE DATABASE IF NOT EXISTS NomadasDigitais;
USE NomadasDigitais;
-- DROP DATABASE NomadasDigitais;

SET SQL_SAFE_UPDATES = 1;

-- CRIAR TABELAS 
CREATE TABLE IF NOT EXISTS Cliente (
	id_cliente INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    nome VARCHAR(100) NOT NULL,
	email VARCHAR(265) NOT NULL,
    país VARCHAR(50) NOT NULL,
    nome_de_utilizador VARCHAR(70) NOT NULL,
    rua VARCHAR(120) NOT NULL,
    código_postal VARCHAR(20) NOT NULL,
    localidade VARCHAR(50) NOT NULL
    );
    
CREATE TABLE IF NOT EXISTS Compra (
	número INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    valor DECIMAL (5,2) NOT NULL,
    método_de_pagamento VARCHAR(50) NOT NULL,
    data_compra DATE NOT NULL,
    tipo_de_compra VARCHAR(50) NOT NULL,
    id_cliente INT NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES Cliente (id_cliente)
    );
    

CREATE TABLE IF NOT EXISTS Catálogo (
	id_catálogo INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    nome VARCHAR(75) NOT NULL,
    data_de_criação DATE NOT NULL,
    data_de_atualização DATE NULL,
    descrição VARCHAR(500) NOT NULL,
    duração TIME NOT NULL,
    preço DECIMAL(5,2) NOT NULL
    );
    
CREATE TABLE IF NOT EXISTS Conteudo (
	id_conteudo INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    formato VARCHAR(7) NOT NULL,
    url VARCHAR(200) NOT NULL,
    origem VARCHAR(100) NOT NULL,
    duração TIME NULL,
    id_catálogo INT NOT NULL,
    FOREIGN KEY (id_catálogo) REFERENCES Catálogo(id_catálogo)
    );
    
CREATE TABLE IF NOT EXISTS Funcionário (
	id_funcionário INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    nome VARCHAR(100) NOT NULL
    );
    
CREATE TABLE IF NOT EXISTS Crítica (
	id_crítica INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    estrelas INT NOT NULL,
    id_cliente INT NOT NULL,
    id_catálogo INT NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente),
    FOREIGN KEY (id_catálogo) REFERENCES Catálogo(id_catálogo)
    );
    
CREATE TABLE IF NOT EXISTS Críticas_Lista (
	id_críticas_lista INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    críticas VARCHAR(500) NULL,
    id_crítica INT NOT NULL,
    FOREIGN KEY (id_crítica) REFERENCES Crítica(id_crítica)
    );

CREATE TABLE IF NOT EXISTS Contacto_Cliente (
	contacto VARCHAR(15) NOT NULL,
    id_cliente INT NOT NULL, 
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
    );
    
CREATE TABLE IF NOT EXISTS Contacto_Funcionário (
	contacto VARCHAR(15) NOT NULL,
    id_funcionário INT NOT NULL,
    FOREIGN KEY (id_funcionário) REFERENCES Funcionário(id_funcionário)
    );



CREATE TABLE IF NOT EXISTS Contem (
	número INT AUTO_INCREMENT NOT NULL,
    id_catálogo INT NOT NULL,
    PRIMARY KEY (número, id_catálogo),
    FOREIGN KEY (número) REFERENCES Compra(número),
    FOREIGN KEY (id_catálogo) REFERENCES Catálogo(id_catálogo)
    );
    
CREATE TABLE IF NOT EXISTS Cria (
	id_funcionário INT NOT NULL,
    id_catálogo INT NOT NULL,
    PRIMARY KEY(id_funcionário, id_catálogo),
    FOREIGN KEY (id_funcionário) REFERENCES Funcionário(id_funcionário),
    FOREIGN KEY (id_catálogo) REFERENCES Catálogo(id_catálogo)
    );
    
CREATE TABLE IF NOT EXISTS Coleta (
	id_funcionário INT NOT NULL,
	id_conteudo INT NOT NULL,
    PRIMARY KEY (id_funcionário, id_conteudo),
    FOREIGN KEY (id_funcionário) REFERENCES Funcionário(id_funcionário),
    FOREIGN KEY (id_conteudo) REFERENCES Conteudo(id_conteudo)
    );
 
    







-- -----------------------------------------------------------------------------------------------------------------

-- CRIAR OS UTILIZADORES
-- Criar o user do criador da empresa
CREATE USER IF NOT EXISTS 'JoaoMoreira'@'%' IDENTIFIED BY 'JMoreira';


-- Criar os utilizadores dos funcionários
CREATE USER IF NOT EXISTS 'AntonioBraga' IDENTIFIED BY 'ABraga';
CREATE USER IF NOT EXISTS 'CamilaBorges' IDENTIFIED BY 'Cborges';
CREATE USER IF NOT EXISTS 'MarcoAlves' IDENTIFIED BY 'MAlves';
CREATE USER IF NOT EXISTS 'LuísaAlmeida' IDENTIFIED BY 'LAlmeida';
CREATE USER IF NOT EXISTS 'LuísCastro' IDENTIFIED BY 'LCastro';
CREATE USER IF NOT EXISTS 'VascoManuel' IDENTIFIED BY 'VManuel';
CREATE USER IF NOT EXISTS 'FilipeCruz' IDENTIFIED BY 'Fcruz';
CREATE USER IF NOT EXISTS 'VitorFerreira' IDENTIFIED BY 'VFerreira';

-- Criar o utilizador do admin da base de dados
CREATE USER IF NOT EXISTS 'adminDB' IDENTIFIED BY 'admin';

-- DAR AS PERMISSÕES PARA CADA UTILIZADOR
GRANT ALL PRIVILEGES ON NomadasDigitais.* TO 'adminDB';

GRANT SELECT, INSERT, UPDATE, DELETE ON NomadasDigitais.* TO 'JoaoMoreira';

GRANT SELECT, INSERT, UPDATE ON NomadasDigitais.Cliente TO 'AntónioBraga';
GRANT SELECT, INSERT, UPDATE ON NomadasDigitais.Cliente TO 'CamilaBorges';
GRANT SELECT, INSERT, UPDATE ON NomadasDigitais.Cliente TO 'MarcoAlves';
GRANT SELECT, INSERT, UPDATE ON NomadasDigitais.Cliente TO 'LuísaAlmeida';
GRANT SELECT, INSERT, UPDATE ON NomadasDigitais.Cliente TO 'LuísCastro';
GRANT SELECT, INSERT, UPDATE ON NomadasDigitais.Cliente TO 'VascoManuel';
GRANT SELECT, INSERT, UPDATE ON NomadasDigitais.Cliente TO 'FilipeCruz';
GRANT SELECT, INSERT, UPDATE ON NomadasDigitais.Cliente TO 'VitorFerreira';


GRANT SELECT, INSERT, UPDATE ON NomadasDigitais.Compra TO 'AntonioBraga';
GRANT SELECT, INSERT, UPDATE ON NomadasDigitais.Compra TO 'CamilaBorges';
GRANT SELECT, INSERT, UPDATE ON NomadasDigitais.Compra TO 'MarcoAlves';
GRANT SELECT, INSERT, UPDATE ON NomadasDigitais.Compra TO 'LuísaAlmeida';
GRANT SELECT, INSERT, UPDATE ON NomadasDigitais.Compra TO 'LuísCastro';
GRANT SELECT, INSERT, UPDATE ON NomadasDigitais.Compra TO 'VascoManuel';
GRANT SELECT, INSERT, UPDATE ON NomadasDigitais.Compra TO 'FilipeCruz';
GRANT SELECT, INSERT, UPDATE ON NomadasDigitais.Compra TO 'VitorFerreira';


GRANT SELECT, INSERT, UPDATE, DELETE ON NomadasDigitais.Catálogo TO 'AntonioBraga';
GRANT SELECT, INSERT, UPDATE, DELETE ON NomadasDigitais.Catálogo TO 'CamilaBorges';
GRANT SELECT, INSERT, UPDATE, DELETE ON NomadasDigitais.Catálogo TO 'MarcoAlves';
GRANT SELECT, INSERT, UPDATE, DELETE ON NomadasDigitais.Catálogo TO 'LuísaAlmeida';
GRANT SELECT, INSERT, UPDATE, DELETE ON NomadasDigitais.Catálogo TO 'LuísCastro';
GRANT SELECT, INSERT, UPDATE, DELETE ON NomadasDigitais.Catálogo TO 'VascoManuel';
GRANT SELECT, INSERT, UPDATE, DELETE ON NomadasDigitais.Catálogo TO 'FilipeCruz';
GRANT SELECT, INSERT, UPDATE, DELETE ON NomadasDigitais.Catálogo TO 'VitorFerreira';


GRANT SELECT, INSERT, UPDATE, DELETE ON NomadasDigitais.Conteudo TO 'AntonioBraga';
GRANT SELECT, INSERT, UPDATE, DELETE ON NomadasDigitais.Conteudo TO 'CamilaBorges';
GRANT SELECT, INSERT, UPDATE, DELETE ON NomadasDigitais.Conteudo TO 'MarcoAlves';
GRANT SELECT, INSERT, UPDATE, DELETE ON NomadasDigitais.Conteudo TO 'LuísaAlmeida';
GRANT SELECT, INSERT, UPDATE, DELETE ON NomadasDigitais.Conteudo TO 'LuísCastro';
GRANT SELECT, INSERT, UPDATE, DELETE ON NomadasDigitais.Conteudo TO 'VascoManuel';
GRANT SELECT, INSERT, UPDATE, DELETE ON NomadasDigitais.Conteudo TO 'FilipeCruz';
GRANT SELECT, INSERT, UPDATE, DELETE ON NomadasDigitais.Conteudo TO 'VitorFerreira';



-- ------------------------------------------------------------------------------------------------------------------------------------------------------

-- POVOAMNETO
ALTER TABLE Cliente AUTO_INCREMENT = 1000;
INSERT INTO Cliente 
	(nome, email, país, nome_de_utilizador, rua, código_postal,  localidade)
    VALUES 
    ('João Temporão', 'joaotemporao67@gmail.com', 'Portugal', 'joaotemporaoFCM', 'Rua da Japoneira', '4749-543', 'Lisboa'),
    ('Maria Amélia', 'mariamaelia@hotmail.com','Portugal', 'melinha1988', 'Avenidade da Verdade', '4769-443', 'Porto'),
    ('Liam Smith', 'liam.smith@example.com', 'Reino Unido', 'liamsmithUK', 'Baker Street', 'NW1 6XE', 'Londres'),
	('Sofia Rossi', 'sofia.rossi@example.it', 'Itália', 'sofiarossiIT', 'Via Roma', '00100', 'Roma'),
	('Carlos Silva', 'carlos.silva@example.com', 'Portugal', 'carlossilva', 'Rua das Flores', '4000-123', 'Coimbra'),
	('Emma Müller', 'emma.mueller@example.de', 'Alemanha', 'emmamullerDE', 'Hauptstrasse', '10115', 'Berlim'),
	('Ana Gómez', 'ana.gomez@example.es', 'Espanha', 'anagomezES', 'Calle del Sol', '28013', 'Madrid'),
	('Pedro Fernandes', 'pedro.fernandes@example.com', 'Portugal', 'pedrofernandes', 'Travessa do Carvalho', '3000-456', 'Évora'),
	('Lucas Dupont', 'lucas.dupont@example.fr', 'França', 'lucasdupontFR', 'Rue de la Paix', '75002', 'Paris'),
	('Inês Carvalho', 'ines.carvalho@example.com', 'Portugal', 'inescarvalho', 'Avenida das Laranjeiras', '2900-789', 'Faro');
    
INSERT INTO Contacto_Cliente
	(id_cliente, contacto)
    VALUES 
    (1000, '967345621'), (1000, '927584938'),
    (1001, '927665212'),
    (1002, '932456788'),
    (1003, '963487722'),
    (1004, '966222131'), (1004,'961234567'),
    (1005, '925634220'), (1005,'930112233'),
    (1006, '928976141'), 
    (1007, '968823451'), (1007, '968001122'),
    (1008, '967809923'),
    (1009, '912354262');


INSERT INTO Compra
	(valor, método_de_pagamento, data_compra, tipo_de_compra, id_cliente)
    VALUES 
    (40.50, 'MBway', '2025-01-15', 'Catálogo', 1000),
	(95.00, 'MBway', '2025-03-10', 'Catálogo', 1000),
	(55.00, 'Cartão', '2025-06-05', 'Catálogo', 1000),
	(25.00, 'Cartão', '2025-02-22', 'Catálogo', 1001),
	(60.00, 'MBway', '2025-04-18', 'Catálogo', 1001),
	(35.00, 'MBway', '2025-08-12', 'Catálogo', 1002),
	(60.00, 'Cartão', '2025-11-09', 'Catálogo', 1002),
	(35.00, 'Cartão', '2025-03-30', 'Catálogo', 1003),
	(60.00, 'MBway', '2025-09-17', 'Catálogo', 1003),
	(93.50, 'MBway', '2025-01-27', 'Catálogo', 1004),
	(22.00, 'Cartão', '2025-05-06', 'Catálogo', 1004),
	(55.50, 'MBway', '2025-07-14', 'Catálogo', 1005),
	(22.00, 'Cartão', '2025-10-20', 'Catálogo', 1005),
	(45.00, 'MBway', '2025-02-02', 'Catálogo', 1006),
	(135.00, 'Cartão', '2025-06-25', 'Catálogo', 1006),
	(30.00, 'MBway', '2025-09-05', 'Catálogo', 1007),
	(35.00, 'Cartão', '2025-11-18', 'Catálogo', 1007),
	(60.00, 'MBway', '2025-01-11', 'Catálogo', 1008),
	(48.50, 'Cartão', '2025-04-22', 'Catálogo', 1008),
	(22.00, 'MBway', '2025-07-03', 'Catálogo', 1009),
	(22.00, 'Cartão', '2025-10-14', 'Catálogo', 1009),
	(45.00, 'MBway', '2025-02-28', 'Catálogo', 1000),
	(25.00, 'Cartão', '2025-05-19', 'Catálogo', 1001),
	(54.00, 'MBway', '2025-08-07', 'Catálogo', 1002),
	(20.00, 'Cartão', '2025-11-02', 'Catálogo', 1003),
	(25.00, 'MBway', '2025-03-15', 'Catálogo', 1004),
	(55.00, 'Cartão', '2025-06-21', 'Catálogo', 1005),
	(35.00, 'MBway', '2025-09-30', 'Catálogo', 1006),
	(28.00, 'Cartão', '2025-01-07', 'Catálogo', 1007);
    
 
INSERT INTO Catálogo 
	(nome, data_de_criação, data_de_atualização, descrição, preço, duração)
    VALUES 
    ('Viagem por Braga', '2023-12-14', '2024-3-25', 'Viagem pela ruas do distrito de Braga e pelos seus pontos históticos', 22.00, '02:30:05'),
	('Roteiro Histórico do Porto', '2024-01-10', '2024-02-01', 'Passeio guiado pelos monumentos históricos do Porto', 18.50, '01:45:00'),
	('Sabores de Lisboa', '2023-11-05', '2024-01-20', 'Experiência gastronómica pelos bairros tradicionais', 30.00, '03:15:00'),
	('Aventura na Serra da Estrela', '2024-02-12', '2024-02-28', 'Caminhada e exploração das paisagens naturais', 45.00, '05:00:00'),
	('Tour Cultural em Coimbra', '2023-09-01', '2023-12-10', 'Visita às universidades e pontos culturais', 20.00, '02:00:00'),
	('Passeio de Barco no Douro', '2024-03-03', '2024-03-15', 'Navegação pelo rio Douro com degustação de vinhos', 55.00, '04:30:00'),
	('Explorando o Alentejo', '2023-10-18', '2024-01-05', 'Roteiro pelas vilas e planícies alentejanas', 25.00, '03:00:00'),
	('Rota dos Castelos', '2024-01-22', '2024-02-10', 'Visita guiada aos principais castelos de Portugal', 35.00, '06:20:00'),
	('Descobrir Sintra', '2024-02-05', '2024-03-01', 'Tour pelos palácios e jardins de Sintra', 28.00, '02:50:00'),
	('Experiência Minhota', '2023-12-01', '2024-02-18', 'Cultura, gastronomia e tradições do Minho', 32.00, '03:40:00');
    

INSERT INTO Crítica
    (estrelas, id_cliente, id_catálogo)
	VALUES
    (4, 1000, 1),
    (5, 1000, 3),
    (4, 1001, 7),
    (5, 1002, 6),
    (3, 1003, 8),
    (4, 1004, 2),
    (5, 1005, 6),
    (3, 1006, 5),
    (5, 1007, 8),
    (4, 1008, 10),
    (2, 1009, 1),
    (5, 1003, 9);

INSERT INTO Críticas_Lista
    (id_crítica, críticas)
VALUES
    (1, 'Experiência muito agradável, recomendo!'),
    (2, NULL),
    (3, 'Passeio muito interessante e bem organizado.'),
    (4, 'Very enjoyable experience, would buy again.'),
    (5, 'Tour ben organizzato, viste spettacolari!'),
    (6, 'Gostei bastante do catálogo, muito completo.'),
    (7, 'Ein wirklich tolles Erlebnis, sehr empfehlenswert.'),
    (8, NULL),
    (9, 'Experiência fantástica, vale muito a pena!'),
    (10, 'Très bonne expérience, très immersive !'),
    (11, NULL),
    (12, 'Tour davvero magico, paesaggi incredibili!');

INSERT INTO Contem 
	(número, id_catálogo)
    VALUES 
    (1, 1),(1,2),
    (2,3),(2,4),(2,5),
    (3,6),
    (4,7),
    (5,10), (5,9),
    (6,8),
    (7,7),(7,8),
    (8,8),
    (9,9), (9,10),
    (10,2),(10,3),(10,4),
    (11,1),
    (12,3),(12,7),
    (13,1),
    (14,5), (14,7),
    (15,5),(15,6),(15,7),(15,8),
    (16,3),
    (17,8),
    (18,9),(18,10),
    (19,3),(19,2),
    (20,1),
    (21,1),
    (22,4),
    (23,7),
    (24,1),(24,10),
    (25,5),
    (26,7),
    (27,6),
    (28,8),
    (29,9);
    

INSERT INTO Funcionário
	(nome)
    VALUES 
    ('Antonio Braga'),
    ('Camila Borges'),
    ('Marco Alves'),
    ('Luísa Almeida'),
    ('Luís Castro'),
    ('Vasco Manuel'),
    ('Filipe Cruz'),
    ('Vitor Ferreira');
    
INSERT INTO Contacto_Funcionário
	(id_funcionário, contacto)
    VALUES
    (1, '965638386'),
	(2, '934567890'), (2, '931224467'),
	(3, '921345678'), (3, '931224466'),
	(4, '969112233'),
	(5, '913998877'),
	(6, '926554433'), (6,'934567896'),
	(7, '964770022'),
	(8, '931224466');
    
INSERT INTO Cria 
	(id_funcionário, id_catálogo)
    VALUES 
    (1,1), (1,3), (1,5),  (1,7), (1,8), (1,9),
    (2,2), (2,4), (2,6), (2,10);
    
    
INSERT INTO Conteudo
	(formato, duração, url, origem, id_catálogo)
    VALUES 
    ('jpeg', NULL, 'https://conteudos.turismo.pt/braga/bom-jesus.jpeg', 'Braga', 1),
    ('mp4', '00:00:45', 'https://conteudos.turismo.pt/braga/centro-historico.mp4', 'Braga', 1),
    ('jpeg', NULL, 'https://conteudos.turismo.pt/porto/ribeira.jpeg', 'Porto', 2),
    ('jpeg', NULL, 'https://conteudos.turismo.pt/porto/se-do-porto.jpeg', 'Porto', 2),
    ('png', NULL, 'https://conteudos.turismo.pt/lisboa/pasteis-belem.png', 'Lisboa', 3),
    ('mp4', '00:01:23', 'https://conteudos.turismo.pt/lisboa/alfama-tour.mp4', 'Lisboa', 3),
    ('jpeg', NULL, 'https://conteudos.turismo.pt/serra-estrela/lagoa-comprida.jpeg', 'Serra da Estrela', 4),
    ('mp4', '00:01:07', 'https://conteudos.turismo.pt/serra-estrela/trilho-montanha.mp4', 'Serra da Estrela', 4),
    ('jpeg', NULL, 'https://conteudos.turismo.pt/coimbra/universidade.jpeg', 'Coimbra', 5),
    ('png', NULL, 'https://conteudos.turismo.pt/coimbra/biblioteca-joanina.png', 'Coimbra', 5),
    ('mp4', '00:05:34',  'https://conteudos.turismo.pt/douro/passeio-barco.mp4', 'Douro', 6),
    ('jpeg', NULL, 'https://conteudos.turismo.pt/douro/vinhas.jpeg', 'Douro', 6),
    ('jpeg', NULL, 'https://conteudos.turismo.pt/alentejo/vila-mourao.jpeg', 'Alentejo', 7),
    ('mp4', '00:00:55', 'https://conteudos.turismo.pt/alentejo/campos-trigo.mp4', 'Alentejo', 7),
    ('jpeg', NULL, 'https://conteudos.turismo.pt/castelos/castelo-obidos.jpeg', 'Óbidos', 8),
    ('jpeg', NULL, 'https://conteudos.turismo.pt/castelos/castelo-guimaraes.jpeg', 'Guimarães', 8),
    ('png', NULL, 'https://conteudos.turismo.pt/sintra/palacio-pena.png', 'Sintra', 9),
    ('mp4', '00:02:45', 'https://conteudos.turismo.pt/sintra/jardins-quinta.mp4', 'Sintra', 9),
    ('jpeg', NULL, 'https://conteudos.turismo.pt/minho/viana-castelo.jpeg', 'Minho', 10),
    ('mp4', '00:03:33', 'https://conteudos.turismo.pt/minho/folclore.mp4', 'Minho', 10);

INSERT INTO Coleta 
	(id_funcionário, id_conteudo)
    VALUES 
    (3,1), (3,2), (3,13), (3,14), (2,15), (3,16),
    (4,3), (4,4), (4,17), (4,18),
    (5,5), (5,6), 
	(6,7), (6,8),
    (7,9), (7,10), (7,19), (7,20),
    (8,11), (8,12);
 

-- -----------------------------------------------------------------------------------------------------------------
-- Atualizar a data_de_atualização automaticamente
CREATE TRIGGER atualiza_data_catálogo
BEFORE UPDATE ON Catálogo
FOR EACH ROW
SET NEW.data_de_atualização = NOW();


-- DROP TRIGGER atualiza_data_catálogo;
    

-- -------------------------------------------------------------------------------------------------------------------
-- SISTEMA DE BACKUPS AUTOMÁTICO MENSAL
SET GLOBAL event_scheduler = ON;

CREATE DATABASE IF NOT EXISTS NomadasDigitais_Backup;

CREATE TABLE IF NOT EXISTS NomadasDigitais_Backup.Cliente_Backup LIKE NomadasDigitais.Cliente;
CREATE TABLE IF NOT EXISTS NomadasDigitais_Backup.Compra_Backup LIKE NomadasDigitais.Compra;
CREATE TABLE IF NOT EXISTS NomadasDigitais_Backup.Catálogo_Backup LIKE NomadasDigitais.Catálogo;
CREATE TABLE IF NOT EXISTS NomadasDigitais_Backup.Conteudo_Backup LIKE NomadasDigitais.Conteudo;
CREATE TABLE IF NOT EXISTS NomadasDigitais_Backup.Funcionário_Backup LIKE NomadasDigitais.Funcionário;
CREATE TABLE IF NOT EXISTS NomadasDigitais_Backup.Crítica_Backup LIKE NomadasDigitais.Crítica;
CREATE TABLE IF NOT EXISTS NomadasDigitais_Backup.Contacto_Cliente_Backup LIKE NomadasDigitais.Contacto_Cliente;
CREATE TABLE IF NOT EXISTS NomadasDigitais_Backup.Contacto_Funcionário_Backup LIKE NomadasDigitais.Contacto_Funcionário;
CREATE TABLE IF NOT EXISTS NomadasDigitais_Backup.Críticas_Lista_Backup LIKE NomadasDigitais.Críticas_Lista;
CREATE TABLE IF NOT EXISTS NomadasDigitais_Backup.Contem_Backup LIKE NomadasDigitais.Contem;
CREATE TABLE IF NOT EXISTS NomadasDigitais_Backup.Cria_Backup LIKE NomadasDigitais.Cria;
CREATE TABLE IF NOT EXISTS NomadasDigitais_Backup.Coleta_Backup LIKE NomadasDigitais.Coleta;

-- DROP EVENT IF EXISTS backupMensal;

DELIMITER $$
CREATE EVENT IF NOT EXISTS backupMensal
ON SCHEDULE EVERY 1 MONTH
STARTS '2025-12-31 23:59:59'
DO
BEGIN
DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    SIGNAL SQLSTATE '45000' set MESSAGE_TEXT = 'Falhou backup mensal';
    ROLLBACK;
  END;
-- Usar transações para não perder dados caso haja erro no insert 
START TRANSACTION;

-- Backup da tabela Cliente
DELETE FROM NomadasDigitais_Backup.Cliente_Backup;
INSERT INTO NomadasDigitais_Backup.Cliente_Backup
SELECT * FROM NomadasDigitais.Cliente;

-- Backup da tabela Compra
DELETE FROM NomadasDigitais_Backup.Compra_Backup;
INSERT INTO NomadasDigitais_Backup.Compra_Backup
SELECT * FROM NomadasDigitais.Compra;

-- Backup da tabela Catálogo
DELETE FROM NomadasDigitais_Backup.Catalogo_Backup;
INSERT INTO NomadasDigitais_Backup.Catalogo_Backup
SELECT * FROM NomadasDigitais.Catálogo;

-- Backup da tabela Conteudo
DELETE FROM NomadasDigitais_Backup.Conteudo_Backup;
INSERT INTO NomadasDigitais_Backup.Conteudo_Backup
SELECT * FROM NomadasDigitais.Conteudo;

-- Backup da tabela Funcionário
DELETE FROM NomadasDigitais_Backup.Funcionario_Backup;
INSERT INTO NomadasDigitais_Backup.Funcionario_Backup
SELECT * FROM NomadasDigitais.Funcionário;

-- Backup da tabela Crítica
DELETE FROM NomadasDigitais_Backup.Critica_Backup;
INSERT INTO NomadasDigitais_Backup.Critica_Backup
SELECT * FROM NomadasDigitais.Crítica;

-- Backup da tabela Contacto_Cliente
DELETE FROM NomadasDigitais_Backup.Contacto_Cliente_Backup;
INSERT INTO NomadasDigitais_Backup.Contacto_Cliente_Backup
SELECT * FROM NomadasDigitais.Contacto_Cliente;

-- Backup da tabela Contacto_Funcionário
DELETE FROM NomadasDigitais_Backup.Contacto_Funcionario_Backup;
INSERT INTO NomadasDigitais_Backup.Contacto_Funcionário_Backup
SELECT * FROM NomadasDigitais.Contacto_Funcionário;

-- Backup da tabela Críticas_Lista
DELETE FROM NomadasDigitais_Backup.Criticas_Lista_Backup;
INSERT INTO NomadasDigitais_Backup.Críticas_Lista_Backup
SELECT * FROM NomadasDigitais.Críticas_Lista;

-- Backup da tabela Contem
DELETE FROM NomadasDigitais_Backup.Contem_Backup;
INSERT INTO NomadasDigitais_Backup.Contem_Backup
SELECT * FROM NomadasDigitais.Contem;

-- Backup da tabela Cria
DELETE FROM NomadasDigitais_Backup.Cria_Backup;
INSERT INTO NomadasDigitais_Backup.Cria_Backup
SELECT * FROM NomadasDigitais.Cria;

-- Backup da tabela Coleta
DELETE FROM NomadasDigitais_Backup.Coleta_Backup;
INSERT INTO NomadasDigitais_Backup.Coleta_Backup
SELECT * FROM NomadasDigitais.Coleta;

-- Confirmar todas as alterações
COMMIT;

END$$
DELIMITER ;



-- SHOW EVENTS FROM NomadasDigitais;




-- ---------------------------------------------------------------------------------------------------------------------------------- 
-- EXEMPLO DE TRANSAÇÃO DE UMA COMPRA 
-- O Cliente João Temporão comprou o catálogo 'Viagem por Braga', deixando uma avaliação de 5 estrelas 


START TRANSACTION;
INSERT INTO Compra 
	(valor, método_de_pagamento, data_compra, tipo_de_compra, id_cliente)
	VALUES
    (22.00, 'MBWay', '2025-12-08', 'Catálogo', 1000);
    
INSERT INTO Contem
	(número, id_catálogo)
    VALUES 
    (LAST_INSERT_ID(),1);
    
INSERT INTO Crítica 
	(estrelas, id_cliente, id_catálogo)
    VALUES 
    (5, 1000, 1);
	
COMMIT;

-- SELECT * FROM Compra WHERE data_compr a= '2025-12-08';

-- ------------------------------------------------------------------------------------------------------------------
-- Deve ser possível receber mensalmente um relatório com os catálogos mais vendidos

-- Este procedimento gera um ficheiro 'relatorio.csv', que todos os meses terá de ser renomeado para ter o mês.
-- Tem, de esquerda para direita, o mês, o id_catálogo, o nome do catálogo e o nº de vendas no mês

-- DROP PROCEDURE gerar_relatorio_catalogos_mensal;
-- DROP EVENT evento_relatorio_catalogos_mensal;

DELIMITER $$
CREATE PROCEDURE gerar_relatorio_catalogos_mensal()
BEGIN
    SELECT DATE_FORMAT(C.data_compra, '%Y-%m') AS mes,
           Ca.id_catálogo,
           Ca.nome,
           COUNT(*) AS total_vendas
		INTO OUTFILE 'C:/ProgramData/MySQL/MySQL Server 9.5/Uploads/relatorio.txt'
		FIELDS TERMINATED BY ','
		ENCLOSED BY '"'
		LINES TERMINATED BY '\n'
		FROM Compra C INNER JOIN Contem Ct 
			ON C.número = Ct.número
			INNER JOIN Catálogo Ca 
				ON Ct.id_catálogo = Ca.id_catálogo
		WHERE YEAR(C.data_compra) = YEAR(CURDATE())
		  AND MONTH(C.data_compra) = MONTH(CURDATE())
		GROUP BY mes, Ca.id_catálogo, Ca.nome
		ORDER BY total_vendas DESC;
END 
$$

CREATE EVENT evento_relatorio_catalogos_mensal
	ON SCHEDULE EVERY 1 MONTH
	STARTS '2026-01-30'
	DO
		CALL gerar_relatorio_catalogos_mensal();

-- ----------------------------------------------------------------------------------------------------------------
-- Saber que funcionários criaram que catálogos
SELECT F.id_funcionário, 
	   F.nome AS nome_funcionário, 
       Ca.id_catálogo, 
       Ca.nome AS nome_catálogo
	FROM Funcionário AS F INNER JOIN Cria AS Cr
		ON Cr.id_funcionário = F.id_funcionário
        INNER JOIN Catálogo AS Ca
			ON Cr.id_catálogo = Ca.id_catálogo;

-- ---------------------------------------------------------------------------------------------------------------------
-- Aceder a todas as compras de um determinado dia
DELIMITER $$
CREATE PROCEDURE compra_do_dia (IN p_data_compra DATE)
BEGIN 
	SELECT * FROM Compra 
	WHERE data_compra = p_data_compra
	ORDER BY data_compra ASC;
	END $$
DELIMITER ;

-- CALL compra_do_dia ('2025-04-18');

-- -------------------------------------------------------------------------------------------------------------------------
-- Aceder aos catálogos e ordená-los por preço, nome, avaliação média, data de criação, duração
DELIMITER $$
CREATE PROCEDURE ordenar_catalogos (IN p_ordem VARCHAR(20))
BEGIN 
	SELECT c.*, AVG(k.estrelas) AS avaliação_média FROM Catálogo c
    LEFT JOIN Crítica k ON k.id_catálogo = c.id_catálogo
    GROUP BY c.id_catálogo
    ORDER BY
        CASE WHEN p_ordem = 'preco_asc' THEN c.preço END ASC,
        CASE WHEN p_ordem = 'preco_desc' THEN c.preço END DESC,
        CASE WHEN p_ordem = 'nome_asc' THEN c.nome END ASC,
        CASE WHEN p_ordem = 'nome_desc' THEN c.nome END DESC,
        CASE WHEN p_ordem = 'data_asc' THEN c.data_de_criação END ASC,
        CASE WHEN p_ordem = 'data_desc' THEN c.data_de_criação END DESC,
        CASE WHEN p_ordem = 'duracao_asc' THEN c.duração END ASC,
        CASE WHEN p_ordem = 'duracao_desc' THEN c.duração END DESC,
        CASE WHEN p_ordem = 'avaliacao_media_asc' THEN AVG(k.estrelas) END ASC,
        CASE WHEN p_ordem = 'avaliacao_media_desc' THEN AVG(k.estrelas) END DESC;
END $$
DELIMITER ;

-- CALL ordenar_catalogos ('avaliacao_media_asc')

-- ---------------------------------------------------------------------------------------------
-- Aceder aos catálogos e filtrá-los por preço, avaliação média, data de criação, duração
-- o HAVING é como se fosse o WHERE, mas pode ser usado depois do group by

DELIMITER $$ 
CREATE PROCEDURE filtrar_catalogos (IN p_filtro VARCHAR(20), IN p_selecao VARCHAR(30))
BEGIN
	SELECT c.*, AVG(k.estrelas) AS avaliação_média FROM Catálogo c
    LEFT JOIN Crítica k ON k.id_catálogo = c.id_catálogo 
    GROUP BY c.id_catálogo
    HAVING
		(p_filtro = 'preco' AND c.preço < p_selecao) 
		OR (p_filtro = 'data_de_criacao' AND c.data_de_criação = p_selecao) 
		OR (p_filtro = 'duracao' AND c.duração = p_selecao) 
		OR (p_filtro = 'avaliacao_media' AND avaliação_média = p_selecao); 

END $$		
DELIMITER ;

-- CALL filtrar_catalogos ('preco', '35.00'); 

-- -------------------------------------------------------------------------------------------------------------
-- TOP N Clientes com mais dinheiro gasto 
DELIMITER $$
CREATE PROCEDURE top_N_clientes(IN p_N INT)
BEGIN
    SELECT c.id_cliente, c.nome, SUM(co.valor) AS total_pago FROM Cliente AS c
    INNER JOIN Compra AS co ON co.id_cliente = c.id_cliente
    GROUP BY c.id_cliente
    ORDER BY total_pago DESC
    LIMIT p_N;
END $$
DELIMITER ;

CALL top_N_clientes (5);

-- ------------------------------
-- Ordenar as compras 
DELIMITER $$
CREATE PROCEDURE compras_ordenadas()
BEGIN
	SELECT * FROM Compra
    ORDER BY data_compra DESC;
END $$
DELIMITER ;

-- CALL compras_ordenadas();

-- -----------------------
-- Obter a avaliação média de um catálogo
DELIMITER $$
CREATE PROCEDURE avaliacao_media()
BEGIN
	SELECT Catálogo.id_catálogo, Catálogo.nome,
		   AVG(Crítica.estrelas) as media FROM Catálogo
    JOIN Crítica ON Catálogo.id_catálogo = Crítica.id_catálogo
    GROUP BY Catálogo.id_catálogo, Catálogo.nome;
END $$
DELIMITER ;

-- CALL avaliacao_media();



