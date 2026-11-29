SELECT
    t.ticket_id,
    t.account_id,
    a.company_name,
    a.industry,
    a.region,
    t.opened_at,
    t.closed_at,
    t.priority,
    t.category,
    t.ticket_status

FROM {{ ref('stg_tickets') }} AS t

LEFT JOIN {{ ref('stg_accounts') }} AS a
    ON t.account_id = a.account_id