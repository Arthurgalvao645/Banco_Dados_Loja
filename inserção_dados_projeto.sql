/*
Questões para o trabalho
*/
/*
* Author: Arthur Galvão dos Santos
* R.A.: 2597469
* E-Mail: arthurdossantos120@gmail.com
* Curso: BCC
* Disciplina: Banco de Dados
* Semestre e Turma: 3º Semestre turma XXXXXX
* Professor: Gerson Lourenço Gazola
*/

/*CREATE DATABASE DADOS-SA;*/

CREATE TABLE cliente(
  id_cliente integer,
  cliente_nome varchar(20),
  cliente_endereco varchar(30),
  cliente_cidade varchar(15),
  cliente_cep char(8),
  cliente_uf char(2),
  cliente_cnpj char(20),
  cliente_ie char(20),
  primary key (id_cliente)
);

CREATE TABLE vendedor (
  id_vendedor integer,
  vendedor_nome varchar(20),
  vendedor_salariofixo real,
  vendedor_faixacomissao char(1),
  PRIMARY KEY(id_vendedor)
);

CREATE TABLE pedido(
  id_pedido integer,
  pedido_prazoentrega integer not NULL,
  id_cliente integer NOT NULL,
  id_vendedor integer NOT NULL,
  primary key (id_pedido),
  FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente),
  FOREIGN KEY (id_vendedor) REFERENCES vendedor (id_vendedor)
);

CREATE TABLE produto(
  id_produto integer,
  produto_unidade character(3),
  produto_descricaoproduto varchar(30),
  produto_precounitario real,
  PRIMARY KEY(id_produto)
);

CREATE TABLE itempedido(
  id_pedido integer NOT NULL,
  id_produto integer NOT NULL,
  item_quantidade integer,
  item_preounitario real,
  item_desconto real,
  PRIMARY KEY (id_pedido, id_produto),
  FOREIGN key (id_pedido) REFERENCES pedido(id_pedido),
  FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
);



-- inserção dos dados de CLIENTES
INSERT INTO cliente VALUES (720, 'Ana', 'Rua 17 n. 19', 'Rio Paranaíba', '38810000', 'MG', '12113231/0001-34', '2134');
INSERT INTO cliente VALUES (157, 'Paulo', 'Tv. Moraes c/3', 'Londrina', NULL, 'PR', '32848223/324-2', '1923');
INSERT INTO cliente VALUES (870, 'Flávio', 'Av. Pres. Vargas 10', 'São Paulo', '22763931', 'SP', '22534126/9387-9', '4631');
INSERT INTO cliente VALUES (180, 'Lívio', 'Av. Beira Mar n. 1256', 'Florianópolis', '30077500', 'SC', '12736571/2347-4', NULL);
INSERT INTO cliente VALUES (110, 'Jorge', 'Rua Caiapo 13', 'Curitiba', '30078500', 'PR', '14512764/9834-9', NULL);
INSERT INTO cliente VALUES (222, 'Lúcia', 'Rua Itabira 123 loja 9', 'Belo Horizonte', '22124391', 'MG', '28315213/9348-8', '2985');
INSERT INTO cliente VALUES (260, 'Susana', 'Rua Lopes Mendes 12', 'Niterói', '30046500', 'RJ', '21763571/232-9', '2530');
INSERT INTO cliente VALUES (830, 'Maurício', 'Av. Paulista 1236 sl/2345', 'São Paulo', '3012683', 'SP', '32816985/7465-6', '9343');
INSERT INTO cliente VALUES (290, 'Renato', 'Rua Meireles n.123 bl2 sl. 345', 'São Paulo', '30225900', 'SP', '13276571-1231-4', '1820');
INSERT INTO cliente VALUES (130, 'Edmar', 'Rua da Praia sn', 'Salvador', '30079300', 'BA', '23463284/234-9', '7121');
INSERT INTO cliente VALUES (390, 'Sebastião', 'Rua da Igreja n. 10', 'Uberaba', '30438700', 'MG', '32176547/213-3', '2931');
INSERT INTO cliente VALUES (410, 'Rodolfo', 'Largo da Lapa 27 sobrado', 'Rio de Janeiro ', '30078900', 'RJ', '12835128/2346-9', '7431');
INSERT INTO cliente VALUES (20, 'Beth', 'Av. Climério n. 45', 'São Paulo', '25679300', 'SP', '32485126/7326-8', '9280');
INSERT INTO cliente VALUES (234, 'José', 'Quadra 3 bl. 3 sl. 1003', 'Brasília', '22841650', 'DF', '21763576/1232-3', '2931');

