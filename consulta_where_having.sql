-- =====================================================================
-- WHERE    -> escolhe quais LINHAS entram na conta
-- GROUP BY -> junta linhas parecidas num grupo (para contar, somar, etc.)
-- HAVING   -> escolhe quais GRUPOS ficam no resultado
--
-- Lembrete: WHERE filtra ANTES de agrupar, HAVING filtra DEPOIS.
-- =====================================================================


-- ---------------------------------------------------------------------
-- 1. WHERE  (filtrar linhas)
-- ---------------------------------------------------------------------

-- Produtos de almoço, do mais caro ao mais barato
SELECT nome, preco
FROM produtos
WHERE categoria = 'Almoço'
ORDER BY preco DESC;

-- Produtos de 5 a 15 reais que não são sobremesa
SELECT nome, categoria, preco
FROM produtos
WHERE preco BETWEEN 5 AND 15
  AND categoria <> 'Sobremesa';

-- Pedidos de um mês e ano específicos (seus pedidos vão de jan a out de 2023)
SELECT id, idcliente, datahorapedido
FROM pedidos
WHERE strftime('%Y-%m', datahorapedido) = '2023-10';

-- Pedidos que já foram entregues
SELECT id, idcliente, status
FROM pedidos
WHERE status = 'Entregue';

-- Clientes sem e-mail cadastrado (o banco guarda 'Sem email')
SELECT nome, telefone
FROM clientes
WHERE email = 'Sem email';

-- Clientes com nome começando com J
SELECT nome, email
FROM clientes
WHERE nome LIKE 'J%';


-- ---------------------------------------------------------------------
-- 2. GROUP BY  (agrupar e calcular)
-- COUNT = contar | SUM = somar | AVG = média | MIN = menor | MAX = maior
-- ---------------------------------------------------------------------

-- Quantos produtos tem em cada categoria, e o preço médio
SELECT categoria, COUNT(*) AS qtd_produtos, ROUND(AVG(preco), 2) AS preco_medio,
MIN(preco)  AS mais_barato,
MAX(preco)  AS mais_caro

FROM produtos
GROUP BY categoria
ORDER BY qtd_produtos DESC;

-- Quantos pedidos em cada mês
SELECT strftime('%Y-%m', datahorapedido) AS mes, COUNT(*) AS total_pedidos
FROM pedidos
GROUP BY mes
ORDER BY mes;

-- Quantos pedidos cada cliente fez (quem não pediu aparece com 0)

SELECT c.nome, COUNT(p.id) AS total_pedidos
FROM clientes c
LEFT JOIN pedidos p
ON c.id = p.idcliente
GROUP BY c.id
ORDER BY total_pedidos DESC;

-- Produtos mais vendidos
-- quantidade = unidades vendidas | precounitario = valor da linha do pedido

SELECT pr.nome,SUM(ip.quantidade) AS unidades_vendidas, SUM(ip.precounitario) AS faturamento
FROM itenspedidos ip
JOIN produtos pr
ON pr.id = ip.idproduto
GROUP BY pr.id, pr.nome
ORDER BY unidades_vendidas DESC;

-- Quantos pedidos em cada status

SELECT status, COUNT(*) AS total_pedidos
FROM pedidos
GROUP BY status
ORDER BY total_pedidos DESC;


-- ---------------------------------------------------------------------
-- 3. HAVING  (filtrar grupos)
-- Use quando o filtro depende de COUNT, SUM, AVG.
-- ---------------------------------------------------------------------

-- Categorias com mais de 3 produtos
SELECT categoria, COUNT(*) AS qtd_produtos
FROM produtos
GROUP BY categoria
HAVING COUNT(*) > 3;

-- Clientes com 20 pedidos ou mais

SELECT c.nome, COUNT(p.id) AS total_pedidos
FROM clientes c
JOIN pedidos p
ON c.id = p.idcliente
GROUP BY c.id, c.nome
HAVING COUNT(p.id) >= 20
ORDER BY total_pedidos DESC;



-- ---------------------------------------------------------------------
-- 4. WHERE + GROUP BY + HAVING juntos
-- ---------------------------------------------------------------------

-- Em outubro, quais produtos foram pedidos 2 vezes ou mais?

--   WHERE  -> fica só com pedidos de outubro
--   GROUP  -> agrupa por produto
--   HAVING -> fica só quem apareceu 2 vezes ou mais

SELECT pr.nome,
    COUNT(*) AS vezes_em_outubro
FROM pedidos p
JOIN itenspedidos ip ON p.id = ip.idpedido
JOIN produtos pr     ON pr.id = ip.idproduto
WHERE strftime('%m', p.datahorapedido) = '10'
GROUP BY pr.id, pr.nome
HAVING COUNT(*) >= 2
ORDER BY vezes_em_outubro DESC;

-- Categorias de almoço e bebidas com preço médio acima de 5

SELECT categoria, ROUND(AVG(preco), 2) AS preco_medio
FROM produtos
WHERE categoria IN ('Almoço', 'Bebidas')
GROUP BY categoria
HAVING AVG(preco) > 5
ORDER BY preco_medio DESC;


-- ---------------------------------------------------------------------
-- 5. SUBQUERY (uma consulta dentro de outra)
-- ---------------------------------------------------------------------

-- Produtos mais caros que a média
-- (a consulta de dentro calcula a média, a de fora usa o resultado)

SELECT nome, preco
FROM produtos
WHERE preco > 
  (SELECT AVG(preco) FROM produtos)
ORDER BY preco DESC;

-- Clientes que já fizeram algum pedido
SELECT nome
FROM clientes
WHERE id IN (SELECT idcliente FROM pedidos);

-- Clientes que nunca fizeram pedido
SELECT nome
FROM clientes
WHERE id NOT IN (SELECT idcliente FROM pedidos);
