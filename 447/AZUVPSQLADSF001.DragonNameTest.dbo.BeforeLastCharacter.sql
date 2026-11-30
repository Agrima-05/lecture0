SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON




CREATE FUNCTION [DragonNameTest].[dbo].[BeforeLastCharacter](@string VARCHAR(MAX),@Char VARCHAR(1))
RETURNS VARCHAR(MAX)
BEGIN
RETURN CASE WHEN @string like '%'+@Char+'%' THEN REVERSE(SUBSTRING(REVERSE(@string), CHARINDEX(@Char, REVERSE(@string)) + 1,LEN(@String))) ELSE @string END
END


 



