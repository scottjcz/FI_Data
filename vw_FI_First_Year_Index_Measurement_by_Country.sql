CREATE VIEW dbo.vw_FI_First_Year_Index_Measurement_by_Country
AS

with First_Year_of_Index_Measurement_CTE as (
	select
	 ISO_Code
	,Countries
	,[Year]
	,row_number()	over(
							partition by
							 [Countries]
							,ISO_Code

							order by
							[Year]
						) Country_Year_Age_Ranking
	,Economic_Freedom_All_Areas Composite_Index

	from
	SCOTTJCZ.dbo.FI_Index_of_Economic_Freedom

	where
	Economic_Freedom_All_Areas is not null
)


select
 ISO_Code
,Countries
,[Year]
--,Composite_Index

from
First_Year_of_Index_Measurement_CTE

where
Country_Year_Age_Ranking = 1
