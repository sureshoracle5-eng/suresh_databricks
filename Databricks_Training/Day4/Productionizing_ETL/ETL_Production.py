# Databricks notebook source
# /// script
# [tool.databricks.environment]
# environment_version = "6"
# ///
# DBTITLE 1,run
# MAGIC %run "/Workspace/Users/sureshoracle5@gmail.com/suresh_databricks/Databricks_Training/Day4/Productionizing_ETL/includes"

# COMMAND ----------

# DBTITLE 1,parameters
dbutils.widgets.text("catalog","dev")
dbutils.widgets.text("schema","default")
dbutils.widgets.text("table","table_name")
catalog=dbutils.widgets.get("catalog")
schema=dbutils.widgets.get("schema")
table=dbutils.widgets.get("table")

# COMMAND ----------

# DBTITLE 1,ETL in Sinle Cell
# Extracting Data From File
df=spark.read.csv(f"{input_path}{table}.csv", header=True, inferSchema=True)

# Tranforming Data
df_new=add_ingestion_col(df)

# Loading / Writing Data to table
df_new.write.mode("overwrite").saveAsTable(f"{catalog}.{schema}.{table}")

# COMMAND ----------

# DBTITLE 1,Products table data
# MAGIC %sql
# MAGIC select * from saas.suresh.products
