create view dbo.vw_FI_Years_of_Publication
as

select distinct
[Year]

from
SCOTTJCZ.dbo.FI_Index_of_Economic_Freedom
