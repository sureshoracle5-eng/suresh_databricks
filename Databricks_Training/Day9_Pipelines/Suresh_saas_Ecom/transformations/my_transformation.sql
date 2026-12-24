-- Pipeline (Streaming Table, Materialized View, View)
-- ingesting sales table
create streaming table sales_pl as
select *, current_date() as ingestion_date  
from stream read_files("/Volumes/saas/suresh/raw_data/pipeline_data_files_new/sales",
format => 'csv');

-- ingesting products table
create streaming table products_pl as
select *, current_date() as ingestion_date 
from stream read_files("/Volumes/saas/suresh/raw_data/pipeline_data_files_new/products",
format => 'csv');

-- ingesting customers table
create streaming table customers_pl as
select *, current_date() as ingestion_date
from stream read_files("/Volumes/saas/suresh/raw_data/pipeline_data_files_new/customers",
format => 'csv');