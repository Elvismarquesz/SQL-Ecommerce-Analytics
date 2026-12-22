## Data Quality 05 - Produtos sem categoria

**Pergunta**

Existem produtos sem categoria cadastrada?

**Resultado**

Foram encontrados **610 produtos** sem categoria.

**Impacto no negócio**

Esses produtos não podem ser classificados corretamente em análises por categoria, podendo gerar indicadores incompletos ou incorretos.

**Recomendação**

Antes da construção de dashboards, esses registros devem ser tratados. Uma alternativa é classificá-los como **"Categoria não informada"** ou realizar um processo de enriquecimento dos dados.

## Data Quality 06 - Produtos sem categoria que participaram de pedidos

**Pergunta**

Os produtos sem categoria participaram de vendas?

**Resultado**

Foram encontrados **610 produtos sem categoria** que aparecem em pelo menos um pedido.

**Impacto no negócio**

A ausência da categoria pode prejudicar análises de vendas, faturamento e desempenho por categoria. Como esses produtos participaram de pedidos, excluí-los poderia causar perda de informações históricas e distorcer indicadores.

**Recomendação**

Os produtos devem ser mantidos na base. Para análises, os valores nulos podem ser classificados como **"Categoria não informada"**, sem alterar os dados originais.

## Data Quality 07 - Produtos sem peso

**Pergunta**

Existem produtos sem informação de peso?

**Resultado**

Foram encontrados **2 produtos** sem peso cadastrado.

**Impacto no negócio**

A ausência do peso pode prejudicar análises logísticas e cálculos relacionados ao transporte e ao frete.

**Recomendação**

Como a quantidade é pequena, os registros podem ser investigados individualmente. Caso não seja possível recuperar o valor original, o peso pode ser tratado conforme a regra de negócio, sem excluir os produtos da base.

## Data Quality 08 - Produtos sem peso que participaram de pedidos

**Pergunta**

Os produtos sem informação de peso participaram de pedidos?

**Resultado**

Foram encontrados **2 produtos sem peso** com registros na tabela `order_items`.

Um produto apareceu em **17 registros de pedidos** e o outro em **1 registro**, totalizando **18 itens vendidos**.

**Impacto no negócio**

Mesmo sendo poucos registros, os produtos possuem histórico de vendas. A exclusão desses dados poderia causar perda de informações e afetar análises históricas.

Além disso, a ausência do peso pode prejudicar análises logísticas e cálculos relacionados ao transporte e ao frete.

**Recomendação**

Os produtos devem ser mantidos na base. Como são apenas dois casos, recomenda-se investigar individualmente a possibilidade de recuperar o peso correto.

## Data Quality 09 - Produtos sem comprimento

**Pergunta**

Existem produtos sem informação de comprimento?

**Resultado**

Foram encontrados **2 produtos** sem comprimento cadastrado.

**Impacto no negócio**

A ausência do comprimento pode prejudicar análises de volume, armazenamento, embalagem, transporte e logística.

**Recomendação**

Como existem poucos registros, recomenda-se investigar os produtos individualmente e tentar recuperar a informação correta. Os produtos não devem ser excluídos sem verificar se participaram de vendas.

## Data Quality 10 - Produtos sem comprimento que participaram de pedidos

**Pergunta**

Os produtos sem informação de comprimento participaram de pedidos?

**Resultado**

Foram encontrados **2 produtos sem comprimento** com registros na tabela `order_items`.

Um produto apareceu em **17 registros de pedidos** e o outro em **1 registro**, totalizando **18 itens vendidos**.

**Impacto no negócio**

Os produtos possuem histórico de vendas e não devem ser excluídos. A ausência do comprimento pode prejudicar análises de volume, embalagem, armazenamento, transporte e logística.

**Recomendação**

Os registros devem ser mantidos. Como existem apenas dois produtos, recomenda-se investigar individualmente a possibilidade de recuperar as dimensões corretas.

## Data Quality 11 - Pedidos sem cliente

**Pergunta**

Existem pedidos sem cliente associado?

**Resultado**

Não foram encontrados pedidos sem `customer_id`.

**Impacto no negócio**

Todos os pedidos podem ser relacionados aos respectivos clientes, permitindo análises de comportamento, frequência de compra, localização e perfil de consumo.

**Conclusão**

A relação entre pedidos e clientes está completa na base analisada.

## Data Quality 12 - Pagamentos com valor zero

