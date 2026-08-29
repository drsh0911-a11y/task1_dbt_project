{{ config(materialized='view') }}

select * 
from {{ source('RAW_ECOMMERCE', 'customers') }}