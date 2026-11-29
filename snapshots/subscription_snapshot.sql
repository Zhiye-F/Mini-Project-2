{% snapshot subscription_snapshot %}

{{
    config(
        target_schema='analytics',
        unique_key='subscription_id',
        strategy='timestamp',
        updated_at='updated_at'
    )
}}

SELECT *
FROM {{ ref('stg_subscriptions') }}

{% endsnapshot %}
