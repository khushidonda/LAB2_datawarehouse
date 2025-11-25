select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select rsi
from assignment3_kh.raw.rsi_calculations
where rsi is null



      
    ) dbt_internal_test