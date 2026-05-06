from pyspark.sql.functions import col, to_date
from pyspark.context import SparkContext
from awsglue.context import GlueContext
from awsglue.job import Job

# Create Spark and Glue contexts
sc = SparkContext()
glueContext = GlueContext(sc)
spark = glueContext.spark_session
job = Job(glueContext)

# Read CSV data from S3
df = spark.read.option("header", "true").csv(
    "s3://apple-sales-data-pipeline-aiswarya/raw/"
)

# Remove rows where sale_id is null
df = df.filter(col("sale_id").isNotNull())

# Remove duplicate rows
df = df.dropDuplicates()

# Convert sale_date column to proper date format
df = df.withColumn(
    "sale_date",
    to_date(col("sale_date"), "yyyy-MM-dd")
)

# Write processed data as parquet
df.write.mode("overwrite") \
    .partitionBy("year", "month") \
    .parquet(
    	"s3://apple-sales-data-pipeline-aiswarya/processed/"
    )

# Commit job
job.commit()