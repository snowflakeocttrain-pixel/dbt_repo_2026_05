
{{ config (materilaized='table',alias='revenue_tbl')}}

SELECT
    p.PRODUCT_NAME,  
    -1*SUM(p.UNIT_PRICE * s.UNITS_SOLD) AS REVENUE
FROM {{source('RAW_DATA','PRODUCTS')}} p
JOIN {{source('RAW_DATA','SALES')}} s ON p.PRODUCT_ID = s.PRODUCT_ID
GROUP BY 1