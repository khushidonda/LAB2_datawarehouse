
  create or replace   view assignment3_kh.raw.price_momentum
  
   as (
    SELECT
    symbol,
    date,
    close_price,
    close_price - LAG(close_price, 5) OVER (
        PARTITION BY symbol
        ORDER BY date
    ) AS momentum_5d
FROM assignment3_kh.raw.staging_table
  );

