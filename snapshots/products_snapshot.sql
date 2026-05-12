{% snapshot products_snp %}

{{
    config(
      target_database='DBT',
      target_schema='CURATED_DATA',
      unique_key='PRODUCT_id',
      strategy='check',
      check_cols=['PRODUCT_NAME','UNIT_PRICE'],
      hard_deletes=invalidate
    )
}}

select * from DBT.RAW_DATA.PRODUCTS

{% endsnapshot %}