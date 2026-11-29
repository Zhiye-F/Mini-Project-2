-- Test 9: A ticket must not have a negative resolution time.
-- Negative durations would distort average resolution time
-- and produce misleading customer support performance metrics.

SELECT
    ticket_id,
    opened_at,
    closed_at,
    resolution_hours

FROM {{ ref('fct_tickets') }}

WHERE closed_at < opened_at