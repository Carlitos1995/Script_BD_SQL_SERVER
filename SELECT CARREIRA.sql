use [Balta]
SELECT
	[Carreira].[Id],
	[Carreira].[Titulo],
	[CareerItem].[CareerId],
	[CareerItem].[Titulo]
FROM
	[Carreira]
INNER JOIN
    [CareerItem] ON [CareerItem].[CareerId] = [Carreira].[Id]
ORDER BY
	[Carreira].[Titulo]