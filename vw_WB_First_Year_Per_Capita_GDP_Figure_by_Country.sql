CREATE VIEW dbo.vw_WB_First_Year_Per_Capita_GDP_Figure_by_Country
AS

with First_Year_of_Per_Capita_GDP_Figure_CTE as (
	select
	 Country_Code
	,Country_Name
	,[Year]
	,row_number()	over(
							partition by
							 Country_Name
							,Country_Code

							order by
							[Year]
						) Country_Year_Age_Ranking
	,Per_Capita_GDP

	from
	SCOTTJCZ.dbo.WB_Per_Capita_GDP

	where
	Per_Capita_GDP is not null
)


select
 Country_Code
,Country_Name
,[Year]

from
First_Year_of_Per_Capita_GDP_Figure_CTE

where
Country_Year_Age_Ranking = 1