**Pergunta**

Existem pagamentos com valor igual a zero?

**Resultado**

Foram encontrados **9 registros** com `payment_value = 0`.

**Impacto no negócio**

Esses registros podem afetar cálculos de faturamento, ticket médio e indicadores financeiros caso sejam interpretados incorretamente.

**Recomendação**

Investigar os pedidos relacionados antes de excluir ou alterar os registros. A presença de valor zero não significa automaticamente que o dado está incorreto.

## Data Quality 12 - Pagamentos com valor zero

**Pergunta**

Existem pagamentos com valor igual a zero?

**Resultado**

Foram encontrados **9 registros** com `payment_value = 0`.

A investigação mostrou:

- 3 registros com pagamento `not_defined` e pedidos cancelados;
- 4 registros com pagamento `voucher` e pedidos entregues;
- 2 registros com pagamento `voucher` e pedidos enviados.

**Impacto no negócio**

A interpretação incorreta desses registros pode afetar análises de faturamento, ticket médio e comportamento de pagamento.

**Conclusão**

Os valores zero não devem ser considerados automaticamente erros. Os registros devem ser analisados considerando o tipo de pagamento e o status do pedido.

**Recomendação**

Manter os registros na base e considerar o contexto de cada pagamento nas análises financeiras.

## Data Quality 14 - Pagamentos com valor negativo

**Pergunta**

Existem pagamentos com valor menor que zero?

**Resultado**

Não foram encontrados pagamentos com valor negativo.

**Impacto no negócio**

A ausência de valores negativos reduz o risco de distorções em cálculos de faturamento, receita e ticket médio.

**Conclusão**

Os valores financeiros analisados apresentam consistência em relação a pagamentos negativos.

## Data Quality 15 - Pagamentos sem valor

**Pergunta**

Existem registros de pagamento sem valor informado?

**Resultado**

Não foram encontrados registros com `payment_value` nulo.

**Impacto no negócio**

Todos os pagamentos possuem um valor registrado, permitindo cálculos mais confiáveis de faturamento, receita e ticket médio.

**Conclusão**

A coluna `payment_value` está completa e pode ser utilizada nas análises financeiras.

## Data Quality 16 - Avaliações fora do intervalo esperado

**Pergunta**

Existem avaliações com nota menor que 1 ou maior que 5?

**Resultado**

Não foram encontradas avaliações fora do intervalo de **1 a 5**.

**Impacto no negócio**

A consistência das notas permite análises confiáveis de satisfação dos clientes, como média das avaliações e distribuição das notas.

**Conclusão**

A coluna `review_score` está consistente em relação ao intervalo esperado.

## Data Quality 17 - Avaliações sem nota

**Pergunta**

Existem avaliações sem nota informada?

**Resultado**

Não foram encontrados registros com `review_score` nulo.

**Impacto no negócio**

Todas as avaliações possuem uma nota, permitindo o cálculo confiável da média de satisfação e a análise da distribuição das avaliações.

**Conclusão**

A coluna `review_score` está completa e pode ser utilizada nas análises de satisfação dos clientes.

## Data Quality 18 - Avaliações sem comentário

**Pergunta**

Quantas avaliações não possuem título nem mensagem?

**Resultado**

Foram encontradas **56.518 avaliações** sem título e sem mensagem de comentário.

**Impacto no negócio**

Essas avaliações ainda possuem uma nota e podem ser utilizadas em análises quantitativas de satisfação, como média das avaliações e distribuição das notas.

Entretanto, a ausência de texto limita análises qualitativas, como identificação dos principais motivos de satisfação ou insatisfação.

**Conclusão**

A ausência de comentários não deve ser tratada automaticamente como erro, pois o cliente pode ter escolhido avaliar apenas por meio da nota.

**Recomendação**

Manter os registros na base. Para análises de texto e sentimento, utilizar somente as avaliações que possuem comentário.

## Data Quality 19 - Avaliações com título, mas sem mensagem

**Pergunta**

Existem avaliações com título preenchido, mas sem mensagem?

**Resultado**

Foram encontradas **1.729 avaliações** com título preenchido e sem mensagem de comentário.

**Impacto no negócio**

Embora não exista uma mensagem detalhada, o título pode conter informações relevantes sobre a experiência do cliente.

Esses registros continuam úteis para análises quantitativas de satisfação e também podem contribuir para análises textuais.

