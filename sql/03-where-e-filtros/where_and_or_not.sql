-- Usando WHERE, AND, OR e NOT

/* 

AND Mostra as linhas onde todas as condições
forem atendidas.
No exemplo ele me retonar tudo que tem o BrandName
'Contoso' e for de cor 'Silver'.

*/

SELECT 
	*
FROM
	DimProduct
WHERE 
	BrandName = 'Contoso' 
	AND ColorName = 'Silver'

-- Trabalhar com OR agora.

/*

OR mostra as linhas da tabela se pelo menos uma
das condiçoes forem atendidas.
No exemplo ele me retorna tudo que tiver cor Blue e Silver

*/

SELECT
	*
FROM
	DimProduct
WHERE
	ColorName = 'Blue'
	OR ColorName = 'Silver'

-- Trabalhar com o NOT agora.

/*

NOT vai mostrar o oposto do que for considerado no
filtro. Ex: mostra todas a linhas que não forem da 
cor 'Blue'.

*/

SELECT
	*
FROM
	DimProduct
WHERE 
	NOT ColorName = 'Blue'