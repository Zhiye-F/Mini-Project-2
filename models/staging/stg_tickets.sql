SELECT
    CAST(ticket_id AS INTEGER) AS ticket_id,
    CAST(account_id AS INTEGER) AS account_id,
    CAST(NULLIF(TRIM(opened_at::text), '') AS TIMESTAMP) AS opened_at,
    CAST(NULLIF(TRIM(closed_at::text), '') AS TIMESTAMP) AS closed_at,
    LOWER(TRIM(priority)) AS priority,
    TRIM(category) AS category,
    LOWER(TRIM(status)) AS ticket_status,
    CAST(NULLIF(TRIM(updated_at::text), '') AS TIMESTAMP) AS updated_at

FROM {{ source('raw', 'tickets') }}
