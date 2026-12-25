USE [Cursos]

INSERT INTO [Categoria]([Nome]) VALUES('BackEND')
INSERT INTO [Categoria]([Nome]) VALUES('FrontEND')
INSERT INTO [Categoria]([Nome]) VALUES('Mobile')
INSERT INTO [Categoria]([Nome]) VALUES('Full')

use [Cursos]

INSERT INTO [Curso]([Nome], [CategoriaId]) VALUES('Fundamentos de C#', 1)
INSERT INTO [Curso]([Nome], [CategoriaId]) VALUES('Fundamentos OOP', 1)
INSERT INTO [Curso]([Nome], [CategoriaId]) VALUES('Angular', 17)
INSERT INTO [Curso]([Nome], [CategoriaId]) VALUES('Flutter', 18)