create view vw_WB_Missing_Years_by_Country_Since_Country_Inception
as

with All_Countries_All_Years_CTE as (
	select
	 Country_Name
	,[Year]

	from
	SCOTTJCZ.dbo.vw_WB_Years_of_Publication
	cross join SCOTTJCZ.dbo.vw_WB_All_Countries
)


, Published_Countries_Published_Years_CTE as (
	select distinct
	 Country_Name
	,[Year]

	from
	SCOTTJCZ.dbo.WB_Per_Capita_GDP

	where
	Per_Capita_GDP is not null
)


select
 [all].Country_Name
,[all].[Year]

from
All_Countries_All_Years_CTE [all]
left outer join Published_Countries_Published_Years_CTE pub on [all].Country_Name = pub.Country_Name
	and [all].[Year] = pub.[Year]

where
pub.Country_Name is null
or pub.[Year] is null