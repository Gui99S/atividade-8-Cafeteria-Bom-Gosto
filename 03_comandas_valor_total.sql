-- 3) Liste todas as comandas (código, data, mesa e nome do cliente)  mais uma coluna com o valor total da comanda. Ordene por data esta listagem

SELECT 
    c.codigo_comanda AS "Código Comanda",
    c.data_comanda AS "Data",
    c.numero_mesa AS "Mesa",
    c.nome_cliente AS "Cliente",
    CONCAT('R$ ', FORMAT(SUM(ic.quantidade * card.preco_unitario), 2)) AS "Valor Total da Comanda"
FROM comandas c
INNER JOIN itens_comanda ic ON c.codigo_comanda = ic.codigo_comanda
INNER JOIN cardapio card ON ic.codigo_cardapio = card.codigo_cardapio
GROUP BY c.codigo_comanda, c.data_comanda, c.numero_mesa, c.nome_cliente
ORDER BY c.data_comanda;
