/* Exercicio 2
Primeira parte devo selecionar os clientes e suas 
respectivas datas de aniversario.
Segunda parte era renomear, mas fiz tudo em um só.
*/
SELECT
	CustomerKey AS [ID do CLiente],
	FirstName AS [Nome do Cliente],
	EmailAddress AS [Email],
	BirthDate AS [Data de Nascimento]
FROM
	DimCustomer
