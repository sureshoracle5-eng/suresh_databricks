-- Sales Silver
create streaming table saas.suresh_silver.sales_cleaned_pl
(constraint valid_order_id expect (order_id is not null and lower(trim(order_id)) not in ('', 'null', 'n/a', 'none')) on violation drop row)
as select distinct * from stream saas.suresh_bronze.sales_pl; 

-- create and populate the product silver table
create or replace streaming table suresh_silver.products_cleand_pl;

CREATE FLOW product_flow AS AUTO CDC INTO
  suresh_silver.products_cleand_pl
FROM STREAM (products_pl)
KEYS
  (product_id)
APPLY AS DELETE WHEN
  operation = "DELETE"
SEQUENCE BY seqNum
COLUMNS * EXCEPT 
  (operation, seqNum, _rescued_data, ingestion_date)
STORED AS 
  SCD TYPE 1;