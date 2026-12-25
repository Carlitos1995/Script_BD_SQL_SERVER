
/*
SELECT TOP 2 * FROM [Curso]

SELECT DISTINCT TOP 100
	[Nome]
FROM
    [Categoria]



SELECT  TOP 100
	[Id], [Nome], [CategoriaId]
FROM
    [Curso]

WHERE
	[Id] = 1 OR [CategoriaId] = 1
*/

SELECT  TOP 100
	[Id], [Nome], [CategoriaId]
FROM
    [Curso]

--WHERE
--	[Id] = 1 OR [CategoriaId] = 1
ORDER BY
	[Nome] DESC