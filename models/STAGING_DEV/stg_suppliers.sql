{{config(materialized = 'table',schema = env_var('DBT_STGSCHEMA_NAME', 'STAGING_DEV'))}}
 
select 
get(xmlget(suppliersinfo, 'SupplierID'),'$') as SupplierID,
get(xmlget(suppliersinfo, 'CompanyName'),'$')::varchar as CompanyName,
get(xmlget(suppliersinfo, 'ContactName'),'$')::varchar as ContactName,
get(xmlget(suppliersinfo, 'Address'),'$')::varchar AS Address,
get(xmlget(suppliersinfo, 'City'),'$')::varchar AS City,
get(xmlget(suppliersinfo, 'PostalCode'),'$')::varchar AS PostalCode,
get(xmlget(suppliersinfo, 'Country'),'$')::varchar AS Country,
get(xmlget(suppliersinfo, 'Phone'),'$')::varchar AS Phone,
get(xmlget(suppliersinfo, 'Fax'),'$')::varchar AS Fax
 
from

{{source('raw_qwt','suppliers')}}