-- inserção dos dados de PRODUTO
INSERT INTO produto VALUES (25, 'Kg ', 'Queijo', 0.97);
INSERT INTO produto VALUES (31, 'BAR', 'Chocolate', 0.87);
INSERT INTO produto VALUES (78, 'L  ', 'Vinho', 2.0);
INSERT INTO produto VALUES (22, 'M  ', 'Linho', 0.11);
INSERT INTO produto VALUES (30, 'SAC', 'Açucar', 0.30);
INSERT INTO produto VALUES (53, 'M  ', 'Linha', 1.80);
INSERT INTO produto VALUES (13, 'G  ', 'Ouro', 6.18);
INSERT INTO produto VALUES (45, 'M  ', 'Madeira', 0.25);
INSERT INTO produto VALUES (87, 'M  ', 'Cano', 1.97);
INSERT INTO produto VALUES (77, 'M  ', 'Papel', 1.05);

-- -- inserção dos dados de VENDEDOR
INSERT INTO vendedor VALUES (209, 'José', 1800.00, 'C');
INSERT INTO vendedor VALUES (111, 'Carlos', 2490.00, 'A');
INSERT INTO vendedor VALUES (11, 'João', 2780.00, 'C');
INSERT INTO vendedor VALUES (240, 'Antônio', 9500.00, 'C');
INSERT INTO vendedor VALUES (720, 'Felipe', 4600.00, 'A');
INSERT INTO vendedor VALUES (213, 'Jonas', 2300.00, 'A');
INSERT INTO vendedor VALUES (101, 'João', 2650.00, 'C');
INSERT INTO vendedor VALUES (310, 'Josias', 870.00, 'B');
INSERT INTO vendedor VALUES (250, 'Maurício', 2930.00, 'B');

-- inserção dos dados de PEDIDO
INSERT INTO pedido VALUES (121, 20, 410, 209);
INSERT INTO pedido VALUES (97, 20, 720, 101);
INSERT INTO pedido VALUES (101, 15, 720, 101);
INSERT INTO pedido VALUES (137, 20, 720, 720);
INSERT INTO pedido VALUES (148, 20, 720, 101);
INSERT INTO pedido VALUES (189, 15, 870, 213);
INSERT INTO pedido VALUES (104, 30, 110, 101);
INSERT INTO pedido VALUES (203, 30, 830, 250);
INSERT INTO pedido VALUES (98, 20, 410, 209);
INSERT INTO pedido VALUES (143, 30, 20, 111);
INSERT INTO pedido VALUES (105, 15, 180, 240);
INSERT INTO pedido VALUES (111, 20, 260, 240);
INSERT INTO pedido VALUES (103, 20, 260, 11);
INSERT INTO pedido VALUES (91, 20, 260, 11);
INSERT INTO pedido VALUES (138, 20, 260, 11);
INSERT INTO pedido VALUES (108, 15, 290, 310);
INSERT INTO pedido VALUES (119, 20, 390, 250);
INSERT INTO pedido VALUES (127, 10, 410, 11);