**Conclusão**

A ausência da mensagem não deve ser tratada automaticamente como erro, pois o título pode funcionar como um comentário resumido.

**Recomendação**

Manter os registros na base. Em análises de texto, considerar o conteúdo do título como uma fonte complementar de informação.

## Data Quality 20 - Avaliações sem título, mas com mensagem

**Pergunta**

Existem avaliações sem título, mas com mensagem preenchida?

**Resultado**

Foram encontradas **31.138 avaliações** sem título e com mensagem de comentário preenchida.

**Impacto no negócio**

Mesmo sem título, essas avaliações possuem conteúdo textual que pode ajudar a identificar motivos de satisfação, reclamações, problemas de entrega e outros aspectos da experiência do cliente.

**Conclusão**

A ausência do título não deve ser tratada como erro, pois a mensagem fornece informações relevantes sobre a experiência do cliente.

**Recomendação**

Manter os registros na base e utilizar a mensagem em análises qualitativas e de sentimento.

## Data Quality 21 - Aprovação anterior à compra

**Pergunta**

Existem pedidos cuja aprovação ocorreu antes da compra?

**Resultado**

Não foram encontrados pedidos com `order_approved_at` anterior a `order_purchase_timestamp`.

**Impacto no negócio**

A consistência da sequência temporal permite calcular com mais confiança o tempo entre a realização da compra e a aprovação do pedido.

**Conclusão**

Não foram identificadas inconsistências entre as datas de compra e aprovação.

## Data Quality 22 - Envio para a transportadora anterior à aprovação

**Pergunta**

Existem pedidos cuja data de envio para a transportadora é anterior à data de aprovação?

**Resultado**

Foram encontrados **1.359 pedidos** em que `order_delivered_carrier_date` é anterior a `order_approved_at`.

**Impacto no negócio**

Essa diferença pode afetar análises de tempo de processamento, eficiência operacional e prazo entre aprovação e envio.

**Conclusão**

Foram identificadas possíveis inconsistências temporais entre a aprovação e o envio para a transportadora. A maior diferença encontrada foi de aproximadamente **171 dias**, indicando que alguns registros podem possuir problemas no preenchimento ou na atualização das datas.

Os dados não devem ser alterados ou excluídos sem uma regra de negócio definida. Essa limitação deve ser considerada nas análises de tempo de processamento e logística.

**Recomendação**

Manter os dados originais e considerar essa particularidade ao calcular indicadores operacionais.

A investigação da diferença entre as datas mostrou que a maior diferença encontrada foi de aproximadamente **171 dias**.

Isso indica que parte dos registros pode apresentar inconsistências relevantes na sequência temporal dos eventos.

## Data Quality 24 - Entrega anterior ao envio

**Pergunta**

Existem pedidos cuja entrega ao cliente ocorreu antes do envio para a transportadora?

**Resultado**

Foram encontrados **23 pedidos** em que `order_delivered_customer_date` é anterior a `order_delivered_carrier_date`.

**Impacto no negócio**

Essa inconsistência pode afetar cálculos de tempo de transporte, prazo de entrega e desempenho logístico.

**Conclusão**

Foram identificados poucos casos com possível inconsistência na sequência temporal entre envio e entrega. Como existem apenas 23 registros, recomenda-se investigar esses pedidos individualmente.

**Recomendação**

Manter os dados originais e considerar essa limitação ao calcular indicadores logísticos.

A investigação mostrou que a maior diferença encontrada foi de aproximadamente **16 dias, 2 horas e 18 minutos**.

Essa diferença é significativa e pode indicar inconsistências no registro ou na atualização das datas logísticas.

## Data Quality 26 - Previsão de entrega anterior à compra

**Pergunta**

Existem pedidos cuja data estimada de entrega é anterior à data da compra?

**Resultado**

Não foram encontrados pedidos com `order_estimated_delivery_date` anterior a `order_purchase_timestamp`.

**Impacto no negócio**

A consistência dessas datas permite utilizar a previsão de entrega em análises de prazo, desempenho logístico e comparação entre entrega estimada e entrega real.

**Conclusão**

Não foram identificadas inconsistências entre a data da compra e a data estimada de entrega.

## Data Quality 27 - Entrega anterior à compra

**Pergunta**

Existem pedidos cuja entrega ao cliente ocorreu antes da data da compra?

**Resultado**

