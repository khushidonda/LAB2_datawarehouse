SELECT
    symbol,
    date,
    close_price,
    close_price - LAG(close_price, 5) OVER (
        PARTITION BY symbol
        ORDER BY date
    ) AS momentum_5d
FROM {{ ref('staging_table') }}
