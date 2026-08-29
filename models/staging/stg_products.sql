{{ config(materialized='view') }}

select
    product_id,  -- or whatever the actual ID column name is
    product_name,
    category,
    price
from {{ source('RAW_ECOMMERCE', 'products') }}