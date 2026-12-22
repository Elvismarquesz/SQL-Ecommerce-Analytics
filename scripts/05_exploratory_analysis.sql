/*
=========================================================
PROJETO: SQL E-commerce Analytics

Arquivo:
05_exploratory_analysis.sql

Objetivo:

Realizar análises exploratórias para compreender
o comportamento dos dados e identificar métricas
importantes do negócio.

Autor:
Elvis Marques

=========================================================
*/

-- =====================================================
-- 01 - Quantidade total de pedidos
-- Objetivo:
-- Identificar quantos pedidos existem na base.
-- =====================================================

SELECT COUNT(*) AS total_pedidos
FROM orders;

-- =====================================================
-- 02 - Quantidade de clientes
-- Objetivo:
-- Identificar quantos clientes existem na base.
-- =====================================================

SELECT COUNT(*) AS total_clientes
FROM customers;

-- Resultado:
-- A tabela customers possui 99.441 registros de clientes.

-- Conclusão:
-- A base contém 99.441 registros na tabela customers.
-- Nas próximas análises será verificada a quantidade
-- de clientes únicos utilizando customer_unique_id.

-- =====================================================
-- 03 - Quantidade de clientes únicos
-- Objetivo:
-- Identificar quantos consumidores únicos existem na base.
-- =====================================================

SELECT
    COUNT(DISTINCT customer_unique_id) AS clientes_unicos
FROM customers;

-- Resultado:
-- Foram encontrados 96.096 clientes únicos.

-- Conclusão:
-- Embora a tabela customers possua 99.441 registros,
-- existem 96.096 consumidores únicos.
-- Isso indica que alguns clientes realizaram mais de
-- um cadastro/pedido ao longo do período analisado.

-- =====================================================
-- 04 - Quantidade de vendedores
-- Objetivo:
-- Identificar quantos vendedores existem na base.
-- =====================================================

SELECT
    COUNT(*) AS total_vendedores
FROM sellers;

-- Resultado:
-- Foram encontrados 3.095 vendedores cadastrados.

-- Conclusão:
-- A plataforma possui 3.095 vendedores,
-- responsáveis pela comercialização dos produtos
-- disponíveis no marketplace.

-- =====================================================
-- 05 - Quantidade de produtos
-- Objetivo:
-- Identificar quantos produtos existem na base.
-- =====================================================

SELECT
    COUNT(*) AS total_produtos
FROM products;

-- Resultado:
-- Foram encontrados 32.951 produtos cadastrados.

-- Conclusão:
-- A plataforma possui 32.951 produtos disponíveis,
-- distribuídos em diferentes categorias, permitindo
-- análises sobre mix de produtos, vendas e desempenho
-- por categoria.

-- =====================================================
-- 06 - Quantidade de categorias de produtos
-- Objetivo:
-- Identificar quantas categorias de produtos existem.
-- =====================================================

SELECT
    COUNT(DISTINCT product_category_name) AS total_categorias
FROM products;

-- Resultado:
-- Foram encontradas 73 categorias de produtos.

-- Conclusão:
-- Os produtos estão distribuídos em 73 categorias,
-- permitindo análises sobre diversidade do catálogo
-- e desempenho de vendas por categoria.

-- =====================================================
-- 07 - Categorias com maior quantidade de produtos
-- Objetivo:
-- Identificar as categorias com mais produtos cadastrados.
-- =====================================================

SELECT
    product_category_name,
    COUNT(*) AS total_produtos
FROM products
GROUP BY product_category_name
ORDER BY total_produtos DESC;

-- Resultado:
-- A categoria com maior quantidade de produtos é
-- cama_mesa_banho, com 3.029 produtos.
--
-- As 10 principais categorias concentram uma parcela
-- relevante do catálogo.
--
-- Também foram identificados 610 produtos sem categoria.
--
-- Conclusão:
-- O catálogo apresenta concentração de produtos em algumas
-- categorias, com destaque para cama_mesa_banho,
-- esporte_lazer e moveis_decoracao.
-- A existência de 610 produtos sem categoria deve ser
-- considerada nas análises por categoria.

-- =====================================================
-- 08 - Categorias com maior quantidade de itens vendidos
-- Objetivo:
-- Identificar quais categorias possuem maior volume
-- de vendas.
-- =====================================================

SELECT
    p.product_category_name,
    COUNT(*) AS total_itens_vendidos
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_category_name
ORDER BY total_itens_vendidos DESC;

