SELECT
    CAST(subscription_id AS INTEGER) AS subscription_id,
    CAST(account_id AS INTEGER) AS account_id,
    TRIM(plan) AS plan,
    CAST(seats AS INTEGER) AS seats,
    CAST(mrr AS NUMERIC(12, 2)) AS mrr,
    LOWER(TRIM(status)) AS subscription_status,
    CAST(started_at AS DATE) AS started_at,
    CAST(updated_at AS TIMESTAMP) AS updated_at

FROM {{ source('raw', 'subscriptions') }}