Não foram encontrados pedidos com `order_delivered_customer_date` anterior a `order_purchase_timestamp`.

**Impacto no negócio**

A consistência entre a data de compra e a data de entrega permite calcular com mais segurança o tempo total de entrega e outros indicadores logísticos.

**Conclusão**

Não foram identificadas inconsistências entre a data da compra e a data de entrega ao cliente.

## Data Quality 28 - Pedidos entregues após o prazo estimado

**Pergunta**

Quantos pedidos foram entregues após a data estimada?

**Resultado**

Foram encontrados **7.827 pedidos** cuja data real de entrega foi posterior à data estimada.

**Impacto no negócio**

Entregas após o prazo previsto podem reduzir a satisfação dos clientes, aumentar reclamações e afetar a percepção sobre a qualidade do serviço logístico.

**Conclusão**

Foi identificada uma quantidade relevante de pedidos entregues com atraso em relação ao prazo estimado.

**Recomendação**

Investigar os fatores associados aos atrasos, como estado de destino, transportadora, categoria do produto e período da compra.

A análise do tempo de atraso mostrou que o maior atraso individual foi de aproximadamente **188 dias**.

É importante observar que esse valor representa o maior caso encontrado e não o atraso médio dos pedidos.

**Conclusão**

Foram encontrados **7.827 pedidos** entregues após o prazo estimado. O maior atraso individual foi de aproximadamente **188 dias**, indicando a existência de casos extremos que podem estar relacionados a problemas logísticos, exceções operacionais ou inconsistências nas datas.

Os dados devem ser mantidos em seu estado original, mas os casos extremos devem ser considerados ao analisar o desempenho das entregas.

## Data Quality 30 - Pedidos entregues antes do prazo estimado

**Pergunta**

Quantos pedidos foram entregues antes da data estimada?

**Resultado**

Foram encontrados **88.649 pedidos** cuja data real de entrega foi anterior à data estimada.

**Impacto no negócio**

Entregas antecipadas podem contribuir para uma melhor experiência do cliente e indicar bom desempenho logístico.

**Conclusão**

A quantidade de pedidos entregues antes do prazo é muito superior à quantidade de pedidos entregues após o prazo. Isso pode indicar eficiência na operação logística ou que os prazos estimados foram definidos com uma margem de segurança.

**Recomendação**

Comparar os resultados por estado, período e categoria de produto para identificar onde o desempenho logístico é mais eficiente.

## Data Quality 31 - Pedidos entregues exatamente no prazo

**Pergunta**

Quantos pedidos foram entregues exatamente na data estimada?

**Resultado**

Foram encontrados **1.292 pedidos** entregues exatamente na data prevista.

**Impacto no negócio**

Embora existam entregas realizadas exatamente no prazo, a maioria dos pedidos foi entregue antes da data estimada.

**Conclusão**

A operação logística apresenta predominância de entregas antecipadas, indicando bom desempenho ou estimativas de entrega conservadoras.


## Exploratory Analysis 01 - Quantidade total de pedidos

**Pergunta**

Quantos pedidos existem na base de dados?

**Resultado**

Foram encontrados **99.441 pedidos** registrados na tabela `orders`.

**Impacto no negócio**

Esse valor representa o volume total de pedidos disponíveis para análises de vendas, logística, pagamentos e satisfação dos clientes.

**Conclusão**

A base contém **99.441 pedidos**, fornecendo uma amostra robusta para análises exploratórias e indicadores de desempenho.

## Exploratory Analysis 02 - Quantidade de clientes

**Pergunta**

Quantos registros de clientes existem na base?

**Resultado**

Foram encontrados **99.441 registros** na tabela `customers`.

**Impacto no negócio**

A tabela de clientes representa a base de consumidores utilizada nas análises de vendas e comportamento de compra.

**Conclusão**

Existem **99.441 registros** de clientes na base. Na próxima etapa será analisada a quantidade de clientes únicos para verificar se há consumidores com mais de um cadastro.

## Exploratory Analysis 03 - Quantidade de clientes únicos

**Pergunta**

Quantos clientes únicos existem na base?

**Resultado**

Foram encontrados **96.096 clientes únicos** (`customer_unique_id`).

**Impacto no negócio**

A diferença entre o total de registros da tabela `customers` e a quantidade de clientes únicos indica que alguns consumidores realizaram mais de uma compra ou possuem mais de um registro associado.

**Conclusão**

