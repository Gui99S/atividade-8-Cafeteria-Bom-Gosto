# ☕ Cafeteria BomGosto - Sistema de Controle de Vendas

## Descrição do Projeto

A cafeteria BomGosto deseja controlar as suas vendas de café através de um sistema de comandas. Este projeto contém os scripts SQL necessários para implementar e consultar o banco de dados da cafeteria.

## Funcionalidades Implementadas

1. **Cardápio Ordenado** - Listagem do cardápio ordenada por nome.
2. **Comandas Detalhadas** - Comandas com itens ordenados por data, código e nome do café.
3. **Comandas com Total** - Lista de comandas com valor total ordenadas por data.
4. **Comandas Múltiplas** - Comandas que possuem mais de um tipo de café.
5. **Faturamento Diário** - Total de faturamento por data ordenado por data.


## 🚀 Como Executar

### Ordem de Execução:

1. **Execute primeiro:** `00_estrutura_banco.sql`
   - Cria as tabelas e insere dados de exemplo.

2. **Execute os scripts das questões na ordem desejada:**
   - `01_cardapio_ordenado.sql`
   - `02_comandas_com_itens.sql`
   - `03_comandas_valor_total.sql`
   - `04_comandas_multiplos_cafes.sql`
   - `05_faturamento_por_data.sql`


## 🗄️ Estrutura do Banco de Dados

### Tabelas:

#### CARDAPIO
- `codigo_cardapio` (PK) - Código único do café
- `nome_cafe` (UNIQUE) - Nome único do café
- `descricao` - Descrição da composição
- `preco_unitario` - Preço unitário do café

#### COMANDAS
- `codigo_comanda` (PK) - Código único da comanda
- `data_comanda` - Data da venda
- `numero_mesa` - Número da mesa
- `nome_cliente` - Nome do cliente

#### ITENS_COMANDA
- `codigo_comanda` (PK, FK) - Referência à comanda
- `codigo_cardapio` (PK, FK) - Referência ao café
- `quantidade` - Quantidade vendida

