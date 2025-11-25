{% snapshot stock_prices_snapshot %}

{{ 
    config(
        target_schema='SNAPSHOTS',
        unique_key='symbol || \'-\' || date',
        strategy='timestamp',
        updated_at='date'
    ) 
}}

SELECT
    symbol,
    date,
    open,
    high,
    low,
    close,
    volume
FROM {{ source('raw', 'stock_prices') }}

{% endsnapshot %}
