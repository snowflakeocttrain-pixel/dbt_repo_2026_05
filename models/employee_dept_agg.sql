{{config(materialized='table',alias='emp_all_agg',
  pre_hook="{{remove_dups_ts('employee_uniq','employee','empid','NA')}}")}}

select departmentnumber,sum(salary) as sum_sal,avg(salary) as avg_sal,min(salary) as min_sal,max(salary) as max_sal
from curated_data.employee_uniq
group by 1