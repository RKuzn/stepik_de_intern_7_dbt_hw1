{{
    config(
        materialized = 'table',
        schema = 'smartphones'      
    )
}}

select
    processor_brand
from {{ ref('int__smartphones_combination')}}
group by processor_brand
order by count(*) desc
limit 10