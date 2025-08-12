-- =====================================================
-- SISTEMA DE CONTROLE DE VENDAS - ORACLE DATABASE
-- =====================================================

-- Tabela Cliente
CREATE TABLE cliente (
    cod_clie NUMBER(4) PRIMARY KEY,
    nome_clie VARCHAR2(20) NOT NULL,
    endereco VARCHAR2(30),
    cidade VARCHAR2(15),
    cep CHAR(8),
    uf CHAR(2),
    cnpj CHAR(16),
    ie CHAR(12)
);

-- Tabela Vendedor
CREATE TABLE vendedor (
    cod_ven NUMBER(4) PRIMARY KEY,
    nome_ven VARCHAR2(20) NOT NULL,
    salario_fixo NUMBER(10,2),
    comissao CHAR(1)
);

-- Tabela Produto
CREATE TABLE produto (
    cod_prod NUMBER(4) PRIMARY KEY,
    unidade VARCHAR2(3),
    descricao VARCHAR2(20),
    val_unit NUMBER(8,2)
);

-- Tabela Pedido
CREATE TABLE pedido (
    num_pedido NUMBER(4) PRIMARY KEY,
    pr_entrega NUMBER(3) NOT NULL,
    cod_clie NUMBER(4),
    cod_ven NUMBER(4),
    CONSTRAINT fk_pedido_cliente FOREIGN KEY (cod_clie) REFERENCES cliente(cod_clie),
    CONSTRAINT fk_pedido_vendedor FOREIGN KEY (cod_ven) REFERENCES vendedor(cod_ven)
);

-- Tabela Item_Pedido
CREATE TABLE item_pedido (
    num_pedido NUMBER(4),
    cod_prod NUMBER(4),
    quant NUMBER(8,2),
    CONSTRAINT pk_item_pedido PRIMARY KEY (num_pedido, cod_prod),
    CONSTRAINT fk_item_pedido FOREIGN KEY (num_pedido) REFERENCES pedido(num_pedido),
    CONSTRAINT fk_item_produto FOREIGN KEY (cod_prod) REFERENCES produto(cod_prod)
);

-- NOVAS TABELAS SUGERIDAS

-- Tabela CATEGORIA
CREATE TABLE categoria (
    cod_categoria NUMBER(4) PRIMARY KEY,
    nome_categoria VARCHAR2(30) NOT NULL,
    descricao_categoria VARCHAR2(100),
    ativo CHAR(1) DEFAULT 'S' CHECK (ativo IN ('S', 'N')),
    data_cadastro DATE DEFAULT SYSDATE
);

-- Tabela ESTOQUE
CREATE TABLE estoque (
    cod_estoque NUMBER(10) PRIMARY KEY,
    cod_prod NUMBER(4) NOT NULL,
    tipo_movimento CHAR(1) NOT NULL CHECK (tipo_movimento IN ('E', 'S')),
    quantidade NUMBER(10,2) NOT NULL,
    data_movimento DATE DEFAULT SYSDATE,
    observacao VARCHAR2(100),
    saldo_anterior NUMBER(10,2),
    saldo_atual NUMBER(10,2),
    CONSTRAINT fk_estoque_produto FOREIGN KEY (cod_prod) REFERENCES produto(cod_prod)
);

-- Criar sequência para a tabela estoque
CREATE SEQUENCE seq_estoque
START WITH 1
INCREMENT BY 1
NOCACHE
NOCYCLE;

-- Alterar tabela produto para incluir categoria e estoque atual
ALTER TABLE produto ADD (
    cod_categoria NUMBER(4),
    estoque_atual NUMBER(10,2) DEFAULT 0,
    estoque_minimo NUMBER(10,2) DEFAULT 5,
    CONSTRAINT fk_produto_categoria FOREIGN KEY (cod_categoria) REFERENCES categoria(cod_categoria)
);

-- INSERÇÃO DOS DADOS ORIGINAIS

