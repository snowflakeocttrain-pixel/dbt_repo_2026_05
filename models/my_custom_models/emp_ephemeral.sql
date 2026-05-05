
{{config(materialized='ephemeral')}}

select departmentnumber,avg(salary) as avg_salary from raw_data.employee
group by 1