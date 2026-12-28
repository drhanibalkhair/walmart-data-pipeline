{% snapshot walmart_fact_table %}

{{
    config(
        target_schema="ANALYTICS",
        unique_key="store_id || '-' || dept_id || '-' || date_id",
        strategy="check",
        check_cols=[
            "store_size",
            "store_weekly_sales",
            "fuel_price",
            "store_temperature",
            "unemployment",
            "cpi",
            "markdown1",
            "markdown2",
            "markdown3",
            "markdown4",
            "markdown5",
        ],
    )
}}

SELECT
    d.store                                AS store_id,
    d.dept                                 AS dept_id,
    TO_NUMBER(TO_CHAR(d.date, 'YYYYMMDD')) AS date_id,
    s.size                                 AS store_size,
    d.weekly_sales                         AS store_weekly_sales,
    f.fuel_price                           AS fuel_price,
    f.temperature                          AS store_temperature,
    f.unemployment                         AS unemployment,
    f.cpi                                  AS cpi,
    f.markdown1                            AS markdown1,
    f.markdown2                            AS markdown2,
    f.markdown3                            AS markdown3,
    f.markdown4                            AS markdown4,
    f.markdown5                            AS markdown5,
    CURRENT_TIMESTAMP()                    AS insert_date,
    CURRENT_TIMESTAMP()                    AS update_date
FROM WALMART_DB.RAW.RAW_WALMART_DEPT_DIM AS d
LEFT JOIN WALMART_DB.RAW.RAW_WALMART_FACT AS f
    ON d.store = f.store
   AND d.date  = f.date
LEFT JOIN WALMART_DB.RAW.RAW_WALMART_STORE_DIM AS s
    ON d.store = s.store
WHERE d.store IS NOT NULL
  AND d.dept  IS NOT NULL
  AND d.date  IS NOT NULL

{% endsnapshot %}
