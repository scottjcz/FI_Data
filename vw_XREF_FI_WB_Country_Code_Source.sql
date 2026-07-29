CREATE VIEW dbo.vw_XREF_FI_WB_Country_Code_Source
AS

select distinct
 fi.Countries FI_Country_Name
,wb.Country_Name WB_Country_Name
,fi.ISO_Code FI_Country_Code
,wb.Country_Code WB_Country_Code

from
SCOTTJCZ.dbo.WB_Per_Capita_GDP wb
left outer join SCOTTJCZ.dbo.FI_Index_of_Economic_Freedom fi on wb.Country_Code = fi.ISO_Code

where
fi.Countries is not null
and wb.Country_Name is not null