-- Resultado:
-- A categoria cama_mesa_banho apresentou o maior volume
-- de itens vendidos, com 11.115 unidades.
-- Em seguida aparecem beleza_saude, com 9.670,
-- e esporte_lazer, com 8.641.

-- Conclusão:
-- As categorias com maior quantidade de produtos cadastrados
-- também apresentam forte volume de vendas, mas a ordem
-- entre as categorias pode mudar quando analisamos vendas.

-- =====================================================
-- 09 - Faturamento total dos produtos
-- Objetivo:
-- Calcular o valor total dos produtos vendidos.
-- =====================================================

SELECT
    SUM(price) AS faturamento_total
FROM order_items;

-- Resultado:
-- O faturamento total dos produtos vendidos foi
-- de R$ 13.591.643,70.

-- Conclusão:
-- A soma dos valores dos produtos vendidos representa
-- aproximadamente R$ 13,59 milhões em vendas.
-- Esse indicador será utilizado como base para análises
-- de faturamento por categoria, período e região.

-- =====================================================
-- 10 - Valor total de frete
-- Objetivo:
-- Calcular o valor total cobrado em frete nos pedidos.
-- =====================================================

SELECT
    SUM(freight_value) AS frete_total
FROM order_items;

-- Resultado:
-- O valor total de frete registrado foi
-- de R$ 2.251.909,54.

-- Conclusão:
-- Os pedidos geraram aproximadamente R$ 2,25 milhões
-- em custos/valores de frete.
-- Esse indicador será utilizado para analisar o impacto
-- logístico sobre o valor das vendas.

-- =====================================================
-- 11 - Valor total de produtos + frete
-- Objetivo:
-- Calcular o valor total dos produtos somado ao frete.
-- =====================================================

SELECT
    SUM(price + freight_value) AS valor_total
FROM order_items

-- Resultado:
-- O valor total dos produtos somado ao frete foi
-- de R$ 15.843.553,24.

-- Conclusão:
-- Considerando o valor dos produtos e o frete,
-- a base movimentou aproximadamente R$ 15,84 milhões.

-- =====================================================
-- 12 - Ticket médio por pedido
-- Objetivo:
-- Calcular o valor médio dos pedidos considerando
-- produtos e frete.
-- =====================================================

SELECT
    ROUND(AVG(total_pedido), 2) AS ticket_medio
FROM (
    SELECT
        order_id,
        SUM(price + freight_value) AS total_pedido
    FROM order_items
    GROUP BY order_id
) AS pedidos;

-- Resultado:
-- O ticket médio por pedido foi de aproximadamente
-- R$ 160,58, considerando produtos e frete.

-- Conclusão:
-- Em média, cada pedido movimentou aproximadamente
-- R$ 160,58 considerando o valor dos produtos e do frete.

-- =====================================================
-- 13 - Faturamento por categoria
-- Objetivo:
-- Identificar quais categorias geram maior faturamento.
-- =====================================================

SELECT
    p.product_category_name,
    ROUND(SUM(oi.price), 2) AS faturamento
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_category_name
ORDER BY faturamento DESC;

-- Resultado:
-- A categoria beleza_saude apresentou o maior faturamento,
-- totalizando R$ 1.258.681,34.
-- Em seguida aparecem relogios_presentes, com
-- R$ 1.205.005,68, e cama_mesa_banho, com
-- R$ 1.036.988,68.

-- Conclusão:
-- As categorias com maior volume de itens vendidos não
-- necessariamente apresentam o maior faturamento.
-- Isso demonstra a importância de analisar tanto volume
-- de vendas quanto valor financeiro.

-- =====================================================
-- 14 - Preço médio por categoria
-- Objetivo:
-- Identificar o preço médio dos itens vendidos
-- em cada categoria.
-- =====================================================

SELECT
    p.product_category_name,
    ROUND(AVG(oi.price), 2) AS preco_medio
FROM products p
INNER JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_category_name
ORDER BY preco_medio DESC;

-- Resultado:
-- A categoria pcs apresentou o maior preço médio,
-- com R$ 1.098,34 por item.
-- Em seguida aparecem portateis_casa_forno_e_cafe,
-- com R$ 624,29, e eletrodomesticos_2,
-- com R$ 476,12.

-- Conclusão:
-- As categorias apresentam diferenças significativas
-- no preço médio dos produtos vendidos.
-- Categorias com menor volume de vendas podem apresentar
-- maior valor por unidade, influenciando seu faturamento.
-- =====================================================
-- 15 - Faturamento por estado
-- Objetivo:
-- Identificar os estados com maior faturamento.
-- =====================================================

