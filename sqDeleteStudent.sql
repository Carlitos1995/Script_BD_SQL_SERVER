
CREATE OR ALTER PROCEDURE sqDeleteStudent(
   @StudentId UNIQUEIDENTIFIER	
)
AS
	BEGIN TRANSACTION
	    DELETE FROM
			[StudentCourse]
		WHERE
			[StudentId] = @StudentId

		DELETE FROM
			[Estudante]
		WHERE
			[Id] = @StudentId
	COMMIT