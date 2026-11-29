SELECT
    account_id,
    company_name,
    industry,
    region,
    signup_date

FROM {{ ref('stg_accounts') }}