SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON



CREATE FUNCTION [xMSmith].[dbo].[BEFORELast3Characters](@string VARCHAR(MAX),@Char VARCHAR(1))
RETURNS VARCHAR(MAX)
BEGIN

		DECLARE @LEN int = 0
		DECLARE @String_II nvarchar(max) = @string,
				@x xml

		SELECT @x = CAST('<a>'+REPLACE(REVERSE(@String_II),@Char,'</a><a>')+'</a>' as xml)

		Select @Len = LEN(REVERSE(@x.value('/a[3]','nvarchar(max)')) + ' ' + REVERSE(@x.value('/a[2]','nvarchar(max)')) + ' ' + REVERSE(@x.value('/a[1]','nvarchar(max)')))


		RETURN CASE WHEN @string like '%'+@Char+'%' THEN ltrim(rtrim(SUBSTRING(@string, 1,LEN(@string) - @Len))) ELSE @string END
		


END



