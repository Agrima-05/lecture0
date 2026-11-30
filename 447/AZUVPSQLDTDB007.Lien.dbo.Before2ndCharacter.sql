/* Source: DWS-ETL01.DATATREE.LOCAL | Lien | dbo.Before2ndCharacter | type=FN | staged_for_host_folder=AZUVPSQLDTDB007.datatree.local (package runs on AZUVPSQLDTDB007.datatree.local / execution SQL) */


CREATE FUNCTION [Lien].[dbo].[Before2ndCharacter](@string VARCHAR(MAX),@char VARCHAR(1))
RETURNS VARCHAR(MAX)
BEGIN
	DECLARE @STringII varchar(max)
		SET @STringII = Substring(@string,CHARINDEX(@char,@string)+1,LEN(@string))

	RETURN CASE WHEN @String like '%' + @char + '%' + @char + '%' THEN Substring(@string,1,CHARINDEX(@char,@string)) + ' ' + LTRIM(RTRIM(Substring(@STringII,1,CHARINDEX(@char,@STringII)-1))) ELSE @String END
END


