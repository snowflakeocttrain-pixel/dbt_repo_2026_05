{{config(materialized='table',alias='employee_gt_avg',
pre_hook="{{audit_macro('emp_gt_avg','started')}}",
post_hook="{{audit_macro('emp_gt_avg','completed')}}"
)
}}

select e.*,{{audit_columns()}} from raw_data.employee e , {{ref("emp_ephemeral")}} eavg
where e.departmentnumber=eavg.departmentnumber and e.salary>eavg.avg_salary