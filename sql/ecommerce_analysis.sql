
-- MODEL: star schema
DROP VIEW IF EXISTS v_sales;
DROP TABLE IF EXISTS fact_orders;
DROP TABLE IF EXISTS dim_product;
DROP TABLE IF EXISTS dim_customer;

CREATE TABLE dim_product (product_name TEXT PRIMARY KEY, category TEXT NOT NULL);
INSERT INTO dim_product SELECT DISTINCT product_name, category FROM stg_orders;

CREATE TABLE dim_customer (customer_id TEXT PRIMARY KEY);
INSERT INTO dim_customer SELECT DISTINCT customer_id FROM stg_orders;

-- region and city stay on the order, because a customer can order to different places
CREATE TABLE fact_orders (
    order_id TEXT PRIMARY KEY,
    customer_id TEXT REFERENCES dim_customer,
    product_name TEXT REFERENCES dim_product,
    order_date TEXT, region TEXT, city TEXT, payment_method TEXT, status TEXT,
    quantity INTEGER, unit_price REAL, order_value REAL, refund_id TEXT, refund_date TEXT
);
INSERT INTO fact_orders
SELECT order_id, customer_id, product_name, order_date, region, city, payment_method, status,
       quantity, unit_price, order_value, refund_id, refund_date
FROM stg_orders;

CREATE VIEW v_sales AS
SELECT f.*, p.category FROM fact_orders f JOIN dim_product p USING (product_name);


--  Product revenue ranking within category

WITH r AS (
    SELECT category, product_name, ROUND(SUM(order_value)) AS revenue
    FROM v_sales WHERE status = 'Completed' GROUP BY category, product_name
)
SELECT *, RANK() OVER (PARTITION BY category ORDER BY revenue DESC) AS rank_in_category
FROM r ORDER BY category, rank_in_category;

-- Monthly revenue, change and running total

WITH m AS (
    SELECT substr(order_date, 1, 7) AS month, SUM(order_value) AS revenue
    FROM v_sales WHERE status = 'Completed' AND order_date IS NOT NULL GROUP BY 1
)
SELECT month, ROUND(revenue) AS revenue,
       ROUND(100.0 * (revenue / LAG(revenue) OVER (ORDER BY month) - 1), 1) AS change_pct,
       ROUND(SUM(revenue) OVER (ORDER BY month)) AS running_total
FROM m ORDER BY month;

-- Regional performance and share

SELECT region, COUNT(*) AS orders, ROUND(SUM(order_value)) AS revenue,
       ROUND(100.0 * SUM(order_value) / SUM(SUM(order_value)) OVER (), 1) AS share_pct
FROM v_sales WHERE status = 'Completed' GROUP BY region ORDER BY revenue;

-- Top customers by lifetime value
SELECT customer_id, COUNT(*) AS orders, ROUND(SUM(order_value)) AS lifetime_value,
       DENSE_RANK() OVER (ORDER BY SUM(order_value) DESC) AS value_rank
FROM v_sales WHERE status = 'Completed' GROUP BY customer_id ORDER BY value_rank LIMIT 10;

-- Repeat-purchase rate

WITH c AS (SELECT customer_id, COUNT(*) AS n FROM v_sales WHERE status = 'Completed' GROUP BY customer_id)
SELECT COUNT(*) AS buyers, ROUND(100.0 * AVG(n > 1), 1) AS repeat_rate_pct FROM c;

-- Customer value quartiles
WITH c AS (
    SELECT customer_id, SUM(order_value) AS value FROM v_sales
    WHERE status = 'Completed' GROUP BY customer_id
), q AS (SELECT *, NTILE(4) OVER (ORDER BY value DESC) AS quartile FROM c)
SELECT quartile, COUNT(*) AS customers, ROUND(SUM(value)) AS revenue,
       ROUND(100.0 * SUM(value) / SUM(SUM(value)) OVER (), 1) AS share_pct
FROM q GROUP BY quartile ORDER BY quartile;

-- Return rate by product
SELECT product_name, COUNT(*) AS shipped,
       ROUND(100.0 * AVG(status = 'Returned'), 1) AS return_pct
FROM v_sales WHERE status <> 'Cancelled' GROUP BY product_name ORDER BY return_pct DESC;

-- Cancellations by payment method
SELECT payment_method, COUNT(*) AS orders, SUM(status = 'Cancelled') AS cancelled,
       ROUND(100.0 * AVG(status = 'Cancelled'), 1) AS cancel_pct
FROM v_sales GROUP BY payment_method ORDER BY cancel_pct DESC;

-- Revenue lost to returns by order month
SELECT substr(order_date, 1, 7) AS month, COUNT(*) AS returns, ROUND(SUM(order_value)) AS lost_value
FROM v_sales WHERE status = 'Returned' AND order_date IS NOT NULL GROUP BY 1 ORDER BY 1;

-- Payment method 
SELECT payment_method, COUNT(*) AS orders,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS share_pct
FROM v_sales GROUP BY payment_method ORDER BY orders DESC;

--  Order size and returns
SELECT quantity, COUNT(*) AS shipped, ROUND(100.0 * AVG(status = 'Returned'), 1) AS return_pct
FROM v_sales WHERE status <> 'Cancelled' GROUP BY quantity ORDER BY quantity;
