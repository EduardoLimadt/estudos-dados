
/* Exercicio 3
Preciso descobrir quem são os primeiros 100 clientes. Depois adaptei o codigo,
para puxar apenas o primeiro nome, email e data de aniversdario.
Aproveitando coloquei um apelido nas colunas. */

SELECT TOP (100)
	FirstName AS [Nome do Cliente],
	EmailAddress AS [Email],
	BirthDate AS [Data de Nascimento]
FROM
	DimCustomer
ORDER BY 
	CustomerKey

/*
Preciso puxar os 20% primeiros clientes
*/
SELECT TOP (20) PERCENT
	*
FROM
	DimCustomer
ORDER BY
	CustomerKey


