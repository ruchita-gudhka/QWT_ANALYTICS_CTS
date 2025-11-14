{{ config(
    materialized="incremental", 
    meta={'uniqkey': ['OrderID', 'Lineno']},schema = env_var('DBT_STGSCHEMA_NAME', 'STAGING_DEV')
) }}
select
OD.OrderId,
OD.LineNo,
OD.ProductId,
OD.Quantity,
OD.Unitprice,
OD.Discount,
O.OrderDate from {{source ("raw_qwt","orderdetails")}}
as OD
inner join
{{source ("raw_qwt","orders")}} as O
on OD.orderid = O.OrderID
 
{% if is_incremental() %}
 
where O.OrderDate > (select max(OrderDate) from {{this}} )
 
{% endif %}