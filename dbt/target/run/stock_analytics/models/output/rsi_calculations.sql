
  create or replace   view assignment3_kh.raw.rsi_calculations
  
   as (
    WITH diffs AS (
    SELECT
        symbol,
        date,
        close_price,
        close_price
            - LAG(close_price) OVER (
                PARTITION BY symbol ORDER BY date
            ) AS diff
    FROM assignment3_kh.raw.staging_table
),

gains_losses AS (
    SELECT
        symbol,
        date,
        close_price,
        CASE WHEN diff > 0 THEN diff ELSE 0 END AS gain,
        CASE WHEN diff < 0 THEN ABS(diff) ELSE 0 END AS loss
    FROM diffs
),

averages AS (
    SELECT
        symbol,
        date,
        close_price,
        AVG(gain) OVER (
            PARTITION BY symbol ORDER BY date
            ROWS BETWEEN 13 PRECEDING AND CURRENT ROW
        ) AS avg_gain,
        AVG(loss) OVER (
            PARTITION BY symbol ORDER BY date
            ROWS BETWEEN 13 PRECEDING AND CURRENT ROW
        ) AS avg_loss
    FROM gains_losses
)

SELECT
    symbol,
    date,
    close_price,
    100 - (
        100 / (1 + (avg_gain / NULLIF(avg_loss, 0)))
    ) AS rsi
FROM averages
  );

