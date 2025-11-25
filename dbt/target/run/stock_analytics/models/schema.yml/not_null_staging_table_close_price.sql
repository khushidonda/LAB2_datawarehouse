select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
    



select close_price
from assignment3_kh.raw.staging_table
where close_price is null



      
    ) dbt_internal_test