SELECT
    c.customer_state,
    ROUND(SUM(oi.price), 2) AS faturamento
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_state
ORDER BY faturamento DESC;

-- Resultado:
-- São Paulo apresentou o maior faturamento,
-- totalizando R$ 5.202.955,05.
-- Em seguida aparecem Rio de Janeiro, com
-- R$ 1.824.092,67, e Minas Gerais, com
-- R$ 1.585.308,03.

-- Conclusão:
-- O faturamento apresenta forte concentração
-- nos estados do Sudeste, especialmente em São Paulo.

-- =====================================================
-- 16 - Quantidade de pedidos por estado
-- Objetivo:
-- Identificar os estados com maior quantidade de pedidos.
-- =====================================================

SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS total_pedidos
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_state
ORDER BY total_pedidos DESC;

-- Resultado:
-- São Paulo apresentou a maior quantidade de pedidos,
-- com 41.746 pedidos.
-- Em seguida aparecem Rio de Janeiro, com 12.852,
-- e Minas Gerais, com 11.635.

-- Conclusão:
-- A quantidade de pedidos apresenta forte concentração
-- nos estados do Sudeste, especialmente em São Paulo.
-- O padrão é semelhante ao observado no faturamento por estado.

-- =====================================================
-- 17 - Ticket médio por estado
-- Objetivo:
-- Identificar o valor médio dos pedidos em cada estado.
-- =====================================================

SELECT
    c.customer_state,
    ROUND(
        SUM(oi.price + oi.freight_value)
        / COUNT(DISTINCT o.order_id),
        2
    ) AS ticket_medio
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_state
ORDER BY ticket_medio DESC;

-- Resultado:
-- A Paraíba apresentou o maior ticket médio,
-- com R$ 265,01 por pedido.
-- Em seguida aparecem Acre, com R$ 242,84,
-- e Amapá, com R$ 239,16.

-- Conclusão:
-- Os estados com maior quantidade de pedidos não
-- necessariamente apresentam os maiores tickets médios.
-- São Paulo possui o maior volume de pedidos e faturamento,
-- mas não está entre os estados com maior ticket médio.

-- =====================================================
-- 18 - Faturamento mensal
-- Objetivo:
-- Analisar a evolução do faturamento ao longo do tempo.
-- =====================================================

SELECT
    DATE_TRUNC('month', o.order_purchase_timestamp) AS mes,
    ROUND(SUM(oi.price), 2) AS faturamento
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY DATE_TRUNC('month', o.order_purchase_timestamp)
ORDER BY mes;

-- Resultado:
-- O faturamento apresentou crescimento ao longo de 2017.
-- Em outubro de 2017, o faturamento ultrapassou
-- R$ 1 milhão, atingindo R$ 1.010.271,37.

-- Observação:
-- Os primeiros meses de 2016 apresentam valores muito
-- baixos e irregulares devido ao pequeno volume de pedidos
-- no início do período analisado.

-- Conclusão:
-- O marketplace apresentou forte evolução do faturamento
-- ao longo de 2017, com destaque para outubro, que foi
-- o primeiro mês a ultrapassar R$ 1 milhão em faturamento.

-- =====================================================
-- 19 - Quantidade de pedidos por mês
-- =====================================================

SELECT
    DATE_TRUNC('month', o.order_purchase_timestamp) AS mes,
    COUNT(DISTINCT o.order_id) AS total_pedidos
FROM orders o
GROUP BY DATE_TRUNC('month', o.order_purchase_timestamp)
ORDER BY mes;

-- Resultado:
-- A quantidade de pedidos apresentou crescimento ao longo
-- de 2017, saindo de 789 pedidos em janeiro para 7.451
-- pedidos em novembro.
--
-- O maior volume de pedidos ocorreu em novembro de 2017,
-- com 7.451 pedidos.
--
-- Conclusão:
-- A análise demonstra uma forte expansão do volume de pedidos
-- ao longo de 2017. O crescimento indica aumento da atividade
-- comercial do marketplace, com novembro apresentando o maior
-- volume de pedidos do período analisado.

-- =====================================================
-- 20 - Ticket médio mensal
-- Objetivo:
-- Calcular o valor médio dos pedidos em cada mês.
-- =====================================================

SELECT
    DATE_TRUNC('month', o.order_purchase_timestamp) AS mes,
    ROUND(
        SUM(oi.price + oi.freight_value)
        / COUNT(DISTINCT o.order_id),
        2
    ) AS ticket_medio
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY DATE_TRUNC('month', o.order_purchase_timestamp)
ORDER BY mes;

