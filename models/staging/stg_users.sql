SELECT
    CAST(user_id AS INTEGER) AS user_id,
    CAST(account_id AS INTEGER) AS account_id,
    LOWER(TRIM(email)) AS email,
    LOWER(TRIM(role)) AS role,
    CAST(created_at AS DATE) AS created_date,
    CAST(NULLIF(TRIM(last_login::text), '') AS DATE) AS last_login,
    CAST(updated_at AS TIMESTAMP) AS updated_at

FROM {{ source('raw', 'users') }}