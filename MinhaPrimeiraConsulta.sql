
-- Selecionando o banco DimProduct
SELECT * FROM DimProduct

-- Selecionando colunas expecificas da tabela DimProduct
SELECT ProductName FROM DimProduct WHERE ProductKey IN (2, 52, 89, 105)
-- Para buscar vários valores em uma única coluna, o comando correto é o IN. Ele diz ao banco de dados: "traga os produtos cujo ID esteja dentro deste grupo".


-- 26/03/2026
-- Comandos SELECT TOP(N) e TOP(N) PECENT: retorna as N primeiras linhas

-- 1. Criei um código que retorna as 10 primeiras linhas da tabela de Produtos.

SELECT TOP(10) * FROM DimProduct

-- 2. Retorna as 10% primeiras linhas da tabela Cliente

SELECT TOP(10) PERCENT * FROM DimCustomer


-- Comando SELECT DISTINCT: retorna os valores distintos de uma tabela

-- Retorna todas as linhas da tabela dimProduct
SELECT * FROM DimProduct

-- Retorna os valores distintos da coluna colorName da tabela dimProduct
SELECT DISTINCT ColorName FROM DimProduct 


-- Retorna todas as linhas da tabela dimEmployee
SELECT * 
	FROM DimEmployee
-- Retorna os valores distintos da coluna DepartmentName da tabela dimEmployee
SELECT
	DISTINCT DepartmentName
FROM
	DimEmployee

-- Comando AS: Renomeando colunas (aliasing)

-- Seleciona as 3 colunas da tabela dimProduct: ProductName, BrandName e ColorName
SELECT
	ProductName AS 'Nome do Produto', -- Para nomes compostos deve-se usar aspas simples para o progama entender que se trata de um texto
	BrandName AS Marca,
	ColorName AS Cor
FROM
	DimProduct