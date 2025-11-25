
  create or replace   view assignment3_kh.raw.daily_return
  
   as (
    SELECT
    symbol,
    date,
    close_price,
    ((close_price / LAG(close_price) OVER (
        PARTITION BY symbol ORDER BY date
    )) - 1) * 100 AS daily_return_pct
FROM assignment3_kh.raw.staging_table
  );

