{{
    config(
        materialized="incremental",
        schema="ANALYTICS",
        unique_key="date_id",
        incremental_strategy="merge",
        merge_exclude_columns=["insert_date"],
    )
}}

WITH all_dates AS (
    SELECT date, isholiday
    FROM WALMART_DB.RAW.RAW_WALMART_DEPT_DIM
    WHERE date IS NOT NULL

    UNION

    SELECT date, isholiday
    FROM WALMART_DB.RAW.RAW_WALMART_FACT
    WHERE date IS NOT NULL
)

SELECT
    TO_NUMBER(TO_CHAR(date, 'YYYYMMDD')) AS date_id,
    date                                 AS store_date,
    isholiday                            AS isholiday,
    CURRENT_TIMESTAMP()                  AS insert_date,
    CURRENT_TIMESTAMP()                  AS update_date
FROM all_dates