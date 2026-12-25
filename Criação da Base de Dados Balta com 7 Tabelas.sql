CREATE DATABASE [Balta]
GO

USE[Balta]
GO

CREATE TABLE [Estudante](
	[Id] uniqueidentifier NOT NULL,
	[Nome] NVARCHAR(80) NOT NULL,
	[Email] NVARCHAR(180) NOT NULL,
	[Documento] NVARCHAR(20) NOT NULL,
	[Telefone] NVARCHAR(20) NOT NULL,
	[DataNascimento] DATETIME NULL,
	[DataCriacao] DATETIME NOT NULL DEFAULT(GETDATE()),

	CONSTRAINT [PK_Estudante] PRIMARY KEY([Id])

);
GO

CREATE TABLE [Autor](
	[Id] uniqueidentifier NOT NULL,
	[Nome] NVARCHAR(80) NOT NULL,
	[Titulo] NVARCHAR(80) NOT NULL,
	[Imagem] NVARCHAR(1024) NOT NULL,
	[Bio] NVARCHAR(2000) NOT NULL,
	[Url] NVARCHAR(450) NOT NULL,
	[Email] NVARCHAR(160) NOT NULL,
	[Type] TINYINT NOT NULL,

	CONSTRAINT [PK_Autor] PRIMARY KEY([Id])
);
GO

CREATE TABLE [Carreira](
	[Id] uniqueidentifier NOT NULL,
	[Titulo] NVARCHAR(180) NOT NULL,
	[Summary] NVARCHAR(2000) NOT NULL,
	[Url] NVARCHAR(1024) NOT NULL,
	[DurationInMinutes] INT NOT NULL,
	[Active] BIT NOT NULL,
	[Featured] BIT NOT NULL,
	[Tags] NVARCHAR(160) NOT NULL,

	CONSTRAINT [PK_Carreira] PRIMARY KEY([Id])
);
GO

CREATE TABLE [Category](
	[Id] uniqueidentifier NOT NULL,
	[Titulo] NVARCHAR(180) NOT NULL,
	[Url] NVARCHAR(1024) NOT NULL,
	[Summary] NVARCHAR(2000) NOT NULL,
	[Order] INT NOT NULL,
	[Description] TEXT NOT NULL,
	[Featured] BIT NOT NULL,

	CONSTRAINT [PK_Category] PRIMARY KEY([Id])
);
GO

CREATE TABLE [Course](
	[Id] uniqueidentifier NOT NULL,
	[Tag] NVARCHAR(20) NOT NULL,
	[Titulo] NVARCHAR(180) NOT NULL,
	[Summary] NVARCHAR(2000) NOT NULL,
	[Url] NVARCHAR(1024) NOT NULL,
	[Level] TINYINT NOT NULL,
	[DurationInMinutes] INT NOT NULL,
    [CreateDate] DATETIME NOT NULL,
	[LastUpdateDate] DATETIME NOT NULL,
	[Active] BIT NOT NULL,
	[Free] BIT NOT NULL,
	[Featured] BIT NOT NULL,
	[AuthorId] uniqueidentifier NOT NULL,
	[CategoryId] uniqueidentifier NOT  NULL,
	[Tags] NVARCHAR(160) NOT NULL,

	CONSTRAINT [PK_Course] PRIMARY KEY([Id]),
	CONSTRAINT [PK_Course_Autor_AutorId] FOREIGN KEY([AuthorId]) REFERENCES [Autor]([Id]), 
	CONSTRAINT [PK_Course_Category_AutorId] FOREIGN KEY([CategoryId]) REFERENCES [Category]([Id])
)
GO

CREATE TABLE [CareerItem](
	[CareerId] uniqueidentifier NOT NULL,
	[CourseId] uniqueidentifier NOT NULL,
	[Titulo] NVARCHAR(180) NOT NULL,
	[Description] TEXT NOT NULL,
	[Order] TINYINT NOT NULL,
	
	
	CONSTRAINT [PK_CareerItem] PRIMARY KEY([CourseId],[CareerId]),
	CONSTRAINT [PK_CareerItem_Career_CarreiraId] FOREIGN KEY([CareerId]) REFERENCES [Carreira]([Id]), 
	CONSTRAINT [PK_Course_Carreer_CourseId] FOREIGN KEY([CourseId]) REFERENCES [Course]([Id])
)
GO


CREATE TABLE [StudentCourse](
	[CourseId] uniqueidentifier NOT NULL,
	[StudentId] uniqueidentifier NOT NULL,
	[Progress] TINYINT NOT NULL,
	[Favorite] BIT NOT NULL,
	[StartDate] DATETIME NOT NULL,
	[LastUpdateDate] DATETIME  NULL DEFAULT(GETDATE()),
	CONSTRAINT [PK_StudentCourse] PRIMARY KEY([CourseId],[StudentId]),
	CONSTRAINT [PKStudentCourse_Career_CarreiraId] FOREIGN KEY([StudentId]) REFERENCES [Estudante]([Id]), 
	CONSTRAINT [StudentCourse_Carreer_CourseId] FOREIGN KEY([CourseId]) REFERENCES [Course]([Id])
)
GO