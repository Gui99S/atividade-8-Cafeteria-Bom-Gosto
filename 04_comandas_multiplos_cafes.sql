-- 4) Faça a mesma listagem das comandas da questão anterior (3), mas traga apenas as comandas que possuem mais do que um tipo de café na comanda

SELECT 
    c.codigo_comanda AS "Código Comanda",
    c.data_comanda AS "Data",
    c.numero_mesa AS "Mesa",
    c.nome_cliente AS "Cliente",
    CONCAT('R$ ', FORMAT(SUM(ic.quantidade * card.preco_unitario), 2)) AS "Valor Total da Comanda",
    COUNT(DISTINCT ic.codigo_cardapio) AS "Tipos de Café"
FROM comandas c
INNER JOIN itens_comanda ic ON c.codigo_comanda = ic.codigo_comanda
INNER JOIN cardapio card ON ic.codigo_cardapio = card.codigo_cardapio
GROUP BY c.codigo_comanda, c.data_comanda, c.numero_mesa, c.nome_cliente
HAVING COUNT(DISTINCT ic.codigo_cardapio) > 1
ORDER BY c.data_comanda;
