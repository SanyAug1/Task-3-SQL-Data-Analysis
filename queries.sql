SELECT *
FROM customers
LIMIT 10;

SELECT *
FROM customers
WHERE customer_state='SP'
LIMIT 10;

SELECT *
FROM order_payments
ORDER BY payment_value DESC
LIMIT 10;

SELECT
customer_state,
COUNT(*) AS total_customers
FROM customers
GROUP BY customer_state;

SELECT
SUM(payment_value) AS total_revenue
FROM order_payments;

SELECT
AVG(payment_value) AS average_payment
FROM order_payments;

SELECT
o.order_id,
c.customer_city
FROM orders o
INNER JOIN customers c
ON o.customer_id = c.customer_id
LIMIT 10;

SELECT
p.product_id,
oi.order_id
FROM products p
LEFT JOIN order_items oi
ON p.product_id = oi.product_id
LIMIT 10;

SELECT *
FROM customers
WHERE customer_id IN
(
SELECT customer_id
FROM orders
)
LIMIT 10;

CREATE INDEX idx_customer
ON orders(customer_id);