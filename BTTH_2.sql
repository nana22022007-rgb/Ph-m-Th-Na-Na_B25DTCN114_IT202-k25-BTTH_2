SELECT * FROM products
WHERE category = 'Drink' AND price BETWEEN 10000 AND 50000 AND stock > 0;

SELECT * FROM customers
WHERE full_name LIKE 'Nguyen%' OR address LIKE '%Ha Noi%';

SELECT o.id AS order_id, o.order_date, o.status, c.full_name FROM orders o
JOIN customers c 
ON o.customer_id = c.id
ORDER BY o.order_date DESC;

SELECT c.full_name, o.order_date, p.product_name, od.quantity, (od.total_price / od.quantity) AS unit_price FROM orders o
JOIN customers c 
ON o.customer_id = c.id
JOIN order_details od 
ON o.id = od.order_id
JOIN products p 
ON od.product_id = p.id
WHERE o.id = 1;

SELECT * FROM customers c
WHERE NOT EXISTS (SELECT 1 FROM orders o WHERE o.customer_id = c.id );