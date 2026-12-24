CREATE MATERIALIZED VIEW suresh_gold.top_product_by_active_customer AS
SELECT
    c.customer_id,
    c.customer_name,
    p.product_id,
    p.product_name,
    p.product_category,
    SUM(s.total_amount) AS total_sales,
    COUNT(DISTINCT s.order_id) AS order_count
FROM suresh_gold.customer_active c
JOIN suresh_silver.sales_cleaned_pl s
    ON c.customer_id = s.customer_id
JOIN suresh_silver.products_cleand_pl p
    ON s.product_id = p.product_id
GROUP BY ALL
ORDER BY total_sales DESC
LIMIT 10;