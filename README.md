# Análise de Vendas | E-commerce Olist

Projeto de análise de dados com SQL Server e Power BI, usando o dataset público
"Brazilian E-Commerce Public Dataset by Olist" (Kaggle), com cerca de 100 mil pedidos.

## Dashboard
![Dashboard](dashboard_olist.png.png)

## Ferramentas
SQL Server (T-SQL), SSMS e Power BI.

## Perguntas respondidas
1. Quais categorias mais faturam?
2. Como a receita e os pedidos evoluem mês a mês?
3. Quais estados concentram mais pedidos?
4. Qual o ticket médio por forma de pagamento?
5. Quanto tempo as entregas levam e quantas atrasam?

## Principais conclusões
- As vendas de itens somam cerca de R$ 13,6 milhões no período analisado (sem frete).
- Pedidos e receita cresceram ao longo de 2017, com pico em novembro de 2017,
  período que coincide com a Black Friday. A queda no fim da série se deve aos
  últimos meses do arquivo, que têm poucos registros.
- São Paulo concentra a maior parte dos pedidos, bem à frente de Rio de Janeiro
  e Minas Gerais.
- As categorias que mais faturam são health_beauty, watches_gifts e bed_bath_table.
- O cartão de crédito responde por cerca de 74% dos pedidos, e o boleto por cerca de 19%.
- Foram 96.470 pedidos entregues, com prazo médio de 12,5 dias. Cerca de 8,1%
  chegaram depois da data estimada.

## Observação sobre os dados
Na importação dos CSVs, os valores monetários entraram 100 vezes maiores. O problema
foi identificado ao comparar o total calculado com o esperado e corrigido nas views
(06_criar_views.sql). As consultas 01 a 04 e o dashboard leem os valores dessas views,
então o 06_criar_views.sql deve ser executado antes delas.

## Arquivos
Scripts SQL numerados na ordem de execução (00 a 07) e o print do dashboard.
