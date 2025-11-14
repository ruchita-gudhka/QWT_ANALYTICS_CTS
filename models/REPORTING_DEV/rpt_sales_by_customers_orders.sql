{{ config(materialized = 'view', schema = 'reporting_dev')}}
 
SELECT
     dc.companyname,
    dc.contactname,
    dc.city,
    dc.country,
    dc.divisionname,
    count(distinct fo.orderid) as totalorders,
    sum(fo.quantity) as totalquantity,
    sum(fo.linesalesamount) as totalsales,
    avg(fo.margin) as totalmargin,
FROM
 {{ref('dim_customers')}} as dc
inner JOIN 
{{ref('fct_orders')}} fo ON fo.customerid = dc.customerid
where dc.divisionname='{{var('v_division','Europe')}}'
GROUP BY dc.companyname,dc.contactname,dc.city,dc.country,dc.divisionname

 