-- KULTRA MEGASTORE (KMS) SALES & LOGISTICS AUDIT (POSTGRESQL)
-- Dataset: 8,399 retail orders + order_status return records

-- Data Type Cleaning & Return Table Setup
SELECT * FROM kms_final;

CREATE TABLE order_status (
    order_id TEXT,
    status TEXT
);

DELETE FROM order_status WHERE order_id = 'Order ID';

ALTER TABLE order_status
ALTER COLUMN order_id TYPE INT USING NULLIF(order_id, '')::integer;


-- 1. Which product category had the highest sales?
SELECT product_category, ROUND(SUM(sales), 2) AS total_sales
FROM kms_final
GROUP BY product_category
ORDER BY total_sales DESC;
-- Insight: Technology generated the highest total sales at $5.9M, followed by Office Supplies, proving Technology is the main revenue driver.


-- 2. Top 3 and Bottom 3 regions in terms of sales
SELECT region, ROUND(SUM(sales), 2) AS total_sales
FROM kms_final
GROUP BY region
ORDER BY total_sales DESC
LIMIT 3;

SELECT region, ROUND(SUM(sales), 2) AS total_sales
FROM kms_final
GROUP BY region
ORDER BY total_sales ASC
LIMIT 3;
-- Insight: Sales are heavily concentrated in Prairie, West, and Ontario, driven largely by the Corporate segment; bottom regions require targeted marketing and stronger logistics reach.


-- 3. Total sales of appliances in Ontario
SELECT region, ROUND(SUM(sales), 2) AS total_appliance_sales
FROM kms_final
WHERE LOWER(product_sub_category) = 'appliances'
  AND LOWER(region) = 'ontario'
GROUP BY region
ORDER BY total_appliance_sales;
-- Insight: Appliance sales in Ontario totaled $202,346, showing steady demand for home-office equipment.


-- 4. Bottom 10 customers by total sales
SELECT customer_name,
       ROUND(SUM(sales), 2) AS total_sales,
       COUNT(DISTINCT order_id) AS total_orders
FROM kms_final
GROUP BY customer_name
ORDER BY total_sales ASC
LIMIT 10;
-- Insight: Offer bundled product discounts, minimum order thresholds, and ground-shipping incentives to grow order sizes in low-spend accounts.


-- 5. Which shipping method incurred the highest total shipping cost?
SELECT ship_mode, ROUND(SUM(shipping_cost), 2) AS total_shipping_cost
FROM kms_final
GROUP BY ship_mode
ORDER BY total_shipping_cost DESC;
-- Insight: Delivery Truck incurred the highest total shipping cost overall due to heavy freight and bulky furniture shipments.


-- 6. Most valuable customers (Top 5) and their category spend
SELECT customer_name,
       product_category,
       ROUND(SUM(sales), 2) AS category_sales,
       COUNT(order_id) AS total_purchases
FROM kms_final
WHERE customer_name IN (
    SELECT customer_name
    FROM kms_final
    GROUP BY customer_name
    ORDER BY SUM(sales) DESC
    LIMIT 5
)
GROUP BY customer_name, product_category
ORDER BY customer_name, category_sales DESC;
-- Insight: Top accounts led by Deborah Brumfield and Emily Phan spend most of their budget on Technology hardware, with Furniture and Office Supplies trailing.


-- 7. Top Small Business customer by sales
SELECT customer_name, ROUND(SUM(sales), 2) AS total_sales
FROM kms_final
WHERE LOWER(customer_segment) = 'small business'
GROUP BY customer_name
ORDER BY total_sales DESC;
-- Insight: Dennis Kane is the top Small Business customer; retention offers like preferred partner pricing should be prioritized for this account.


-- 8. Top Corporate customer by order volume (2009–2012)
SELECT customer_name, COUNT(DISTINCT order_id) AS total_orders
FROM kms_final
WHERE LOWER(customer_segment) = 'corporate'
  AND TO_DATE(order_date, 'MM/DD/YYYY') BETWEEN '2009-01-01' AND '2012-12-31'
GROUP BY customer_name
ORDER BY total_orders DESC;
-- Insight: Adam Hart placed the highest corporate order volume between 2009 and 2012.


-- 9. Most profitable Consumer customer
SELECT customer_name, ROUND(SUM(profit), 2) AS total_profit
FROM kms_final
WHERE LOWER(customer_segment) = 'consumer'
GROUP BY customer_name
ORDER BY total_profit DESC;
-- Insight: Emily Phan was the most profitable Consumer customer, generating $34,005 in net profit.


-- 10. Returned orders audit across customer segments
SELECT DISTINCT
       k.customer_name,
       k.customer_segment,
       o.order_id,
       o.status
FROM kms_final k
INNER JOIN order_status o ON k.order_id = o.order_id
ORDER BY k.customer_name;
-- Insight: 573 total orders were returned across Corporate, Consumer, and Small Business segments; high B2B returns indicate product defect or transit damage risks requiring a category-level quality audit.


-- 11. Did KMS align shipping methods with order priority?
SELECT order_priority,
       ship_mode,
       COUNT(order_id) AS total_orders,
       ROUND(SUM(shipping_cost), 2) AS total_shipping_cost,
       ROUND(AVG(shipping_cost), 2) AS avg_shipping_cost
FROM kms_final
GROUP BY order_priority, ship_mode
ORDER BY order_priority, total_orders DESC;
-- Insight: No—KMS mismanaged shipping spend. Expensive Express Air was overused on non-critical orders while 228 Critical orders were sent via slow Delivery Truck. Enforcing automated ERP shipping rules would cut freight waste.
