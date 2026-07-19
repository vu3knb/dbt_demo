{{ config(materialized='table') }}

with source_data as (

    select 10 as id , 'Raju' as Emp_Name
    union all
    select 11 as id , 'Somu' as Emp_Name
    union all 
    select 12 as id , 'Bhanu' as Emp_Name
    UNION ALL
    select 13 as id , 'Venu' as Emp_Name

)

select *
from source_data