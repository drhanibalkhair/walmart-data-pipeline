{{
    config(
        materialized="incremental",
        schema="ANALYTICS",
        unique_key=["store_id", "dept_id"],
        incremental_strategy="merge",
        merge_exclude_columns=["insert_date"],
    )
}}

WITH store_depts AS (
    SELECT DISTINCT
        store AS store_id,
        dept  AS dept_id
    FROM WALMART_DB.RAW.RAW_WALMART_DEPT_DIM
    WHERE store IS NOT NULL
      AND dept IS NOT NULL
)

SELECT
    d.store_id          AS store_id,
    d.dept_id           AS dept_id,
    s.type              AS store_type,
    s.size              AS store_size,
    CURRENT_TIMESTAMP() AS insert_date,
    CURRENT_TIMESTAMP() AS update_date
FROM store_depts AS d
LEFT JOIN WALMART_DB.RAW.RAW_WALMART_STORE_DIM AS s
    ON d.store_id = s.store