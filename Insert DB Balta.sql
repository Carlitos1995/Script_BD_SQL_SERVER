/*
DECLARE @studentId UNIQUEIDENTIFIER = (SELECT NEWID())*/

--SELECT *FROM [Estudante]

--INSERT INTO [Estudante] VALUES (@studentId,'Carlos Neto', 'Carlos@gmail.com','Capa PP', '933778899', '2000-12-2','2026-12-6')
/*
DECLARE @studentId UNIQUEIDENTIFIER = (SELECT NEWID())
INSERT INTO [Estudante] VALUES (@studentId,'Zenilda Araujo', 'Zenilda@gmail.com','Carreira PP', '922009988', '1995-12-2','2026-12-6')
*/

use [Balta]
SELECT *FROM [Autor]
SELECT *FROM [Course]
SELECT *FROM [Estudante]
SELECT * FROM [Category]  
SELECT * FROM [Carreira] 
SELECT * FROM [CareerItem]  

use [Balta]
DECLARE @carreiraId UNIQUEIDENTIFIER = (SELECT NEWID())
INSERT INTO [Carreira] VALUES (@carreiraId,'mobile', 'mobile vida', 'www.mobile',7,0,1, 'programas')


 INSERT INTO [CareerItem] VALUES ('1A01F8FA-4041-4851-9DEF-2CAE7D3059B8','C9E8207B-DC51-4B03-874F-3074455CB6DE','Especilista FullStack', 'Terminou 2027', 1)

DECLARE @autorId UNIQUEIDENTIFIER = (SELECT NEWID())
INSERT INTO [Autor] VALUES (@autorId,'Cardoso', 'P. Avançada', 'fimg', 'www.bio','www','cardoso@gmail.com',0)

DECLARE @courseId UNIQUEIDENTIFIER = (SELECT NEWID())
INSERT INTO [Course] VALUES (@courseId,'FP', 'Programação',' Fundamentos', 'www.fp',0,4, '2027-02-01','2027-02-01', 1,1,0, 'A31BF971-661C-4001-ABFD-F556E86A64C0','6F4F9064-79C3-49EC-BF3C-5F2F4855AFBF', 'programas')

DECLARE @categoryId UNIQUEIDENTIFIER = (SELECT NEWID())
INSERT INTO [Category] VALUES (@categoryId,'Fullstack', 'www.fullstack','Fullstack ', 2, 'Melhor TI',2)

INSERT INTO [Category] VALUES (@categoryId,'BackEnd', 'www.backend','Servidor ', 1, 'Paixão TI','1')

INSERT INTO [Category] VALUES (@categoryId,'FrontEnd', 'www.frontEnd','DEsigner ', 0, 'Está em Alta','000')

