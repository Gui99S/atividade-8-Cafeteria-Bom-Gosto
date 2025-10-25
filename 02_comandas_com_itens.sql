-- 2) Apresente todas as comandas (código, data, mesa e nome do cliente) e os itens da comanda (código comanda, nome do café, descrição, quantidade, preço unitário e preço total do café) ordenados por data, código da comanda e nome do café.

SELECT 
    c.codigo_comanda AS "Código Comanda",
    c.data_comanda AS "Data",
    c.numero_mesa AS "Mesa",
    c.nome_cliente AS "Cliente",
    card.nome_cafe AS "Nome do Café",
    card.descricao AS "Descrição",
    ic.quantidade AS "Quantidade",
    CONCAT('R$ ', FORMAT(card.preco_unitario, 2)) AS "Preço Unitário",
    CONCAT('R$ ', FORMAT(ic.quantidade * card.preco_unitario, 2)) AS "Preço Total do Café"
FROM comandas c
INNER JOIN itens_comanda ic ON c.codigo_comanda = ic.codigo_comanda
INNER JOIN cardapio card ON ic.codigo_cardapio = card.codigo_cardapio
ORDER BY c.data_comanda, c.codigo_comanda, card.nome_cafe;
