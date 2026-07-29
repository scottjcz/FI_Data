create view vw_FI_Missing_Years_by_Country_Since_Country_Inception
as

with All_Countries_All_Years_CTE as (
	select
	 Countries
	,[Year]

	from
	SCOTTJCZ.dbo.vw_FI_Years_of_Publication
	cross join SCOTTJCZ.dbo.vw_FI_All_Countries
)


, Published_Countries_Published_Years_CTE as (
	select distinct
	 Countries
	,[Year]

	from
	SCOTTJCZ.dbo.FI_Index_of_Economic_Freedom

	where
	ECONOMIC_FREEDOM_ALL_AREAS is not null
)


select
 [all].Countries
,[all].[Year]

from
All_Countries_All_Years_CTE [all]
left outer join Published_Countries_Published_Years_CTE pub on [all].Countries = pub.Countries
	and [all].[Year] = pub.[Year]

where
pub.Countries is null
or pub.[Year] is null
