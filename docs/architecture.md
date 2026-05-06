# Apple Sales Data Pipeline Architecture

## Technologies
- AWS S3
- AWS Glue
- PySpark
- Snowflake

## Pipeline Flow
Raw CSV → S3 → Glue ETL → Parquet → Snowflake → Analytics

## Optimizations
- Partitioned parquet
- Distributed ETL
- Secure IAM integration