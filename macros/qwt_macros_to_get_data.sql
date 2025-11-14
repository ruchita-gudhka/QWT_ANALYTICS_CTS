
{# query to get date #}
 
{% macro get_max_ordedate() -%}
 
{% set max_ordedate_query %}
 
select max( orderdate)
from {{ ref('fact_orders') }}
 
 
{% endset %}
 
{% set results = run_query(max_ordedate_query) %}
 
{% if execute %}
{# Return the first column #}
{% set results_list = results.columns[0][0] %}
{% else %}
{% set results_list = '2007-04-01'%}
{% endif %}
 
{{ return(results_list) }}
 
{% endmacro %}
 