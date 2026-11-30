SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON



create FUNCTION [xMSmith].[dbo].[Before4thCharacter](@string VARCHAR(MAX),@char VARCHAR(1))
RETURNS VARCHAR(MAX)
BEGIN

		DECLARE @LEN int = 0
		DECLARE @String_II nvarchar(max) = @string,
				@x xml

		SELECT @x = CAST('<a>'+REPLACE((@String_II),@Char,'</a><a>')+'</a>' as xml)

		Select @Len = LEN(@x.value('/a[1]','nvarchar(max)') + ' ' + @x.value('/a[2]','nvarchar(max)') + ' ' + @x.value('/a[3]','nvarchar(max)') + ' ' + @x.value('/a[4]','nvarchar(max)'))


		RETURN CASE WHEN @string like '%'+@Char+'%' THEN ltrim(rtrim(SUBSTRING(@string, 1,@Len))) ELSE @string END
		


END

