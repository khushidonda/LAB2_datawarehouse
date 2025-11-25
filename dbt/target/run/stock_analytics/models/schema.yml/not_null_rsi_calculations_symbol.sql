select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select symbol
from assignment3_kh.raw.rsi_calculations
where symbol is null



      
    ) dbt_internal_test