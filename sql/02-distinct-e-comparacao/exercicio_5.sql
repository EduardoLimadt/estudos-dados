/* Exercicio 5
Preciso de investigar e descobrir se existe
algum produto que ainda nao foi vendido.
*/

SELECT DISTINCT
	ProductKey
FROM
	FactSales

SELECT
	ProductKey
FROM
	DimProduct

/* Usei a tabela de vendas, para descobrir a quantidade de produtos vendidos,
deu um total de 2516 produtos vendidos, fui ver quantos produtos
tinham cadastrados na tabela de produtos, que tinha um total de 2517, ou seja
um produto nao foi vendido ou passado errado na hora da venda. */ 