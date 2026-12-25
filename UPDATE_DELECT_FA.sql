use [Cursos]

SELECT * FROM [Categoria]

use [Cursos]
SELECT * FROM [Curso]
/*
BEGIN TRANSACTION
	UPDATE
		[Categoria]
	SET
		[Nome] = 'BackEND'
	WHERE
		[Id] = 1 

COMMIT


	UPDATE
		[Categoria]
	SET
		[Nome] = 'BackEND'
	WHERE
		[Id] = 1 

	DELETE FROM [Categoria] WHERE [Id] = 4


	SELECT TOP 100
		MAX([Id])
	FROM
		[Categoria]

  use [Cursos]
	SELECT TOP 100
		*
	FROM
		[Curso]
	WHERE
		[Id] IN (1,18)


    use [Cursos]
	SELECT TOP 100
		[Id] AS [Codigo],
		[Nome]
	FROM
		[Curso]


use [Cursos]
SELECT TOP 100
	[Curso].[Id],
	[Curso].[Nome],
	[Categoria].[Id] AS [Categoria],
	[Categoria].[Nome]
FROM
	[Curso]
	INNER JOIN [Categoria]
		ON [Curso].[CategoriaId] = [Categoria].[Id]
*/
use [Cursos]

SELECT TOP 100
	[Categoria].[Id],
	[Categoria].[Nome],
	COUNT([Curso].[CategoriaId])AS [Cursos]
FROM
	[Categoria]
	INNER JOIN [Curso]
		ON [Curso].[CategoriaId] = [Categoria].[Id]
GROUP BY
	[Categoria].[Id],
	[Categoria].[Nome],
	[Curso].[CategoriaId]
HAVING
	COUNT([Curso].[CategoriaId]) > 3