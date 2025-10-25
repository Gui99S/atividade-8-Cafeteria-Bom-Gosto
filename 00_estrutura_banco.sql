-- CAFETERIA BOM GOSTO - ESTRUTURA DO BANCO DE DADOS

-- ====================================================
-- CRIAÇÃO DAS TABELAS

-- Tabela para armazenar o cardápio de cafés
CREATE TABLE cardapio (
    codigo_cardapio INT PRIMARY KEY,
    nome_cafe VARCHAR(100) UNIQUE NOT NULL,
    descricao TEXT,
    preco_unitario DECIMAL(10,2) NOT NULL
);

-- Tabela para armazenar as comandas
CREATE TABLE comandas (
    codigo_comanda INT PRIMARY KEY,
    data_comanda DATE NOT NULL,
    numero_mesa INT NOT NULL,
    nome_cliente VARCHAR(100) NOT NULL
);

-- Tabela para armazenar os itens de cada comanda
CREATE TABLE itens_comanda (
    codigo_comanda INT,
    codigo_cardapio INT,
    quantidade INT NOT NULL,
    PRIMARY KEY (codigo_comanda, codigo_cardapio),
    FOREIGN KEY (codigo_comanda) REFERENCES comandas(codigo_comanda),
    FOREIGN KEY (codigo_cardapio) REFERENCES cardapio(codigo_cardapio)
);

-- ====================================================
-- INSERÇÃO DE DADOS DE EXEMPLO

-- Inserindo dados no cardápio
INSERT INTO cardapio (codigo_cardapio, nome_cafe, descricao, preco_unitario) VALUES
(1, 'Café Americano', 'Café puro extraído com água quente', 4.50),
(2, 'Café com Leite', 'Café com leite vaporizado', 5.00),
(3, 'Cappuccino', 'Café expresso com leite vaporizado e espuma', 6.50),
(4, 'Café Expresso', 'Café concentrado extraído sob pressão', 3.50),
(5, 'Latte', 'Café expresso com muito leite vaporizado', 7.00),
(6, 'Macchiato', 'Café expresso marcado com espuma de leite', 6.00),
(7, 'Mocha', 'Café com chocolate e chantilly', 8.00),
(8, 'Frappé', 'Café gelado batido com gelo', 7.50),
(9, 'Café Coado', 'Café tradicional coado na hora', 3.00);

-- Inserindo comandas de exemplo
INSERT INTO comandas (codigo_comanda, data_comanda, numero_mesa, nome_cliente) VALUES
(101, '2025-10-20', 1, 'Fulano'),
(102, '2025-10-20', 3, 'Ciclano'),
(103, '2025-10-21', 2, 'Beltrano'),
(104, '2025-10-21', 5, 'Sicrano'),
(105, '2025-10-22', 4, 'Fulana'),
(106, '2025-10-22', 1, 'Ciclana'),
(107, '2025-10-23', 6, 'Beltrana'),
(108, '2025-10-23', 2, 'Sicrana'),
(109, '2025-10-24', 7, 'João');

-- Inserindo itens das comandas
INSERT INTO itens_comanda (codigo_comanda, codigo_cardapio, quantidade) VALUES
-- Comanda 101 (Fulano) - 2 itens
(101, 1, 2),  -- 2 Café Americano
(101, 3, 1),  -- 1 Cappuccino

-- Comanda 102 (Ciclano) - 1 item
(102, 2, 3),  -- 3 Café com Leite

-- Comanda 103 (Beltrano) - 3 itens
(103, 4, 1),  -- 1 Café Expresso
(103, 5, 2),  -- 2 Latte
(103, 7, 1),  -- 1 Mocha

-- Comanda 104 (Sicrano) - 1 item
(104, 6, 2),  -- 2 Macchiato

-- Comanda 105 (Fulana) - 2 itens
(105, 1, 1),  -- 1 Café Americano
(105, 2, 2),  -- 2 Café com Leite

-- Comanda 106 (Ciclana) - 1 item
(106, 3, 4),  -- 4 Cappuccino

-- Comanda 107 (Beltrana) - 3 itens
(107, 4, 2),  -- 2 Café Expresso
(107, 5, 1),  -- 1 Latte
(107, 6, 1),  -- 1 Macchiato

-- Comanda 108 (Sicrana) - 2 itens
(108, 8, 1),  -- 1 Frappé
(108, 9, 2),  -- 2 Café Coado

-- Comanda 109 (João) - 1 item
(109, 7, 3);  -- 3 Mocha