-- Inserir dados na tabela Cliente
INSERT INTO cliente (cod_clie, nome_clie, endereco, cidade, cep, uf, cnpj, ie) VALUES
(720, 'Ana', 'Rua 17 n.19', 'Niterói', '24358310', 'RJ', '12113231/0001-34', '2134');
INSERT INTO cliente (cod_clie, nome_clie, endereco, cidade, cep, uf, cnpj, ie) VALUES
(870, 'Flávio', 'Av. Pres. Vargas, 10', 'São Paulo', '22763931', 'SP', '22534126/9387-9', '4631');
INSERT INTO cliente (cod_clie, nome_clie, endereco, cidade, cep, uf, cnpj, ie) VALUES
(110, 'Jorge', 'Rua Caiapó, 13', 'Curitiba', '30078500', 'PR', '14512764/9834-9', NULL);
INSERT INTO cliente (cod_clie, nome_clie, endereco, cidade, cep, uf, cnpj, ie) VALUES
(222, 'Lúcia', 'Rua Itabira, 123', 'Belo Horizonte', '22124391', 'MG', '283152123/9348-8', '2985');
INSERT INTO cliente (cod_clie, nome_clie, endereco, cidade, cep, uf, cnpj, ie) VALUES
(830, 'Mauricio', 'Av. Paulista, 1236', 'São Paulo', '3012683', 'SP', '32816985/7465-6', '9343');
INSERT INTO cliente (cod_clie, nome_clie, endereco, cidade, cep, uf, cnpj, ie) VALUES
(130, 'Edmar', 'Rua da Praia, s/n', 'Salvador', '30079300', 'BA', '23463284/234-9', '7121');
INSERT INTO cliente (cod_clie, nome_clie, endereco, cidade, cep, uf, cnpj, ie) VALUES
(410, 'Rodolfo', 'Largo da Lapa, 27', 'Rio de Janeiro', '30078900', 'RJ', '12835128/2346-9', '7431');
INSERT INTO cliente (cod_clie, nome_clie, endereco, cidade, cep, uf, cnpj, ie) VALUES
(20, 'Beth', 'Av. Climério, 45', 'São Paulo', '25679300', 'SP', '32485126/7326-8', '9280');
INSERT INTO cliente (cod_clie, nome_clie, endereco, cidade, cep, uf, cnpj, ie) VALUES
(157, 'Paulo', 'Trav. Moraes, casa 3', 'Londrina', NULL, 'PR', '32848223/324-2', '1923');
INSERT INTO cliente (cod_clie, nome_clie, endereco, cidade, cep, uf, cnpj, ie) VALUES
(180, 'Lívio', 'Av. Beira Mar, 1256', 'Florianópolis', '30077500', 'SC', '12736571/2347-4', '1111');
INSERT INTO cliente (cod_clie, nome_clie, endereco, cidade, cep, uf, cnpj, ie) VALUES
(260, 'Susana', 'Rua Lopes Mandes, 12', 'Niterói', '30046500', 'RJ', '21763571/232-9', '2530');
INSERT INTO cliente (cod_clie, nome_clie, endereco, cidade, cep, uf, cnpj, ie) VALUES
(290, 'Renato', 'Rua Meireles, 123', 'São Paulo', '30225900', 'SP', '13276571/1231-4', '1820');
INSERT INTO cliente (cod_clie, nome_clie, endereco, cidade, cep, uf, cnpj, ie) VALUES
(390, 'Sebastião', 'Rua da Igreja, 10', 'Uberaba', '30438700', 'MG', '32176547/213-3', '9071');
INSERT INTO cliente (cod_clie, nome_clie, endereco, cidade, cep, uf, cnpj, ie) VALUES
(234, 'José', 'Quadra 3, Bl. 3, sl. 1003', 'Brasília', '22841650', 'DF', '21763576/1232-3', '2931');