Embora existam **99.441 registros** na tabela `customers`, eles correspondem a **96.096 consumidores únicos**. Para análises de comportamento do cliente, retenção e recorrência, a coluna `customer_unique_id` é a mais adequada.

## Exploratory Analysis 04 - Quantidade de vendedores

**Pergunta**

Quantos vendedores existem na plataforma?

**Resultado**

Foram encontrados **3.095 vendedores** cadastrados na tabela `sellers`.

**Impacto no negócio**

Esse número representa a quantidade de vendedores ativos na base e permite avaliar indicadores como vendas por vendedor, faturamento médio e concentração de vendas.

**Conclusão**

A plataforma conta com **3.095 vendedores**, formando uma base diversificada para as análises comerciais.

## Exploratory Analysis 05 - Quantidade de produtos

**Pergunta**

Quantos produtos existem cadastrados na plataforma?

**Resultado**

Foram encontrados **32.951 produtos** na tabela `products`.

**Impacto no negócio**

Esse número representa o portfólio de produtos disponível no marketplace e serve como base para análises de categorias, desempenho de vendas e variedade da oferta.

**Conclusão**

A plataforma possui **32.951 produtos**, oferecendo um catálogo diversificado para os consumidores.

## Exploratory Analysis 06 - Quantidade de categorias de produtos

**Pergunta**

Quantas categorias de produtos existem na plataforma?

**Resultado**

Foram encontradas **73 categorias** de produtos.

**Impacto no negócio**

A quantidade de categorias representa a diversidade do catálogo e possibilita análises de desempenho, participação nas vendas e distribuição dos produtos.

**Conclusão**

O marketplace possui **73 categorias**, indicando um portfólio diversificado de produtos.

## Exploratory Analysis 07 - Categorias com maior quantidade de produtos

**Pergunta**

Quais categorias possuem a maior quantidade de produtos cadastrados?

**Resultado**

A categoria com maior quantidade de produtos é **cama_mesa_banho**, com **3.029 produtos**, seguida por **esporte_lazer**, com **2.867**, e **moveis_decoracao**, com **2.657**.

Também foram identificados **610 produtos sem categoria**.

**Impacto no negócio**

A distribuição dos produtos permite identificar quais segmentos possuem maior variedade no catálogo. Produtos sem categoria podem prejudicar análises de mix e desempenho por categoria.

**Conclusão**

O catálogo apresenta maior concentração de produtos nas categorias `cama_mesa_banho`, `esporte_lazer` e `moveis_decoracao`. A existência de 610 produtos sem categoria representa uma limitação que deve ser considerada nas análises por categoria.

## Exploratory Analysis 08 - Categorias com maior volume de vendas

**Pergunta**

Quais categorias possuem o maior volume de itens vendidos?

**Resultado**

A categoria **cama_mesa_banho** apresentou o maior volume, com **11.115 itens vendidos**, seguida por **beleza_saude**, com **9.670**, e **esporte_lazer**, com **8.641**.

**Impacto no negócio**

A análise permite identificar os segmentos com maior volume de vendas e comparar o desempenho comercial com a quantidade de produtos disponíveis em cada categoria.

**Conclusão**

`cama_mesa_banho` lidera tanto em quantidade de produtos cadastrados quanto em volume de itens vendidos. Entretanto, algumas categorias apresentam posições diferentes quando analisamos vendas, demonstrando que variedade de catálogo não é necessariamente igual a volume de vendas.

## Exploratory Analysis 09 - Faturamento total

**Pergunta**

Qual foi o faturamento total dos produtos vendidos?

**Resultado**

O faturamento total dos produtos vendidos foi de **R$ 13.591.643,70**.

**Impacto no negócio**

Esse indicador representa o valor total dos produtos comercializados na plataforma e serve como uma das principais métricas financeiras para avaliar o desempenho do marketplace.

**Conclusão**

A base registra aproximadamente **R$ 13,59 milhões** em vendas de produtos. Esse valor será utilizado como referência para análises de faturamento por categoria, período e região.

## Exploratory Analysis 10 - Valor total de frete

**Pergunta**

Qual foi o valor total de frete registrado nos pedidos?

**Resultado**

O valor total de frete foi de **R$ 2.251.909,54**.

**Impacto no negócio**

O frete representa uma parcela relevante do valor movimentado nas vendas e pode influenciar a decisão de compra, a margem e o desempenho logístico.

