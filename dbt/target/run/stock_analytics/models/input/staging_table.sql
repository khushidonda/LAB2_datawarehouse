
  create or replace   view assignment3_kh.raw.staging_table
  
   as (
    SELECT
    symbol,
    date,
    CAST(open  AS FLOAT) AS open_price,
    CAST(high  AS FLOAT) AS high_price,
    CAST(low   AS FLOAT) AS low_price,
    CAST(close AS FLOAT) AS close_price,
    volume
FROM ASSIGNMENT3_KH.RAW.stock_prices
  );

