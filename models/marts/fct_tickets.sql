SELECT
    ticket_id,
    account_id,
    opened_at,
    closed_at,
    priority,
    category,
    ticket_status,

    1 AS ticket_count,

    CASE
        WHEN closed_at IS NOT NULL THEN 1
        ELSE 0
    END AS closed_flag,

    ROUND(
        EXTRACT(EPOCH FROM (closed_at - opened_at))
        / 3600.0,
        2
    ) AS resolution_hours

FROM {{ ref('int_ticket_details') }}