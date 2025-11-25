select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select sma_3d
from assignment3_kh.raw.moving_averages
where sma_3d is null



      
    ) dbt_internal_test