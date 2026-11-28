

-- ---------------------------------------------------------------------
-- 0. INSERIR DADOS NOVOS
-- ---------------------------------------------------------------------

INSERT INTO Clientes (ID, Nome, Telefone, Email, Endereco)
VALUES
  (28, 'João Santos',    '215555678', 'joao.santos@email.com',    'Avenida Principal, 456, Cidade B'),
  (29, 'Carla Ferreira', '315557890', 'carla.ferreira@email.com', 'Travessa das Ruas, 789, Cidade C'),
  (30, 'Camila Mendes',  '115559012', 'camila.mendes@email.com',  'Rua das Flores, 120, Cidade A'),
  (31, 'Rodrigo Alves',  '115553344', 'rodrigo.alves@email.com',  'Rua do Comércio, 55, Cidade A'),
  (32, 'Beatriz Lima',   '215557766', 'beatriz.lima@email.com',   'Avenida Central, 980, Cidade B'),
  (33, 'Rafael Souza',   '215551122', 'rafael.souza@email.com',   'Rua do Sol, 31, Cidade B'),
  (34, 'Fernanda Rocha', '315554455', 'fernanda.rocha@email.com', 'Alameda dos Ipês, 202, Cidade C'),
  (35, 'Lucas Martins',  '315558899', 'lucas.martins@email.com',  'Rua da Paz, 77, Cidade C'),
  (36, 'Juliana Pires',  '115556677', 'juliana.pires@email.com',  'Praça da Matriz, 10, Cidade A'),
  (37, 'Thiago Barros',  '215559900', 'thiago.barros@email.com',  'Rua Nova, 415, Cidade B');

-- Esses clientes ainda não fizeram pedidos. Isso ajuda a ver
-- o LEFT JOIN e o FULL JOIN mostrando NULL (vazio).

-- Produto novo que ninguém pediu ainda (ajuda a ver o RIGHT JOIN)

INSERT INTO Produtos (ID, Nome, Descricao, Preco, Categoria)
VALUES (31, 'Lasanha à Bolonhesa', 'Deliciosa lasanha caseira com molho bolonhesa', 12.50, 'Almoço');


-- ---------------------------------------------------------------------
-- 1. INNER JOIN
-- Mostra só quem aparece nas DUAS tabelas.
-- Exemplo: só os clientes que têm pedido.
-- ---------------------------------------------------------------------

SELECT *
FROM clientes c
INNER JOIN pedidos p
ON c.id = p.idcliente;

-- Msm coisa, escolhendo só algumas colunas

SELECT c.nome, p.id, p.datahorapedido
FROM clientes c
INNER JOIN pedidos p
ON c.id = p.idcliente;


-- ---------------------------------------------------------------------
-- 2. LEFT JOIN
-- Mostra TODOS da tabela da esquerda (clientes), tendo pedido ou não.
-- Quem não tem pedido aparece com NULL.
-- ---------------------------------------------------------------------

SELECT c.nome, p.id
FROM clientes c
LEFT JOIN pedidos p
ON c.id = p.idcliente;

-- Só os clientes que nunca fizeram pedido
SELECT c.nome
FROM clientes c
LEFT JOIN pedidos p
ON c.id = p.idcliente
WHERE p.id IS NULL;

-- Todos os clientes, mostrando o pedido só se foi em outubro
-- (o filtro do mês fica no ON, assim ninguém some da lista)
SELECT c.nome, p.id
FROM clientes c
LEFT JOIN pedidos p
ON c.id = p.idcliente
AND strftime('%m', p.datahorapedido) = '10';

-- Clientes que NÃO fizeram pedido em setembro
SELECT c.nome, x.id
FROM clientes c
LEFT JOIN
(
    SELECT p.id, p.idcliente
    FROM pedidos p
    WHERE strftime('%m', p.datahorapedido) = '09'
) x
ON c.id = x.idcliente
WHERE x.idcliente IS NULL;


-- ---------------------------------------------------------------------
-- 3. RIGHT JOIN
-- Igual ao LEFT, mas ao contrário: mostra TODOS da tabela da direita
-- (produtos), tendo sido vendido ou não.
-- ---------------------------------------------------------------------

-- (itenspedidos não tem coluna id; a chave dela é idpedido + idproduto)
SELECT pr.nome, ip.idpedido, ip.idproduto
FROM itenspedidos AS ip
RIGHT JOIN Produtos AS pr
ON pr.id = ip.idproduto;

-- Só os produtos que nunca foram vendidos
SELECT pr.nome
FROM itenspedidos AS ip
RIGHT JOIN Produtos AS pr
ON pr.id = ip.idproduto
WHERE ip.idpedido IS NULL;

-- Todos os produtos, mostrando as vendas só de outubro
SELECT pr.nome, x.idproduto, x.idpedido
FROM (
    SELECT ip.idpedido, ip.idproduto
    FROM pedidos p
    JOIN itenspedidos ip
    ON p.id = ip.idpedido
    WHERE strftime('%m', p.DataHoraPedido) = '10'
) x
RIGHT JOIN produtos pr
ON pr.id = x.idproduto;


-- ---------------------------------------------------------------------
-- 4. FULL JOIN
-- Mostra TUDO dos dois lados, mesmo o que não tem par.
-- ---------------------------------------------------------------------

SELECT c.nome, p.id
FROM clientes c
FULL JOIN pedidos p
ON c.id = p.idcliente;

-- Só pedidos sem cliente
SELECT c.nome, p.id
FROM clientes c
FULL JOIN pedidos p
ON c.id = p.idcliente
WHERE c.id IS NULL;

-- Só clientes sem pedido
SELECT c.nome, p.id
FROM clientes c
FULL JOIN pedidos p
ON c.id = p.idcliente
WHERE p.id IS NULL;


-- ---------------------------------------------------------------------
-- 5. EXTRA: clientes que pediram em janeiro
-- Na versão antiga, o "=" só funciona se houver UM cliente.
-- Com IN funciona para vários.
-- ---------------------------------------------------------------------

SELECT nome
FROM clientes
WHERE id IN (
    SELECT idcliente
    FROM pedidos
    WHERE strftime('%m', datahorapedido) = '01'
);