-- Inserir dados na tabela Vendedor
INSERT INTO vendedor (cod_ven, nome_ven, salario_fixo, comissao) VALUES (209, 'José', 1800.00, 'C');
INSERT INTO vendedor (cod_ven, nome_ven, salario_fixo, comissao) VALUES (111, 'Carlos', 2490.00, 'A');
INSERT INTO vendedor (cod_ven, nome_ven, salario_fixo, comissao) VALUES (11, 'João', 2780.00, 'C');
INSERT INTO vendedor (cod_ven, nome_ven, salario_fixo, comissao) VALUES (240, 'Antônio', 9500.00, 'C');
INSERT INTO vendedor (cod_ven, nome_ven, salario_fixo, comissao) VALUES (720, 'Felipe', 4600.00, 'A');
INSERT INTO vendedor (cod_ven, nome_ven, salario_fixo, comissao) VALUES (213, 'Jonas', 2300.00, 'A');
INSERT INTO vendedor (cod_ven, nome_ven, salario_fixo, comissao) VALUES (101, 'João', 2650.00, 'C');
INSERT INTO vendedor (cod_ven, nome_ven, salario_fixo, comissao) VALUES (310, 'Josias', 870.00, 'B');
INSERT INTO vendedor (cod_ven, nome_ven, salario_fixo, comissao) VALUES (250, 'Maurício', 2930.00, 'B');

-- Inserir categorias primeiro (para as novas tabelas)
INSERT INTO categoria (cod_categoria, nome_categoria, descricao_categoria) VALUES (1, 'Alimentação', 'Produtos alimentícios');
INSERT INTO categoria (cod_categoria, nome_categoria, descricao_categoria) VALUES (2, 'Bebidas', 'Bebidas em geral');
INSERT INTO categoria (cod_categoria, nome_categoria, descricao_categoria) VALUES (3, 'Tecidos', 'Tecidos e materiais têxteis');
INSERT INTO categoria (cod_categoria, nome_categoria, descricao_categoria) VALUES (4, 'Metais Preciosos', 'Ouro e metais preciosos');
INSERT INTO categoria (cod_categoria, nome_categoria, descricao_categoria) VALUES (5, 'Construção', 'Materiais de construção');
INSERT INTO categoria (cod_categoria, nome_categoria, descricao_categoria) VALUES (6, 'Papelaria', 'Produtos de papelaria');

-- Inserir dados na tabela Produto (com categorias)
INSERT INTO produto (cod_prod, unidade, descricao, val_unit, cod_categoria, estoque_atual, estoque_minimo) VALUES (25, 'KG', 'Queijo', 0.97, 1, 500.00, 50.00);
INSERT INTO produto (cod_prod, unidade, descricao, val_unit, cod_categoria, estoque_atual, estoque_minimo) VALUES (31, 'BAR', 'Chocolate', 0.87, 1, 1000.00, 100.00);
INSERT INTO produto (cod_prod, unidade, descricao, val_unit, cod_categoria, estoque_atual, estoque_minimo) VALUES (78, 'L', 'Vinho', 2.00, 2, 300.00, 30.00);
INSERT INTO produto (cod_prod, unidade, descricao, val_unit, cod_categoria, estoque_atual, estoque_minimo) VALUES (22, 'M', 'Linho', 0.11, 3, 2000.00, 200.00);
INSERT INTO produto (cod_prod, unidade, descricao, val_unit, cod_categoria, estoque_atual, estoque_minimo) VALUES (30, 'SAC', 'Açúcar', 0.30, 1, 800.00, 80.00);
INSERT INTO produto (cod_prod, unidade, descricao, val_unit, cod_categoria, estoque_atual, estoque_minimo) VALUES (53, 'M', 'Linha', 1.80, 3, 150.00, 15.00);
INSERT INTO produto (cod_prod, unidade, descricao, val_unit, cod_categoria, estoque_atual, estoque_minimo) VALUES (13, 'G', 'Ouro', 6.18, 4, 50.00, 5.00);
INSERT INTO produto (cod_prod, unidade, descricao, val_unit, cod_categoria, estoque_atual, estoque_minimo) VALUES (45, 'M', 'Madeira', 0.25, 5, 1200.00, 120.00);
INSERT INTO produto (cod_prod, unidade, descricao, val_unit, cod_categoria, estoque_atual, estoque_minimo) VALUES (87, 'M', 'Cano', 1.97, 5, 400.00, 40.00);
INSERT INTO produto (cod_prod, unidade, descricao, val_unit, cod_categoria, estoque_atual, estoque_minimo) VALUES (77, 'M', 'Papel', 1.05, 6, 600.00, 60.00);

