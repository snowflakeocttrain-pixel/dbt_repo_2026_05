{% snapshot orders_snp %}

{{
    config(
      target_database='DBT',
      target_schema='CURATED_DATA',
      unique_key='order_id',
      strategy='timestamp',
      updated_at='updated_at'
    )
}}

select * from DBT.RAW_DATA.ORDERS

{% endsnapshot %}