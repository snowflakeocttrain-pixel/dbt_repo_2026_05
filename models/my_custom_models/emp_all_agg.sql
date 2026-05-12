
{{config (materialized='table',alias='emp_agg_tbl',pre_hook="{{remove_dups_ts('EMPLOYEE_U','EMPLOYEE','EMPID','NA')}}")}}

select departmentnumber,sum(salary) as tot_sal,avg(salary) as avg_sal,min(salary) as min_sal,max(salary) as max_sal
from curated_data.EMPLOYEE_U
group by 1