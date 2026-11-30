SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON



CREATE FUNCTION [xMSmith].[dbo].[Before2ndCharacter](@string VARCHAR(MAX),@char VARCHAR(1))
RETURNS VARCHAR(MAX)
BEGIN
	DECLARE @STringII varchar(max)
		SET @STringII = ltrim(rtrim(Substring(@string,CHARINDEX(@char,@string)+1,LEN(@string))))

	RETURN CASE WHEN @String like '%' + @char + '%' + @char + '%' THEN LTRIM(RTRIM(Substring(@string,1,CHARINDEX(@char,@string)))) + ' ' + LTRIM(RTRIM(Substring(@STringII,1,CHARINDEX(@char,@STringII)-1))) ELSE @String END

END

