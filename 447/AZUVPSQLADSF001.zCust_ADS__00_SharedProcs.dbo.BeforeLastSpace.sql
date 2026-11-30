SET ANSI_NULLS ON
SET QUOTED_IDENTIFIER ON


CREATE FUNCTION [zCust_ADS__00_SharedProcs].[dbo].[BeforeLastSpace](@string VARCHAR(MAX))
RETURNS VARCHAR(MAX)
BEGIN
RETURN CASE WHEN @string like '% %' THEN ltrim(rtrim(REPLACE(@string,REVERSE(SUBSTRING(REVERSE(@string), 1, CHARINDEX(' ', REVERSE(@string)) - 1)),''))) ELSE @string END
END


 

