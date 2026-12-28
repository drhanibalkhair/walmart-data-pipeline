# Walmart Sales Data Pipeline

An end-to-end data engineering pipeline that ingests Walmart sales source tables into AWS S3, loads and models it in Snowflake, then use dbt (SCD Type 1 & Type 2), to create analyzed tables, and visualizes insights in Apache Superset from the analyzed tables.

## Architecture
`Python (boto3)` → `AWS S3` → `Snowpipe (RAW)` → `dbt (ANALYTICS: SCD1 & SCD2)` → `Snowpipe (ANALYTICS)` → `Apache Superset`

## Tech Stack
- **Ingestion:** Python script (`boto3`, `yaml`) to AWS S3, IAM users access key
- **Data Warehouse:** Snowflake (`WALMART_DB`, `RAW` and `ANALYTICS` schemas)
- **Transformation & Modeling:** dbt (SCD Type 1 dimensions, SCD Type 2 fact snapshot)
- **BI & Visualization:** Apache Superset

## Data Modeling (SCD Validation)
- **SCD Type 1 (`WALMART_DATE_DIM`, `WALMART_STORE_DIM`):** Overwrites attribute updates in place and inserts new dates/stores.
- **SCD Type 2 (`WALMART_FACT_TABLE`):** Tracks historical changes using `dbt_valid_from` and `dbt_valid_to`.

## Security Note
Credentials (`aws_credentials.yml`)
