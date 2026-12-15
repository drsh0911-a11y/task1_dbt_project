# dbt + Snowflake: E-Commerce Models

A dbt project that models raw e-commerce data from Snowflake (`RAW_ECOMMERCE` source).

## Models
| Layer | Model | Materialization |
|---|---|---|
| staging | `stg_customers`, `stg_orders`, `stg_products` | view |
| marts | `fct_customer_orders` | **incremental** (`unique_key = order_id`, only new `order_date`s on later runs) |

## Also included
- `sources.yml` and `schema.yml` with column tests
- Custom singular test `tests/assert_fct_customer_orders_positive.sql`
- Macro `cents_to_dollars`

## Run
```bash
dbt deps && dbt run && dbt test
```
Requires a `profiles.yml` with a Snowflake connection (not committed).