-- inserção dos dados de itempedido
INSERT INTO itempedido VALUES (138, 22, 10, 0.10, NULL);
INSERT INTO itempedido VALUES (119, 22, 10, 0.11, NULL);
INSERT INTO itempedido VALUES (121, 25, 10, 0.97, 0);
INSERT INTO itempedido VALUES (111, 25, 10, 0.97, NULL);
INSERT INTO itempedido VALUES (143, 31, 20, 0.80, NULL);
INSERT INTO itempedido VALUES (148, 31, 7, 0.82, NULL);
INSERT INTO itempedido VALUES (121, 31, 35, 0.87, 0.3);
INSERT INTO itempedido VALUES (203, 31, 6, 0.84, NULL);
INSERT INTO itempedido VALUES (148, 45, 8, 0.25, NULL);
INSERT INTO itempedido VALUES (97, 77, 20, 1.05, 0.1);
INSERT INTO itempedido VALUES (103, 53, 37, 1.80, NULL);
INSERT INTO itempedido VALUES (119, 53, 43, 1.85, NULL);
INSERT INTO itempedido VALUES (101, 31, 9, 0.87, 0);
INSERT INTO itempedido VALUES (138, 53, 18, 1.80, NULL);
INSERT INTO itempedido VALUES (104, 53, 32, 1.92, NULL);
INSERT INTO itempedido VALUES (101, 78, 18, 2.00, 0);
INSERT INTO itempedido VALUES (148, 77, 3, 1.05, NULL);
INSERT INTO itempedido VALUES (91, 77, 40, 1.10, NULL);
INSERT INTO itempedido VALUES (101, 13, 5, 6.18, 0.13);
INSERT INTO itempedido VALUES (138, 77, 35, 1.12, NULL);
INSERT INTO itempedido VALUES (119, 77, 40, 1.13, NULL);
INSERT INTO itempedido VALUES (98, 77, 5, 1.15, 0);
INSERT INTO itempedido VALUES (111, 78, 70, 1.98, NULL);
INSERT INTO itempedido VALUES (143, 78, 10, 2.00, NULL);
INSERT INTO itempedido VALUES (148, 78, 30, 1.93, NULL);
INSERT INTO itempedido VALUES (189, 78, 45, 1.98, 0.2);
INSERT INTO itempedido VALUES (105, 78, 10, 1.75, NULL);
INSERT INTO itempedido VALUES (137, 13, 8, 6.00, 0);
INSERT INTO itempedido VALUES (119, 13, 6, 553.00, 0.1);
INSERT INTO itempedido VALUES (108, 13, 17, 7.00, 0.25);



--1. Verifica as tabelas criadas com um SELECT simples;
select * from cliente;
SELECT * from itempedido;
SELECT * from pedido;
select * from produto;
select * from vendedor;


--2. Listar nome dos vendedores sem duplicação;
SELECT DISTINCT vendedor_nome FROM vendedor 

/*
3. Gerar o Diagrama de entidade e relacionamento (DER) das tabelas envolvidas.
Inserir a imagem juntamente com a elaboração dos modelos conceitual, lógico e físico;
R: A resposta está no PDF.
*/

/*
4. Realizar as junções das cinco (5) tabelas envolvidas selecionando:
-----> No cadastro de cliente: Nome, Endereço, Cidade, UF, CEP, CNPJ e IE;
-----> No cadastro de vendedor: Nome, Salário fixo e Faixa comissão;
-----> No cadastro de pedido: Prazo de entrega;
-----> No cadastro de produto: Unidade, Descrição do produto e Preço unitário;
-----> No cadastro de Item do pedido: Quantidade, Preço Unitário e Desconto.
*/
SELECT 
    cliente_nome, cliente_endereco, cliente_cidade, cliente_uf, cliente_cep, cliente_cnpj, cliente_ie,
    vendedor_nome, vendedor_salariofixo, vendedor_faixacomissao,
    pedido_prazoentrega,
    produto_unidade, produto_descricaoproduto, produto_precounitario,
    item_quantidade, item_preounitario, item_desconto
FROM 
    cliente
    JOIN pedido ON cliente.id_cliente = pedido.id_cliente
    JOIN vendedor ON pedido.id_vendedor = vendedor.id_vendedor
    JOIN itempedido ON pedido.id_pedido = itempedido.id_pedido
    JOIN produto ON itempedido.id_produto = produto.id_produto;

/*
5. Após as junções, analisar e entender o resultado da 'query’, 
o comportamento dos dados e como eles se interagem entre si;
R: Resposta está no PDF.
*/

