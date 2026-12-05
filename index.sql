-- Active: 1794528481055@@127.0.0.1@3306@alucar
CREATE DATABASE pdo_lojs;

USE pdo_lojs;

CREATE TABLE produtos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL
);

INSERT INTO produtos (nome, preco)
VALUES
('monitor', 271.00),
('teclado', 100.00);

SELECT * FROM produtos LIMIT 100;
