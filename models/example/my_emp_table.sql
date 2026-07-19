{{ config(
    materialized='table',
    cluster_by=['department']
) }}

select
    cast(null as integer) as employee_id,
    cast(null as varchar) as first_name,
    cast(null as varchar) as last_name,
    cast(null as varchar) as department,
    cast(null as date)    as hire_date,
    cast(null as boolean) as is_active
where 1=1