
  create or replace   view assignment3_kh.raw.moving_averages
  
   as (
    SELECT
    date,
    symbol,
    close_price,
    AVG(close_price) OVER (
        PARTITION BY symbol
        ORDER BY date
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS sma_3d
from assignment3_kh.raw.staging_table
  );

