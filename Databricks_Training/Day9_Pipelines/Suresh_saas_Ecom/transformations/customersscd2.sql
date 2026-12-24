-- create and populate the customes silver table
create or replace streaming table saas.suresh_silver.customers_scd2;

create flow customers_flow as auto cdc into 
  saas.suresh_silver.customers_scd2
from stream(customers_pl)
keys
  (customer_id)
apply as delete when
  operation = "DELETE"
sequence by
  sequenceNum
columns * except 
  (operation, sequenceNum, _rescued_data, ingestion_date)
stored as
  scd type 2;

-- creating materialized view in gold schema
create materialized view saas.suresh_gold.customer_active as 
select * from saas.suresh_silver.customers_scd2 where `__END_AT` is null;

-- creating materialized view in gold schema
create materialized view saas.suresh_gold.top_customers as 
select s.customer_id,
  c.customer_name,
  c.customer_email,
  c.customer_city,
  sum(s.total_amount) as total_sales
from saas.suresh_silver.sales_cleaned_pl s
join saas.suresh_gold.customer_active c
  on s.customer_id = c.customer_id
group by all
order by total_sales desc
limit 3;