**Conclusão**

A operação registrou aproximadamente **R$ 2,25 milhões em valores de frete**. Esse indicador permite avaliar posteriormente o peso do frete em relação ao valor dos produtos vendidos.

## Exploratory Analysis 11 - Valor total de produtos + frete

**Pergunta**

Qual foi o valor total considerando produtos e frete?

**Resultado**

O valor total foi de **R$ 15.843.553,24**, sendo R$ 13.591.643,70 referentes aos produtos e R$ 2.251.909,54 referentes ao frete.

**Impacto no negócio**

A análise permite avaliar o valor financeiro movimentado considerando tanto os produtos quanto o componente logístico.

**Conclusão**

Considerando produtos e frete, o marketplace movimentou aproximadamente **R$ 15,84 milhões** no período analisado.

## Exploratory Analysis 12 - Ticket médio por pedido

**Pergunta**

Qual é o valor médio dos pedidos considerando produtos e frete?

**Resultado**

O ticket médio foi de aproximadamente **R$ 160,58 por pedido**.

**Impacto no negócio**

O ticket médio permite avaliar o valor financeiro médio de cada pedido e serve como indicador para análises de comportamento de compra e estratégias comerciais.

**Conclusão**

Considerando produtos e frete, cada pedido movimentou em média aproximadamente **R$ 160,58**.

## Exploratory Analysis 13 - Faturamento por categoria

**Pergunta**

Quais categorias geram maior faturamento?

**Resultado**

A categoria **beleza_saude** apresentou o maior faturamento, com **R$ 1.258.681,34**, seguida por **relogios_presentes**, com **R$ 1.205.005,68**, e **cama_mesa_banho**, com **R$ 1.036.988,68**.

**Impacto no negócio**

A análise demonstra que volume de itens vendidos e faturamento são métricas diferentes. Uma categoria pode vender menos unidades e ainda gerar maior faturamento devido ao maior valor médio dos produtos.

**Conclusão**

`beleza_saude` lidera o faturamento, embora `cama_mesa_banho` tenha apresentado o maior volume de itens vendidos. Isso evidencia a importância de analisar tanto quantidade de vendas quanto valor financeiro.

## Exploratory Analysis 14 - Preço médio por categoria

**Pergunta**

Quais categorias possuem os produtos com maior preço médio?

**Resultado**

A categoria **pcs** apresentou o maior preço médio, com **R$ 1.098,34** por item, seguida por **portateis_casa_forno_e_cafe**, com **R$ 624,29**, e **eletrodomesticos_2**, com **R$ 476,12**.

**Impacto no negócio**

O preço médio ajuda a diferenciar categorias de alto valor unitário das categorias que dependem de grande volume de vendas. Uma categoria pode vender menos unidades e ainda apresentar produtos de maior valor.

**Conclusão**

Existe uma grande diferença de preço médio entre as categorias. A categoria `pcs` apresenta o maior valor médio por item, demonstrando que volume de vendas e valor unitário são dimensões diferentes do desempenho comercial.

## Exploratory Analysis 15 - Faturamento por estado

**Pergunta**

Quais estados apresentam o maior faturamento?

**Resultado**

São Paulo apresentou o maior faturamento, com **R$ 5.202.955,05**, seguido pelo Rio de Janeiro, com **R$ 1.824.092,67**, e Minas Gerais, com **R$ 1.585.308,03**.

**Impacto no negócio**

A concentração de faturamento por estado permite identificar os principais mercados consumidores e pode orientar estratégias comerciais, logísticas e de expansão regional.

**Conclusão**

O faturamento apresenta forte concentração na região Sudeste, com destaque para São Paulo, que lidera de forma significativa o volume financeiro movimentado.

## Exploratory Analysis 16 - Quantidade de pedidos por estado

**Pergunta**

Quais estados possuem a maior quantidade de pedidos?

**Resultado**

São Paulo apresentou a maior quantidade de pedidos, com **41.746**, seguido pelo Rio de Janeiro, com **12.852**, e Minas Gerais, com **11.635**.

**Impacto no negócio**

A distribuição dos pedidos permite identificar os principais mercados consumidores e comparar o volume de pedidos com o faturamento gerado por cada estado.

**Conclusão**

Existe forte concentração de pedidos na região Sudeste, especialmente em São Paulo. O padrão é semelhante ao observado na análise de faturamento, indicando que os estados com maior volume de pedidos também estão entre os principais geradores de receita.

