-- 1) Faça uma listagem do cardápio ordenada por nome

SELECT 
    codigo_cardapio AS "Código",
    nome_cafe AS "Nome do Café",
    descricao AS "Descrição",
    CONCAT('R$ ', FORMAT(preco_unitario, 2)) AS "Preço Unitário"
FROM cardapio
ORDER BY nome_cafe;
