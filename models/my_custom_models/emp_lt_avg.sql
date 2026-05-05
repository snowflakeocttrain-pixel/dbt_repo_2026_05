{{config(materilaized='table',alias='employee_lt_avg')}}

select e.* from raw_data.employee e , {{ref("emp_ephemeral")}} eavg
where e.departmentnumber=eavg.departmentnumber and e.salary<eavg.avg_salary