## Exploratory Analysis 17 - Ticket médio por estado

**Pergunta**

Quais estados apresentam o maior valor médio por pedido?

**Resultado**

A Paraíba apresentou o maior ticket médio, com **R$ 265,01**, seguida pelo Acre, com **R$ 242,84**, e pelo Amapá, com **R$ 239,16**.

**Impacto no negócio**

A análise demonstra que volume de pedidos e valor médio por pedido são métricas diferentes. Estados com menor quantidade de pedidos podem apresentar valores médios superiores.

**Conclusão**

São Paulo lidera em quantidade de pedidos e faturamento, mas não apresenta o maior ticket médio. Estados como Paraíba, Acre e Amapá possuem tickets médios superiores, embora apresentem menor volume de pedidos.

## Exploratory Analysis 18 - Faturamento mensal

**Pergunta**

Como o faturamento evoluiu ao longo do período?

**Resultado**

O faturamento apresentou crescimento ao longo de 2017, passando de **R$ 247.303,02 em janeiro** para **R$ 1.010.271,37 em outubro**.

**Impacto no negócio**

A evolução mensal permite identificar períodos de crescimento e acompanhar a expansão das vendas ao longo do tempo.

**Observação**

Os primeiros meses de 2016 apresentam valores muito baixos e irregulares devido ao pequeno volume de pedidos no início do período analisado.

**Conclusão**

O faturamento apresentou uma tendência de crescimento durante 2017, com destaque para outubro, quando ultrapassou **R$ 1 milhão**.

## Exploratory Analysis 19 - Quantidade de pedidos por mês

**Pergunta**

Como a quantidade de pedidos evoluiu ao longo do tempo?

**Resultado**

A quantidade de pedidos apresentou crescimento ao longo de 2017. O maior volume ocorreu em **novembro de 2017**, com **7.451 pedidos**, seguido por dezembro, com **5.624 pedidos**.

**Impacto no negócio**

O crescimento da quantidade de pedidos demonstra aumento do volume de vendas ao longo do período. A comparação com o faturamento permite identificar se o crescimento da receita ocorre devido ao aumento da quantidade de pedidos ou ao aumento do valor médio dos pedidos.

**Conclusão**

2017 apresentou forte crescimento no volume de pedidos, com novembro registrando o maior número de pedidos do período analisado.

## Exploratory Analysis 20 - Ticket médio mensal

**Pergunta**

Como o valor médio dos pedidos evoluiu ao longo do tempo?

**Resultado**

O ticket médio apresentou variações ao longo do período. Em janeiro de 2017, o valor médio foi de aproximadamente **R$ 173,88**, enquanto em junho de 2017 foi de **R$ 156,35**.

**Impacto no negócio**

A comparação entre ticket médio, quantidade de pedidos e faturamento permite identificar se o crescimento da receita está sendo causado por pedidos de maior valor ou pelo aumento do volume de pedidos.

**Conclusão**

O crescimento do faturamento ao longo de 2017 não foi acompanhado necessariamente pelo aumento do ticket médio. Em determinados períodos, o faturamento cresceu mesmo com redução do valor médio por pedido, indicando que o aumento do volume de pedidos foi um dos principais fatores responsáveis pelo crescimento da receita.

## Exploratory Analysis 21 - Clientes únicos por mês

**Pergunta**

Quantos clientes únicos realizaram compras em cada mês?

**Resultado**

A quantidade de clientes únicos apresentou crescimento ao longo de 2017, passando de **765 clientes em janeiro** para **7.430 em novembro**.

Em novembro de 2017 foram registrados **7.451 pedidos** e **7.430 clientes únicos**, uma diferença de apenas **21 pedidos**.

**Impacto no negócio**

A comparação entre clientes únicos e quantidade de pedidos permite avaliar a frequência de compra e identificar possíveis comportamentos de recorrência.

**Conclusão**

O crescimento do volume de pedidos ao longo de 2017 foi acompanhado pelo crescimento da quantidade de clientes. A proximidade entre o número de pedidos e clientes únicos indica que, em grande parte do período, a maioria dos clientes realizou apenas um pedido no mês.

## Exploratory Analysis 22 - Pedidos por cliente por mês

**Pergunta**

Quantos pedidos, em média, cada cliente realizou por mês?

**Resultado**

