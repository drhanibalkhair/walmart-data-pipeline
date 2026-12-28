SELECT
    -- Fact Table Keys & Attributes
    f.store_id,
    f.dept_id,
    f.date_id,
    f.store_size          AS fact_store_size,
    f.store_weekly_sales,
    f.fuel_price,
    f.store_temperature,
    f.unemployment,
    f.cpi,
    f.markdown1,
    f.markdown2,
    f.markdown3,
    f.markdown4,
    f.markdown5,
    f.insert_date         AS fact_insert_date,
    f.update_date         AS fact_update_date,
    f.dbt_scd_id,
    f.dbt_updated_at,
    f.dbt_valid_from,
    f.dbt_valid_to,

    -- Store Dimension Attributes
    s.store_type,
    s.store_size          AS dim_store_size,
    s.insert_date         AS store_insert_date,
    s.update_date         AS store_update_date,

    -- Date Dimension Attributes & Derived Time Columns
    d.store_date,
    d.isholiday,
    YEAR(d.store_date)      AS sales_year,
    MONTH(d.store_date)     AS sales_month,
    MONTHNAME(d.store_date) AS sales_month_name,
    DAY(d.store_date)       AS sales_day,
    d.insert_date         AS date_insert_date,
    d.update_date         AS date_update_date
FROM WALMART_DB.ANALYTICS.WALMART_FACT_TABLE f
LEFT JOIN WALMART_DB.ANALYTICS.WALMART_STORE_DIM s
    ON f.store_id = s.store_id
   AND f.dept_id  = s.dept_id
LEFT JOIN WALMART_DB.ANALYTICS.WALMART_DATE_DIM d
    ON f.date_id  = d.date_id
WHERE f.dbt_valid_to IS NULL;
