# 📊 Projeto de Banco de Dados – APS

## 📌 Descrição Geral

Este repositório contém o desenvolvimento da **Atividade Prática Supervisionada (APS)** da disciplina **Banco de Dados**, realizada nas **Faculdades Metropolitanas Unidas (FMU)**.
O projeto aborda a criação, modelagem e consulta de um banco de dados relacional voltado para o controle de **clientes, vendedores, pedidos, produtos e itens de pedidos**.

O objetivo principal é aplicar conceitos fundamentais de banco de dados, como **modelagem conceitual, lógica e física**, além da utilização de **consultas SQL** para extração e análise de informações.

## 🗂 Estrutura do Banco de Dados

O banco de dados é composto pelas seguintes tabelas:

* **Cliente**
* **Vendedor**
* **Pedido**
* **Produto**
* **ItemPedido**

Essas tabelas estão relacionadas de forma a representar um sistema de vendas, permitindo registrar pedidos realizados por clientes, atendidos por vendedores e compostos por diversos produtos.

---

## 🧩 Modelagem do Banco de Dados

### 🔹 Diagrama Entidade-Relacionamento (DER)

O DER representa visualmente os relacionamentos entre as entidades do sistema, considerando as seguintes regras:

* Um **cliente** pode realizar vários pedidos.
* Um **vendedor** pode atender vários pedidos.
* Um **pedido** pode conter vários itens.
* Um **produto** pode estar presente em vários itens de pedido.

No repositório está incluída a imagem do DER juntamente com a descrição dos modelos:

* **Modelo Conceitual**
* **Modelo Lógico**
* **Modelo Físico**

---

## 🧠 Consultas SQL Desenvolvidas

Foram elaboradas diversas consultas SQL para manipulação e análise dos dados, incluindo:

* Verificação de tabelas com `SELECT`
* Uso de `JOIN` entre múltiplas tabelas
* Consultas com `GROUP BY`, `ORDER BY`, `AVG`, `SUM`, `COUNT`
* Filtros com `WHERE` e `LIKE`
* Uso de `CASE WHEN`
* Subconsultas (subquery)

Essas consultas permitem analisar vendas, desempenho de vendedores, comportamento de clientes, descontos concedidos e produtos mais ou menos vendidos.

---

## 📈 Análise dos Dados

A partir das junções realizadas, foi possível compreender como os dados se relacionam entre si, fornecendo uma visão completa das transações de vendas, incluindo:

* Quem realizou os pedidos
* Qual vendedor foi responsável
* Prazo de entrega
* Produtos vendidos
* Quantidade, preços e descontos aplicados

Essas informações são essenciais para a tomada de decisões estratégicas e análise de desempenho comercial.

---

## 🛠 Tecnologias Utilizadas

* **SQL**
* **Banco de Dados Relacional**
* **Modelagem de Dados (DER)**
