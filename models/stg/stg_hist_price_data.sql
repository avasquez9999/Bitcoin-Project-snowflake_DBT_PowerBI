{{ config(materialized='view') }}

SELECT
    t.hash_key,
    t.block_number,
    t.block_timestamp,
    t.output_address,
    t.output_value,

    p.close_price_usd AS btc_price_usd,

    t.output_value * p.close_price_usd AS output_value_usd

FROM {{ ref('stg_btc_transactions') }} t

LEFT JOIN {{ ref('btc_usd_max') }} p

    ON TO_DATE(t.block_timestamp)
    = TO_DATE(REPLACE(p.event_date, ' UTC', ''))