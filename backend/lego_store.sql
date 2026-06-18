CREATE DATABASE IF NOT EXISTS lego_store;
USE lego_store;

CREATE TABLE clientes(
id_cliente INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
cpf VARCHAR(20),
telefone VARCHAR(20),
email VARCHAR(100),
cidade VARCHAR(100)
);

CREATE TABLE produtos(
id_produto INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
tema VARCHAR(50),
faixa_etaria VARCHAR(20),
pecas INT,
preco DECIMAL(10,2),
estoque INT,
ano_lancamento INT
);

CREATE TABLE pedidos(
id_pedido INT AUTO_INCREMENT PRIMARY KEY,
id_cliente INT,
id_produto INT,
quantidade INT,
data_pedido DATE,
valor_total DECIMAL(10,2),
FOREIGN KEY(id_cliente)
REFERENCES clientes(id_cliente),
FOREIGN KEY(id_produto)
REFERENCES produtos(id_produto)
);

//<--! SELECT + WHERE
SELECT *
FROM produtos
WHERE tema='Star Wars';


SELECT
clientes.nome,
produtos.nome,
pedidos.quantidade,
pedidos.valor_total
FROM pedidos
INNER JOIN clientes
ON pedidos.id_cliente=clientes.id_cliente
INNER JOIN produtos
ON pedidos.id_produto=produtos.id_produto;s
--!INNER JOIN

SELECT
produtos.nome,
pedidos.quantidade
FROM produtos
LEFT JOIN pedidos
ON produtos.id_produto=pedidos.id_produto;
--!--!LEFT JOIN

--!RIGHT JOIN
SELECT
produtos.nome,
pedidos.id_pedido
FROM produtos
RIGHT JOIN pedidos
ON produtos.id_produto=pedidos.id_produto;

GROUP BY--!
SELECT
tema,
COUNT(*) AS quantidade
FROM produtos
GROUP BY tema;

--! HAVING 
SELECT
tema,
COUNT(*) AS quantidade
FROM produtos
GROUP BY tema
HAVING COUNT(*)>=1;

--! Subconsulta
SELECT
nome,
preco
FROM produtos
WHERE preco>
(
SELECT AVG(preco)
FROM produtos
);