-- Inserir dados na tabela Pedido
INSERT INTO pedido (num_pedido, pr_entrega, cod_clie, cod_ven) VALUES (121, 20, 410, 209);
INSERT INTO pedido (num_pedido, pr_entrega, cod_clie, cod_ven) VALUES (97, 20, 720, 101);
INSERT INTO pedido (num_pedido, pr_entrega, cod_clie, cod_ven) VALUES (101, 15, 720, 101);
INSERT INTO pedido (num_pedido, pr_entrega, cod_clie, cod_ven) VALUES (137, 20, 720, 720);
INSERT INTO pedido (num_pedido, pr_entrega, cod_clie, cod_ven) VALUES (148, 20, 720, 101);
INSERT INTO pedido (num_pedido, pr_entrega, cod_clie, cod_ven) VALUES (189, 15, 870, 213);
INSERT INTO pedido (num_pedido, pr_entrega, cod_clie, cod_ven) VALUES (104, 30, 110, 101);
INSERT INTO pedido (num_pedido, pr_entrega, cod_clie, cod_ven) VALUES (203, 30, 830, 250);
INSERT INTO pedido (num_pedido, pr_entrega, cod_clie, cod_ven) VALUES (98, 20, 410, 209);
INSERT INTO pedido (num_pedido, pr_entrega, cod_clie, cod_ven) VALUES (143, 30, 20, 111);
INSERT INTO pedido (num_pedido, pr_entrega, cod_clie, cod_ven) VALUES (105, 30, 180, 240);
INSERT INTO pedido (num_pedido, pr_entrega, cod_clie, cod_ven) VALUES (111, 15, 260, 240);
INSERT INTO pedido (num_pedido, pr_entrega, cod_clie, cod_ven) VALUES (103, 20, 260, 11);
INSERT INTO pedido (num_pedido, pr_entrega, cod_clie, cod_ven) VALUES (91, 20, 260, 11);
INSERT INTO pedido (num_pedido, pr_entrega, cod_clie, cod_ven) VALUES (138, 20, 260, 11);
INSERT INTO pedido (num_pedido, pr_entrega, cod_clie, cod_ven) VALUES (108, 15, 290, 310);
INSERT INTO pedido (num_pedido, pr_entrega, cod_clie, cod_ven) VALUES (119, 30, 390, 250);
INSERT INTO pedido (num_pedido, pr_entrega, cod_clie, cod_ven) VALUES (127, 10, 410, 11);

