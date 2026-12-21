-- Query 1: Show all customers from Abidjan
SELECT * FROM customers
WHERE city = 'Abidjan';

-- Query 2: The 5 most expensive products
SELECT name, category, price FROM products
ORDER BY price DESC
LIMIT 5;

-- Query 3: Count products by category
SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category;

-- Query 4: All orders with customer name and product name
SELECT orders.id, customers.name AS customer, products.name AS product, orders.quantity, orders.order_date
FROM orders
JOIN customers ON orders.customer_id = customers.id
JOIN products ON orders.product_id = products.id;

-- Query 5: Calculated column - total price per order line
SELECT orders.id, products.name, products.price, orders.quantity,
       products.price * orders.quantity AS line_total
FROM orders
JOIN products ON orders.product_id = products.id;

-- Query 6: Total spent by each customer
SELECT customers.name, SUM(products.price * orders.quantity) AS total_spent
FROM orders
JOIN customers ON orders.customer_id = customers.id
JOIN products ON orders.product_id = products.id
GROUP BY customers.name
ORDER BY total_spent DESC;

-- Query 7: Orders placed after 2025-09-01
SELECT * FROM orders
WHERE order_date > '2025-09-01'
ORDER BY order_date;

-- Query 8: Best-selling products by quantity
SELECT products.name, SUM(orders.quantity) AS total_quantity_sold
FROM orders
JOIN products ON orders.product_id = products.id
GROUP BY products.name
ORDER BY total_quantity_sold DESC
LIMIT 5;