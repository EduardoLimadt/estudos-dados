-- MINI-PROJETO: PERGUNTAS DE NEGÓCIO
-- Perguntas de negócio respondidas em SQL, numa base de exemplo de vendas
-- (DimProduct, DimStore, DimCustomer e FactSales).
-- Cada pergunta tem a consulta, a descoberta (o que os dados mostram) e,
-- quando teve, o aprendizado (o que eu precisei entender pra chegar lá).


-- PERGUNTA 1
-- Quais são os 10 produtos mais caros da base?
-- Mostre só o nome do produto e o preço, com apelidos em português.
-- Pense em: ordenação e limite de linhas.

-- Consulta:
SELECT TOP (10)
	ProductName AS [Nome do Produto],
	UnitPrice AS [Preço Unitario]	
FROM
	DimProduct
ORDER BY UnitPrice DESC

-- Descoberta:
/* Segue a lista dos 10 produtos mais caros, dos 10 produtos listados 7 são o mesmo
produto porém de cor diferente. 
*/

-- PERGUNTA 2
-- Quais produtos da marca 'Contoso', nas cores 'Silver' ou 'Blue',
-- custam 1000 ou mais?
-- Pense em: combinar várias condições no filtro (cuidado com a ordem e os parênteses).

-- Consulta:

SELECT
	BrandName,
	ColorName,
	UnitPrice
FROM
	DimProduct
WHERE 
	BrandName = 'Contoso'
	AND (ColorName = 'Silver'
	OR ColorName = 'Blue')
	AND UnitPrice >= 1000

-- Descoberta:
/*
Temos 13 produtos da marca Contoso, de cor Blue ou Silver, que custam
$ 1000,00 ou mais.
*/

-- Aprendizado:
/*
Nessa questão específica tive dificuldade em entender a precedência
e o uso dos parênteses, mas depois que entendi as coisas andaram.
*/


-- PERGUNTA 3
-- Quais são as 10 lojas com mais funcionários?
-- Pense em: a tabela DimStore e a coluna EmployeeCount.

-- Consulta:
-- Obs: usei TOP (50) em vez de TOP (10) pra ver até onde o empate se estende.
SELECT TOP (10)
	StoreName,
	EmployeeCount
FROM
	DimStore
ORDER BY EmployeeCount DESC

-- Descoberta:
/*
A loja com mais funcionários é a loja online, com 325 funcionários listados.
Outro detalhe importante: o top 10 se estende até a 29ª posição, porque
da 4ª até a 29ª posição todas as lojas têm 95 funcionários.
*/

-- Aprendizado:
/*
Pra ver até onde o número 95 se repetia, ajustei a consulta pra TOP (50).
*/


-- PERGUNTA 4
-- Quais clientes nasceram depois de 1990, do mais velho pro mais novo?
-- Mostre só o primeiro nome e a data de nascimento (sem e-mail e outros dados pessoais).
-- Pense em: filtro por data (formato ANO-MES-DIA) e ordenação.

-- Consulta:
SELECT
	FirstName [Nome],
	BirthDate [Data de Nascimento]
FROM
	DimCustomer
WHERE BirthDate > '1990-12-31'
ORDER BY BirthDate

-- Descoberta:
/*
O enunciado pedia clientes nascidos depois de 1990, mas a base não tem ninguém
assim: o cliente mais novo nasceu em 26/12/1980.
Os 385 cadastros sem data de nascimento são clientes empresa, que só têm
o nome da companhia.
*/

-- Aprendizado:
/*
Ao ordenar pela data, os valores NULL aparecem primeiro. Por isso o TOP 10 e o
TOP 100 só retornavam NULL. Usei IS NOT NULL pra tirar os cadastros sem data
e ver o cliente mais novo.
*/

-- Consulta usada pra ver o cliente mais novo, sem os NULL:

SELECT
	FirstName [Nome],
	BirthDate [Data de Nascimento]
FROM
	DimCustomer
WHERE BirthDate IS NOT NULL
ORDER BY BirthDate


-- PERGUNTA 5
-- Quais cores de produto existem na base, sem repetir?
-- Pense em: como remover repetições do resultado.

-- Consulta:

SELECT DISTINCT
	ColorName
FROM
	DimProduct

-- Descoberta:
/*
Chegamos a um total de 16 cores diferentes no nosso portfolio de produtos.
*/
