{{config(materialized = 'table',schema = env_var('DBT_STGSCHEMA_NAME', 'STAGING_DEV'))}}
 
select
 
OrderID ,
LineNo ,
ShipperID ,
CustomerID ,
ProductID ,
EmployeeID ,
to_Date(split_part(ShipmentDate , ' ', 1)) as ShipmentDate,
Status
 
from
 
{{source('raw_qwt', 'shipments')}}