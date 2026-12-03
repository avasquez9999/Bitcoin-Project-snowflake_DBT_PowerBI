{{ config(materialized='table') }}

SELECT
    output_address,
    SUM(output_value) AS total_btc_received,
    COUNT(DISTINCT hash_key) AS tx_count,
    SUM(output_value_usd) AS total_historical_usd

FROM {{ ref('stg_hist_price_data') }}

WHERE output_value > 10

GROUP BY output_address

ORDER BY total_historical_usd DESC NULLS LAST