-- =========================================================
-- PURPOSE: Create secure S3 integration and external stage
-- =========================================================

CREATE OR REPLACE STORAGE INTEGRATION s3_int
TYPE = EXTERNAL_STAGE
STORAGE_PROVIDER = S3
ENABLED = TRUE
STORAGE_AWS_ROLE_ARN = '<AWS_ROLE_ARN>'
STORAGE_ALLOWED_LOCATIONS = (
    's3://<BUCKET_NAME>/processed/'
);

CREATE OR REPLACE FILE FORMAT parquet_format
TYPE = PARQUET;

CREATE OR REPLACE STAGE apple_sales_stage
URL='s3://<BUCKET_NAME>/processed/'
STORAGE_INTEGRATION = s3_int
FILE_FORMAT = parquet_format;

LIST @apple_sales_stage;