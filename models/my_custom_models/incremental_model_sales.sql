{{ config (materialized='incremental',alias='fact_sales', unique_key='TXN_ID')}}

select * from raw_data.sales
{% if is_incremental() %}
where order_date>(select max(order_date) from {{this}} )
{% endif %}