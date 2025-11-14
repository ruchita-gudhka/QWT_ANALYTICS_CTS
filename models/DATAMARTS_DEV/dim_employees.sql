{{config(materialized='view' , schema='datamart_dev')}}
 
select
*
from
{{ref('trf_employees')}}