--6. Qual é a quantidade total de pedidos realizados por cada cliente?
SELECT cliente_nome, COUNT(id_pedido) AS quantidade_pedidos
FROM cliente
JOIN pedido ON cliente.id_cliente = pedido.id_cliente
GROUP BY cliente_nome;

--7. Qual é a Média de preços unitários dos produtos vendidos por cada vendedor?
SELECT vendedor_nome, AVG(item_preounitario) AS media_preco_unitario
FROM vendedor
JOIN pedido ON vendedor.id_vendedor = pedido.id_vendedor
JOIN itempedido ON pedido.id_pedido = itempedido.id_pedido
GROUP BY vendedor_nome;

--8. Calcular o valor total dos descontos concedidos em pedidos com prazo de entrega entre 5 e 10 dias;
SELECT SUM(item_desconto) AS total_descontos_5_10_dias
FROM pedido
JOIN itempedido ON pedido.id_pedido = itempedido.id_pedido
WHERE pedido_prazoentrega BETWEEN 5 AND 10;

--9. E entre 10 e 20 dias?
SELECT SUM(item_desconto) AS total_descontos_10_20_dias
FROM pedido
JOIN itempedido ON pedido.id_pedido = itempedido.id_pedido
WHERE pedido_prazoentrega BETWEEN 10 AND 20;

--10. Listar produtos com descrição contendo a palavra 'ouro':
SELECT * FROM produto
WHERE produto_descricaoproduto LIKE '%ouro%';

--11. Qual é o salário máximo e mínimo dos vendedores por faixa de comissão?
SELECT vendedor_faixacomissao AS 'Faixa De Comissão', MIN(vendedor_salariofixo) AS salario_minimo, MAX(vendedor_salariofixo) AS salario_maximo
FROM vendedor
GROUP BY vendedor_faixacomissao;

/*
12. Listar as faixas de comissão por vendedor e seguir as seguintes regras:
i. Caso a faixa de comissão for "A" informar "Comissão de 28%",
ii. se a faixa de comissão for "B" informar "Comissão de 20%" e
iii. se for "C" informar "Comissão de 15%".
iv. Caso contrário exibir a mensagem "Não existe comissão"
Dica: usar CASE-WHEN
*/
SELECT
    vendedor_nome AS 'Nome Vendedor',
    vendedor_faixacomissao AS 'Faixa De Comissão',
    CASE
        WHEN vendedor_faixacomissao = 'A' THEN 'Comissão de 28%'
        WHEN vendedor_faixacomissao = 'B' THEN 'Comissão de 20%'
        WHEN vendedor_faixacomissao = 'C' THEN 'Comissão de 15%'
        ELSE 'Não existe comissão'
    END AS mensagem_comissao
FROM vendedor;

--13. Quantos clientes tenho no cadastro de clientes?
SELECT COUNT(*) AS total_clientes
FROM cliente;

--14. E quantos vendedores eu tenho?
SELECT COUNT(*) AS total_vendedores
FROM vendedor;

--15. Listar nome do cliente, cidade e uf e seus respectivos vendedores que moram no estado de São Paulo classificados por ordem alfabética de cliente:
SELECT
    c.cliente_nome,
    c.cliente_cidade,
    c.cliente_uf,
    v.vendedor_nome
FROM
    cliente as c
JOIN pedido as p ON c.id_cliente = p.id_cliente
JOIN vendedor as v ON p.id_vendedor = v.id_vendedor
WHERE
    c.cliente_uf = 'SP'
ORDER BY
    c.cliente_nome;

-- 16. Calcular o preço total do produto (quantidade * preço unitário) menos o desconto. Informar na lista a descrição do produto, o nome do vendedor, a cidade do cliente, a quantidade, o preço unitário e o desconto, além do total do produto. Classificar a descrição do produto em ordem alfabética:
SELECT
    pr.produto_descricaoproduto AS descricao_produto,
    v.vendedor_nome AS nome_vendedor,
    c.cliente_cidade AS cidade_cliente,
    ip.item_quantidade AS quantidade,
    pr.produto_precounitario AS preco_unitario,
    ip.item_desconto AS desconto,
    (ip.item_quantidade * pr.produto_precounitario) - ip.item_desconto AS total_produto
