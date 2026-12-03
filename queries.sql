-- ============================================================
-- SQL Basics Practice Project — Kenya Online Store (PostgreSQL)
-- Schema: kenya_online_stores
-- ============================================================

SET search_path TO kenya_online_stores;


-- Q1: Select the full_name and county of all customers.
SELECT
    full_name,
    county
FROM kenya_online_stores.customers;


-- Q2: List all customers from Nairobi.
SELECT *
FROM kenya_online_stores.customers
WHERE county = 'Nairobi';


-- Q3: Show all orders with an amount greater than 5000, highest first.
SELECT *
FROM kenya_online_stores.orders
WHERE amount > 5000
ORDER BY amount DESC;


-- Q4: Show the 5 largest orders (order_id, product, amount).
SELECT
    order_id,
    product,
    amount
FROM kenya_online_stores.orders
ORDER BY amount DESC
LIMIT 5;


-- Q5: List all orders with status 'Completed' paid by 'M-Pesa'.
SELECT *
FROM kenya_online_stores.orders
WHERE status = 'Completed'
  AND payment_method = 'M-Pesa';


-- Q6: How many DISTINCT counties do the customers come from?
SELECT COUNT(DISTINCT county) AS distinct_counties
FROM kenya_online_stores.customers;


-- Q7: How many orders are in the orders table in total?
SELECT COUNT(*) AS total_orders
FROM kenya_online_stores.orders;


-- Q8: What is the TOTAL revenue (sum of amount) across all orders?
SELECT SUM(amount) AS total_revenue
FROM kenya_online_stores.orders;


-- Q9: What is the AVERAGE order amount? Round it to 2 decimal places.
SELECT ROUND(AVG(amount), 2) AS avg_order_amount
FROM kenya_online_stores.orders;


-- Q10: Count the number of orders for EACH payment method.
SELECT
    payment_method,
    COUNT(*) AS order_count
FROM kenya_online_stores.orders
GROUP BY payment_method
ORDER BY order_count DESC;


-- Q11: Count the number of customers in EACH county, most first.
SELECT
    county,
    COUNT(*) AS customer_count
FROM kenya_online_stores.customers
GROUP BY county
ORDER BY customer_count DESC;


-- Q12: What is the TOTAL amount of orders for EACH status?
SELECT
    status,
    SUM(amount) AS total_amount
FROM kenya_online_stores.orders
GROUP BY status
ORDER BY total_amount DESC;


-- Q13: Which counties have MORE THAN 10 customers? (use HAVING)
SELECT
    county,
    COUNT(*) AS customer_count
FROM kenya_online_stores.customers
GROUP BY county
HAVING COUNT(*) > 10
ORDER BY customer_count DESC;


-- Q14: Show each order's order_id, product, amount, and the customer's
--      full_name and county. (JOIN orders to customers)
SELECT
    o.order_id,
    o.product,
    o.amount,
    c.full_name,
    c.county
FROM kenya_online_stores.orders o
INNER JOIN kenya_online_stores.customers c
    ON o.customer_id = c.customer_id
ORDER BY o.order_id;


-- Q15: What is the TOTAL amount spent by each customer? Show the
--      customer's name and their total, highest spender first.
SELECT
    c.customer_id,
    c.full_name,
    COALESCE(SUM(o.amount), 0) AS total_spent
FROM kenya_online_stores.customers c
LEFT JOIN kenya_online_stores.orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY total_spent DESC;
