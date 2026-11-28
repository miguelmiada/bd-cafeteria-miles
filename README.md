# Painel da Cafeteria

Dashboard interativo feito a partir dos exercícios de SQL que fiz sobre o banco de uma cafeteria.

![Print do painel da cafeteria](docs/print-painel.png)

## Sobre o projeto

Depois de concluir o curso de SQL da Alura (Joins, Views e Transações), quis ver os dados ganharem forma. Escrevi as consultas, entendi como os números se conectam e transformei tudo em um painel visual, com filtros que recalculam todos os gráficos.

## O que o painel mostra

- Faturamento, total de pedidos, ticket médio e clientes ativos
- Produto mais vendido
- Pedidos e faturamento por mês
- Faturamento por categoria
- Top 10 produtos por unidades vendidas
- Pedidos por hora do dia e por dia da semana
- Pedidos por status
- Top 10 clientes, com ordenação por coluna
- Filtros por mês, categoria e status
- Tema claro e escuro automático, responsivo para celular

## Tecnologias

- SQL (SQLite): JOIN, GROUP BY, HAVING e subqueries
- HTML, CSS e JavaScript
- Chart.js para os gráficos
- Vercel para a publicação

## Estrutura da pasta

| Arquivo | Descrição |
| --- | --- |
| `index.html` | O painel (página única) |
| `Cafe.db` | Banco SQLite com clientes, produtos, pedidos e itens |
| `consultas_joins.sql` | Exercícios de INNER, LEFT, RIGHT e FULL JOIN |
| `consulta_where_having.sql` | Exercícios de WHERE, GROUP BY, HAVING e subqueries |
| `docs/print-painel.png` | Imagem usada neste README |


## Observações

- Os dados são uma base de exemplo, com pedidos de janeiro a outubro de 2023
- Os dados do painel estão embutidos no `index.html` como uma cópia do `Cafe.db`. Ele não lê o banco ao vivo, então mudanças no banco exigem gerar o HTML de novo
- No banco, a coluna `precounitario` guarda o valor total da linha do pedido (preço × quantidade)
- `RIGHT JOIN` e `FULL JOIN` exigem SQLite 3.39 ou mais novo
- O dashboard foi gerado com a ajuda do Claude, a IA da Anthropic. Os exercícios e as consultas SQL são meus

## Autor

Miguel Miada