A média de pedidos por cliente permaneceu próxima de **1,00** durante praticamente todo o período analisado. Em novembro de 2017, foram registrados **7.451 pedidos** para **7.430 clientes únicos**, resultando em aproximadamente **1,00 pedido por cliente**.

**Impacto no negócio**

O indicador permite avaliar a recorrência de compras dentro do mesmo mês e pode ajudar a identificar oportunidades de estratégias de retenção e recompra.

**Conclusão**

A análise indica **baixa recorrência de compras no mesmo mês**. A maioria dos clientes realizou apenas um pedido mensalmente, enquanto uma parcela menor realizou pedidos adicionais.

## Exploratory Analysis 23 - Clientes com mais de um pedido no mês

**Pergunta**

Quantos clientes realizaram mais de um pedido no mesmo mês?

**Resultado**

Foram identificados **22 meses** com ocorrência de clientes realizando mais de um pedido no mesmo mês. O maior número ocorreu em **novembro de 2017**, com **109 clientes com recompra**.

**Impacto no negócio**

A análise permite identificar clientes que apresentam comportamento de recompra dentro do mesmo mês, ajudando a avaliar a recorrência e o potencial de estratégias de fidelização.

**Conclusão**

Apesar de a média de pedidos por cliente permanecer próxima de 1,00, existe uma parcela de clientes que realiza compras recorrentes no mesmo mês. Novembro de 2017 apresentou o maior número de clientes com recompra, indicando maior recorrência nesse período.

## Exploratory Analysis 24 - Taxa de recompra mensal

**Pergunta**

Qual percentual dos clientes realizou mais de um pedido no mesmo mês?

**Resultado**

A taxa de recompra permaneceu relativamente baixa durante a maior parte do período analisado. Entre os meses com maior volume de clientes, fevereiro de 2018 apresentou taxa de **2,28%**, com 150 clientes realizando mais de um pedido entre 6.569 clientes únicos.

Setembro de 2018 apresentou **14,29%**, porém esse resultado foi calculado sobre apenas 14 clientes e não deve ser utilizado para comparação devido ao baixo volume de dados.

**Impacto no negócio**

A baixa taxa de recompra indica uma oportunidade para estratégias de retenção, relacionamento com clientes e incentivo à segunda compra.

**Conclusão**

A maior parte dos clientes realizou apenas uma compra no mesmo mês. A taxa de recompra geralmente permaneceu abaixo de 3%, indicando potencial para ações de fidelização e campanhas de incentivo à recompra.

## Exploratory Analysis 25 - Taxa de cancelamento

**Pergunta**

Qual percentual dos pedidos realizados foi cancelado?

**Resultado**

A análise identificou 625 pedidos cancelados, representando uma taxa de cancelamento de **0,63%** em relação ao total de pedidos.

**Impacto no negócio**

A baixa taxa de cancelamento indica que a maior parte dos pedidos não foi cancelada. Esse indicador permite acompanhar a eficiência do processo de vendas e identificar possíveis problemas que possam levar ao cancelamento.

**Conclusão**

A taxa de cancelamento de 0,63% representa uma pequena parcela dos pedidos analisados. O acompanhamento desse indicador é importante para manter a qualidade da operação e identificar oportunidades de melhoria na experiência dos clientes.

# Conclusão Geral do Projeto

A análise dos dados do e-commerce brasileiro permitiu avaliar diferentes aspectos da operação, incluindo vendas, faturamento, comportamento dos clientes e desempenho dos pedidos.

Entre os principais resultados, destacam-se:

- **Faturamento:** aproximadamente R$ 15,84 milhões em receita analisada.
- **Recompra:** a taxa permaneceu geralmente abaixo de 3% nos meses com maior volume de clientes, indicando oportunidades para estratégias de fidelização.
- **Cancelamentos:** a taxa identificada foi de 0,63%, representando uma pequena parcela dos pedidos.

## Considerações finais

Os resultados demonstram como a análise de dados pode contribuir para a compreensão do desempenho de um negócio e apoiar decisões estratégicas.

As principais oportunidades identificadas estão relacionadas ao aumento da retenção de clientes, ao incentivo à recompra e ao acompanhamento contínuo dos indicadores de vendas e operação.

O projeto também permitiu aplicar conceitos de SQL, como JOINs, agregações, subconsultas, CTEs e funções de janela, transformando dados brutos em informações relevantes para o negócio.