-- Resultado:
-- O ticket médio apresentou variações ao longo do período.
-- Em janeiro de 2017, o ticket médio foi de aproximadamente
-- R$ 173,88, enquanto em junho de 2017 foi de R$ 156,35.
--
-- Conclusão:
-- O crescimento do faturamento ao longo de 2017 não ocorreu
-- necessariamente pelo aumento do valor médio dos pedidos.
-- Em alguns períodos, o faturamento aumentou mesmo com
-- redução do ticket médio, indicando que o crescimento foi
-- impulsionado principalmente pelo aumento da quantidade
-- de pedidos.

-- =====================================================
-- 21 - Clientes únicos por mês
-- Objetivo:
-- Identificar quantos clientes diferentes realizaram
-- compras em cada mês.
-- =====================================================

SELECT
    DATE_TRUNC('month', o.order_purchase_timestamp) AS mes,
    COUNT(DISTINCT c.customer_unique_id) AS clientes_unico
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
GROUP BY DATE_TRUNC('month', o.order_purchase_timestamp)
ORDER BY mes;

-- Resultado:
-- A quantidade de clientes únicos apresentou crescimento
-- ao longo de 2017.
--
-- Em janeiro de 2017 foram registrados 765 clientes únicos,
-- enquanto novembro de 2017 apresentou 7.430 clientes únicos.
--
-- Em novembro de 2017 foram registrados 7.451 pedidos e
-- 7.430 clientes únicos, uma diferença de apenas 21 pedidos.
--
-- Conclusão:
-- O crescimento da quantidade de pedidos ao longo de 2017
-- foi acompanhado pelo crescimento da quantidade de clientes.
-- A proximidade entre pedidos e clientes únicos indica que,
-- em grande parte dos meses, a maioria dos clientes realizou
-- apenas um pedido no período analisado.

-- =====================================================
-- 22 - Pedidos por cliente por mês
-- Objetivo:
-- Calcular a quantidade média de pedidos por cliente
-- em cada mês.
-- =====================================================

SELECT
    DATE_TRUNC('month', o.order_purchase_timestamp) AS mes,
    ROUND(
        COUNT(DISTINCT o.order_id)::numeric
        / COUNT(DISTINCT c.customer_unique_id),
        2
    ) AS pedidos_por_cliente
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
GROUP BY DATE_TRUNC('month', o.order_purchase_timestamp)
ORDER BY mes;

-- Resultado:
-- A quantidade média de pedidos por cliente permaneceu
-- próxima de 1,00 durante praticamente todo o período.
--
-- Em novembro de 2017, por exemplo, foram registrados
-- 7.451 pedidos para 7.430 clientes únicos, resultando
-- em aproximadamente 1,00 pedido por cliente.
--
-- Conclusão:
-- A análise indica baixa recorrência de compras dentro
-- do mesmo mês. A maioria dos clientes realizou apenas
-- um pedido por mês, com uma pequena parcela realizando
-- pedidos adicionais.

-- =====================================================
-- 23 - Clientes com mais de um pedido no mesmo mês
-- Objetivo:
-- Identificar clientes que realizaram compras recorrentes
-- dentro do mesmo mês.
-- =====================================================

SELECT
    mes,
    COUNT(*) AS clientes_com_recompra
FROM (
    SELECT
        c.customer_unique_id,
        DATE_TRUNC('month', o.order_purchase_timestamp) AS mes,
        COUNT(DISTINCT o.order_id) AS total_pedidos
    FROM orders o
    INNER JOIN customers c
        ON o.customer_id = c.customer_id
    GROUP BY
        c.customer_unique_id,
        DATE_TRUNC('month', o.order_purchase_timestamp)
    HAVING COUNT(DISTINCT o.order_id) > 1
) AS clientes_recompra
GROUP BY mes
ORDER BY mes;

-- Resultado:
-- Foram identificados 22 meses com ocorrência de clientes
-- realizando mais de um pedido no mesmo mês.
--
-- O maior número de clientes com recompra ocorreu em
-- novembro de 2017, com 109 clientes.
--
-- Conclusão:
-- Embora a quantidade média de pedidos por cliente tenha
-- permanecido próxima de 1,00, existe uma parcela de clientes
-- que realizou mais de uma compra no mesmo mês.
-- Novembro de 2017 apresentou o maior número de clientes
-- com recompra, indicando um período de maior recorrência
-- de compras.

-- =====================================================
-- 24 - Taxa de recompra por mês
-- Objetivo:
-- Calcular o percentual de clientes que fizeram
-- mais de um pedido no mesmo mês.
-- =====================================================

