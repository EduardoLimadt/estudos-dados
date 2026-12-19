/* Aplicando uma aula nova onde uso AS para apelidar a 
coluna, mas o destaque é que o apelido serve como referencia 
para ser puxado mais abaixo.
*/
SELECT
	ProductName AS [Nome do Produto],
	UnitPrice AS [Preço Unitario]
FROM
	DimProduct
ORDER BY [Preço Unitario] DESC

-- Quantos produtos tem um preço unitário maior que $1000?

SELECT
	ProductName,
	Unitprice
FROM
	DimProduct
WHERE UnitPrice >= 1000
ORDER BY UnitPrice

-- Usando WHERE para filtrar pelo nome. 

SELECT 
	BrandName AS [Marca],
	ProductName AS [Nome do Produto]
FROM
	DimProduct
WHERE BrandName = 'Contoso'

-- Usando WHERE para filtrar por data de Nascimento

SELECT 
	*
FROM
	DimCustomer
WHERE BirthDate >= '1970-12-31'
ORDER BY BirthDate 

-- IMPORTANTE: Usar a data de nascimento no formato ISO, ANO-MES-DIA