-- Inserir dados na tabela Item_Pedido
INSERT INTO item_pedido (num_pedido, cod_prod, quant) VALUES (121, 25, 10.00);
INSERT INTO item_pedido (num_pedido, cod_prod, quant) VALUES (121, 31, 35.00);
INSERT INTO item_pedido (num_pedido, cod_prod, quant) VALUES (97, 77, 20.00);
INSERT INTO item_pedido (num_pedido, cod_prod, quant) VALUES (101, 31, 9.00);
INSERT INTO item_pedido (num_pedido, cod_prod, quant) VALUES (101, 78, 18.00);
INSERT INTO item_pedido (num_pedido, cod_prod, quant) VALUES (101, 13, 5.00);
INSERT INTO item_pedido (num_pedido, cod_prod, quant) VALUES (98, 77, 5.00);
INSERT INTO item_pedido (num_pedido, cod_prod, quant) VALUES (148, 45, 8.00);
INSERT INTO item_pedido (num_pedido, cod_prod, quant) VALUES (148, 31, 7.00);
INSERT INTO item_pedido (num_pedido, cod_prod, quant) VALUES (148, 77, 3.00);
INSERT INTO item_pedido (num_pedido, cod_prod, quant) VALUES (148, 25, 10.00);
INSERT INTO item_pedido (num_pedido, cod_prod, quant) VALUES (148, 78, 30.00);
INSERT INTO item_pedido (num_pedido, cod_prod, quant) VALUES (104, 53, 32.00);
INSERT INTO item_pedido (num_pedido, cod_prod, quant) VALUES (203, 31, 6.00);
INSERT INTO item_pedido (num_pedido, cod_prod, quant) VALUES (189, 78, 45.00);
INSERT INTO item_pedido (num_pedido, cod_prod, quant) VALUES (143, 31, 20.00);
INSERT INTO item_pedido (num_pedido, cod_prod, quant) VALUES (143, 78, 10.00);

-- DADOS PARA AS NOVAS TABELAS

-- Inserir movimentações iniciais de estoque (entradas)
INSERT INTO estoque (cod_estoque, cod_prod, tipo_movimento, quantidade, observacao, saldo_anterior, saldo_atual) 
VALUES (seq_estoque.NEXTVAL, 25, 'E', 500.00, 'Estoque inicial', 0, 500.00);

INSERT INTO estoque (cod_estoque, cod_prod, tipo_movimento, quantidade, observacao, saldo_anterior, saldo_atual) 
VALUES (seq_estoque.NEXTVAL, 31, 'E', 1000.00, 'Estoque inicial', 0, 1000.00);

INSERT INTO estoque (cod_estoque, cod_prod, tipo_movimento, quantidade, observacao, saldo_anterior, saldo_atual) 
VALUES (seq_estoque.NEXTVAL, 78, 'E', 300.00, 'Estoque inicial', 0, 300.00);

INSERT INTO estoque (cod_estoque, cod_prod, tipo_movimento, quantidade, observacao, saldo_anterior, saldo_atual) 
VALUES (seq_estoque.NEXTVAL, 22, 'E', 2000.00, 'Estoque inicial', 0, 2000.00);

INSERT INTO estoque (cod_estoque, cod_prod, tipo_movimento, quantidade, observacao, saldo_anterior, saldo_atual) 
VALUES (seq_estoque.NEXTVAL, 30, 'E', 800.00, 'Estoque inicial', 0, 800.00);

-- Confirmar as transações
COMMIT;

-- CONSULTAS DE VERIFICAÇÃO

-- Verificar dados inseridos em todas as tabelas
SELECT 'CLIENTES' as TABELA, COUNT(*) as TOTAL_REGISTROS FROM cliente
UNION ALL
SELECT 'VENDEDORES', COUNT(*) FROM vendedor
UNION ALL
SELECT 'PRODUTOS', COUNT(*) FROM produto
UNION ALL
SELECT 'PEDIDOS', COUNT(*) FROM pedido
UNION ALL
SELECT 'ITENS_PEDIDO', COUNT(*) FROM item_pedido
UNION ALL
SELECT 'CATEGORIAS', COUNT(*) FROM categoria
UNION ALL
SELECT 'ESTOQUE', COUNT(*) FROM estoque;

-- Consulta exemplo
SELECT 
    p.cod_prod,
    p.descricao,
    c.nome_categoria,
    p.val_unit,
    p.estoque_atual,
    p.estoque_minimo
FROM produto p
LEFT JOIN categoria c ON p.cod_categoria = c.cod_categoria
ORDER BY p.cod_prod;