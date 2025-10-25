-- 5) Qual o total de faturamento por data? Ordene por data esta consulta

SELECT 
    c.data_comanda AS "Data",
    COUNT(DISTINCT c.codigo_comanda) AS "Número de Comandas",
    SUM(ic.quantidade) AS "Total de Itens Vendidos",
    CONCAT('R$ ', FORMAT(SUM(ic.quantidade * card.preco_unitario), 2)) AS "Faturamento Total"
FROM comandas c
INNER JOIN itens_comanda ic ON c.codigo_comanda = ic.codigo_comanda
INNER JOIN cardapio card ON ic.codigo_cardapio = card.codigo_cardapio
GROUP BY c.data_comanda
ORDER BY c.data_comanda;
