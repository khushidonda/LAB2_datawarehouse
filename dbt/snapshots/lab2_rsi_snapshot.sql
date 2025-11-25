{% snapshot rsi_snapshot %}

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
    close_price,
    rsi
FROM {{ ref('rsi_calculations') }}

{% endsnapshot %}