FROM
    cliente as c
JOIN pedido as pd ON c.id_cliente = pd.id_cliente
JOIN vendedor as v ON pd.id_vendedor = v.id_vendedor
JOIN itempedido as ip ON pd.id_pedido = ip.id_pedido
JOIN produto as pr ON ip.id_produto = pr.id_produto
ORDER BY
    pr.produto_descricaoproduto;

--17. Listar o total de vendas por vendedor;
SELECT
    v.vendedor_nome AS nome_vendedor,
    SUM(ip.item_quantidade * pr.produto_precounitario) AS total_vendas
FROM
    vendedor as v
JOIN pedido as pd ON v.id_vendedor = pd.id_vendedor
JOIN itempedido as ip ON pd.id_pedido = ip.id_pedido
JOIN produto as pr ON ip.id_produto = pr.id_produto
GROUP BY
    v.vendedor_nome;

--18. Em relação a questão 15, quem vendeu mais e quem vendeu menos? Dica: usar Subconsulta/subquery
WITH vendas_por_cliente AS (
    SELECT
        c.cliente_nome,
        COUNT(pd.id_pedido) AS total_vendas
    FROM
        cliente as c
    JOIN pedido as pd ON c.id_cliente = pd.id_cliente
    GROUP BY
        c.cliente_nome
)
SELECT
    cliente_nome,
    total_vendas
FROM
    vendas_por_cliente
WHERE
    total_vendas = (SELECT MAX(total_vendas) FROM vendas_por_cliente)
    OR total_vendas = (SELECT MIN(total_vendas) FROM vendas_por_cliente);

--19. Listar o total de vendas por cidade;
SELECT
    c.cliente_cidade AS cidade,
    SUM(ip.item_quantidade * pr.produto_precounitario) AS total_vendas
FROM
    cliente as c
JOIN pedido as pd ON c.id_cliente = pd.id_cliente
JOIN itempedido as ip ON pd.id_pedido = ip.id_pedido
JOIN produto as pr ON ip.id_produto = pr.id_produto
GROUP BY
    c.cliente_cidade;

--20. Calcular o valor total de descontos concedidos por vendedor
SELECT
    v.vendedor_nome AS nome_vendedor,
    SUM(ip.item_desconto) AS total_descontos
FROM
    vendedor as v
JOIN pedido as pd ON v.id_vendedor = pd.id_vendedor
JOIN itempedido AS ip ON pd.id_pedido = ip.id_pedido
GROUP BY
    v.vendedor_nome;

--21. Calcular a média de preço unitário dos produtos por cidade:
SELECT
    c.cliente_cidade AS cidade,
    AVG(pr.produto_precounitario) AS media_preco_unitario
FROM
    cliente as c
JOIN pedido as pd ON c.id_cliente = pd.id_cliente
JOIN itempedido as ip ON pd.id_pedido = ip.id_pedido
JOIN produto as pr ON ip.id_produto = pr.id_produto
GROUP BY
    c.cliente_cidade;

--22. Listar os produtos mais vendidos:
SELECT
    pr.produto_descricaoproduto AS descricao_produto,
    SUM(ip.item_quantidade) AS total_vendido
FROM
    produto as pr
JOIN itempedido as ip ON pr.id_produto = ip.id_produto
GROUP BY
    pr.produto_descricaoproduto
ORDER BY
    total_vendido DESC

--23. Listar os produtos menos vendidos:
SELECT
    pr.produto_descricaoproduto AS descricao_produto,
    SUM(ip.item_quantidade) AS total_vendido
FROM
    produto pr
JOIN itempedido ip ON pr.id_produto = ip.id_produto
GROUP BY
    pr.produto_descricaoproduto
ORDER BY
    total_vendido ASC

--24. Calcular o total de vendas por categoria de produto:
SELECT
    pr.produto_descricaoproduto AS categoria_produto,
    SUM(ip.item_quantidade * pr.produto_precounitario) AS total_vendas
FROM
    produto as pr
JOIN itempedido ip ON pr.id_produto = ip.id_produto
GROUP BY
    pr.produto_descricaoproduto;
