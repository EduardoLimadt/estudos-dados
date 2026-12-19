-- Verificar a quantidade de produtos na base.
SELECT
	*
FROM
	DimProduct
-- A quantidade de produtos está batendo
-- 2517 produtos cadastrados na base
--
-- Verificar a mudança na base de clientes.
SELECT
	*
FROM
	DimCustomer
/* Na verificação a gente precebe uma leve diminuição
da qunatidade de clientes,temos um total de 18.869
um sinal de alerta deve ser ligado. */
