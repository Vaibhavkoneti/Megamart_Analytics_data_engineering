WITH dedup_query AS (
SELECT
    *,
    ROW_NUMBER() OVER (PARTITION BY id ORDER BY updatedDate DESC) AS dedupe_key
FROM
    {{source('source', 'items')}}
)

SELECT
    id,name,category,updatedDate
FROM
    dedup_query
WHERE
    dedupe_key = 1