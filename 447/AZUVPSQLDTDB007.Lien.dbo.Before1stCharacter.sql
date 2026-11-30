/* Source: DWS-ETL01.DATATREE.LOCAL | Lien | dbo.Before1stCharacter | type=FN | staged_for_host_folder=AZUVPSQLDTDB007.datatree.local (package runs on AZUVPSQLDTDB007.datatree.local / execution SQL) */

create FUNCTION [Lien].[dbo].[Before1stCharacter](@string VARCHAR(MAX),@char VARCHAR(1))
RETURNS VARCHAR(MAX)
BEGIN
RETURN CASE WHEN @String like '%' + @char + '%' THEN LTRIM(RTRIM(Substring(@string,1,CHARINDEX(@char,@string)-1))) ELSE @String END
END

