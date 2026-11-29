SELECT
    -- Select and transform the user columns here

FROM {{ source('raw', 'users') }}