SELECT
    mes,
    ROUND(
        clientes_com_recompra::numeric
        / clientes_unicos * 100,
        2
    ) AS taxa_recompra
FROM (
    SELECT
        DATE_TRUNC('month', o.order_purchase_timestamp) AS mes,
        COUNT(DISTINCT c.customer_unique_id) AS clientes_unicos,
        COUNT(DISTINCT CASE
            WHEN pedidos.total_pedidos > 1
            THEN c.customer_unique_id
        END) AS clientes_com_recompra
    FROM orders o
    INNER JOIN customers c
        ON o.customer_id = c.customer_id
    INNER JOIN (
        SELECT
            c2.customer_unique_id,
            DATE_TRUNC('month', o2.order_purchase_timestamp) AS mes,
            COUNT(DISTINCT o2.order_id) AS total_pedidos
        FROM orders o2
        INNER JOIN customers c2
            ON o2.customer_id = c2.customer_id
        GROUP BY
            c2.customer_unique_id,
            DATE_TRUNC('month', o2.order_purchase_timestamp)
    ) AS pedidos
        ON pedidos.customer_unique_id = c.customer_unique_id
        AND pedidos.mes = DATE_TRUNC('month', o.order_purchase_timestamp)
    GROUP BY DATE_TRUNC('month', o.order_purchase_timestamp)
) AS resultado
ORDER BY mes;

-- Resultado:
-- A taxa de recompra apresentou variações ao longo do período.
-- Entre os meses com maior volume de clientes, fevereiro de
-- 2018 apresentou a maior taxa observada, com 2,28%.
--
-- Setembro de 2018 apresentou uma taxa de 14,29%, porém esse
-- resultado foi calculado sobre apenas 14 clientes e deve ser
-- desconsiderado para comparações devido ao baixo volume.
--
-- Conclusão:
-- A taxa de recompra permaneceu relativamente baixa durante
-- a maior parte do período analisado, geralmente abaixo de 3%.
-- Isso indica que a maior parte dos clientes não realizou mais
-- de uma compra no mesmo mês. O resultado sugere uma oportunidade
-- para estratégias de retenção e incentivo à recompra.

-- =====================================================
-- 25 - Taxa de cancelamento dos pedidos
-- Objetivo:
-- Calcular o percentual de pedidos que foram cancelados.
-- =====================================================

SELECT
    COUNT(DISTINCT CASE
        WHEN o.order_status = 'canceled'
        THEN o.order_id
    END) AS pedidos_cancelados,

    COUNT(DISTINCT o.order_id) AS total_pedidos,

    ROUND(
        COUNT(DISTINCT CASE
            WHEN o.order_status = 'canceled'
            THEN o.order_id
        END)::numeric
        / COUNT(DISTINCT o.order_id) * 100,
        2
    ) AS taxa_cancelamento

FROM orders o;

-- Resultado:
-- Foram identificados 625 pedidos cancelados.
-- A taxa de cancelamento foi de 0,63% em relação
-- ao total de pedidos analisados.

-- Impacto no negócio:
-- A baixa taxa de cancelamento indica que a maior
-- parte dos pedidos não foi cancelada.
-- Esse indicador permite acompanhar a eficiência
-- do processo de vendas.

-- Conclusão:
-- A taxa de cancelamento de 0,63% representa uma
-- pequena parcela dos pedidos analisados.
-- O acompanhamento desse indicador é importante
-- para identificar possíveis problemas na operação
-- e oportunidades de melhoria na experiência dos clientes.

```
-- =====================================================
-- CONCLUSAO GERAL - ANALISE EXPLORATORIA
-- =====================================================

-- A análise exploratória do e-commerce brasileiro permitiu
-- identificar padrões de vendas, faturamento e comportamento
-- dos clientes ao longo do período analisado.

-- O faturamento total analisado foi de aproximadamente
-- R$ 15,84 milhões, demonstrando o volume financeiro
-- movimentado pela plataforma.

-- A análise de recompra mostrou que a taxa permaneceu
-- geralmente abaixo de 3% nos meses com maior volume
-- de clientes, indicando oportunidades de fidelização.

-- A taxa de cancelamento foi de apenas 0,63%,
-- representando uma pequena parcela dos pedidos.

-- De modo geral, os resultados demonstram oportunidades
-- de melhoria nas estratégias de retenção de clientes,
-- incentivo à recompra e acompanhamento dos indicadores
-- operacionais.

-- =====================================================
-- FIM DA ANALISE EXPLORATORIA
-- =====================================================
```