SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON



CREATE FUNCTION [xMSmith].[dbo].[Before1stCharacter](@string VARCHAR(MAX),@char VARCHAR(1))
RETURNS VARCHAR(MAX)
BEGIN

--if IsNULL(@string,'') LIKE '' return null

RETURN CASE WHEN @String like '%' + @char + '%' THEN LTRIM(RTRIM(Substring(@string,1,CHARINDEX(@char,@string)-1))) ELSE @String END

END


