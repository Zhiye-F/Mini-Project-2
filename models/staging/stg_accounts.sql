SELECT
    CAST(account_id AS INTEGER) AS account_id,
    TRIM(company_name) AS company_name,
    COALESCE(NULLIF(TRIM(industry), ''), 'Unknown') AS industry,
    TRIM(region) AS region,
    CAST(signup_date AS DATE) AS signup_date,
    CAST(updated_at AS TIMESTAMP) AS updated_at

FROM {{ source('raw', 'accounts') }}
