-- Query 1: Show all customers from Abidjan
-- Données de la semaine 1 réorganisées (+ articles ajoutés)
INSERT INTO customers (id, name, city, signup_date) VALUES
(1, 'Aya Koné', 'Abidjan', '2025-01-05'),
(2, 'Jean Kouadio', 'Abidjan', '2025-01-12'),
(3, 'Fatou Diallo', 'Bouaké', '2025-02-03'),
(4, 'Marc Traoré', 'Yamoussoukro', '2025-02-15'),
(5, 'Sarah N''Guessan', 'Abidjan', '2025-03-01'),
(6, 'Ibrahim Cissé', 'Korhogo', '2025-03-10'),
(7, 'Marie Yao', 'San Pedro', '2025-03-22'),
(8, 'Paul Bamba', 'Bouaké', '2025-04-02'),
(9, 'Grace Kouassi', 'Abidjan', '2025-04-18'),
(10, 'David Ouattara', 'Daloa', '2025-05-06'),
(11, 'Esther Touré', 'Yamoussoukro', '2025-05-20'),
(12, 'Kevin Diabaté', 'Abidjan', '2025-06-01'),
(13, 'Léa Fofana', 'Korhogo', '2025-06-14'),
(14, 'Samuel Gnahoré', 'San Pedro', '2025-07-03'),
(15, 'Ruth Achi', 'Abidjan', '2025-07-19');

-- Le produit 21 n'est jamais commandé (pour le LEFT JOIN)
INSERT INTO products (id, name, category, price) VALUES
(1, 'Smartphone Galaxy A15', 'Electronics', 85000),
(2, 'Wireless Earbuds', 'Electronics', 15000),
(3, 'Laptop HP 15', 'Electronics', 320000),
(4, 'Bluetooth Speaker', 'Electronics', 25000),
(5, 'Smart Watch', 'Electronics', 30000),
(6, 'Cotton T-Shirt', 'Clothing', 5000),
(7, 'Jeans Slim', 'Clothing', 12000),
(8, 'Sneakers Running', 'Clothing', 28000),
(9, 'African Dress', 'Clothing', 18000),
(10, 'Baseball Cap', 'Clothing', 4000),
(11, 'Rice 25kg Bag', 'Groceries', 16000),
(12, 'Cooking Oil 5L', 'Groceries', 6500),
(13, 'Coffee Beans 1kg', 'Groceries', 8000),
(14, 'Chocolate Bar', 'Groceries', 1000),
(15, 'Milk Powder 900g', 'Groceries', 5500),
(16, 'Office Chair', 'Home', 45000),
(17, 'LED Desk Lamp', 'Home', 9000),
(18, 'Bed Sheets Set', 'Home', 15000),
(19, 'Non-stick Pan', 'Home', 11000),
(20, 'Electric Kettle', 'Home', 13000),
(21, 'Yoga Mat', 'Home', 7000);

INSERT INTO orders (id, customer_id, order_date) VALUES
(1, 1, '2025-08-01'),
(2, 1, '2025-08-03'),
(3, 2, '2025-08-05'),
(4, 3, '2025-08-06'),
(5, 4, '2025-08-08'),
(6, 5, '2025-08-10'),
(7, 6, '2025-08-12'),
(8, 7, '2025-08-14'),
(9, 8, '2025-08-15'),
(10, 9, '2025-08-17'),
(11, 10, '2025-08-19'),
(12, 11, '2025-08-21'),
(13, 12, '2025-08-23'),
(14, 13, '2025-08-25'),
(15, 14, '2025-08-27'),
(16, 15, '2025-08-29'),
(17, 1, '2025-09-01'),
(18, 2, '2025-09-03'),
(19, 3, '2025-09-05'),
(20, 4, '2025-09-07'),
(21, 5, '2025-09-09'),
(22, 6, '2025-09-11'),
(23, 7, '2025-09-13'),
(24, 8, '2025-09-15'),
(25, 9, '2025-09-17'),
(26, 10, '2025-09-19'),
(27, 11, '2025-09-21'),
(28, 12, '2025-09-23'),
(29, 13, '2025-09-25'),
(30, 14, '2025-09-27'),
(31, 15, '2025-09-29'),
(32, 1, '2025-10-01'),
(33, 2, '2025-10-03'),
(34, 3, '2025-10-05'),
(35, 4, '2025-10-07'),
(36, 5, '2025-10-09'),
(37, 6, '2025-10-11'),
(38, 7, '2025-10-13'),
(39, 8, '2025-10-15'),
(40, 9, '2025-10-17');

-- Articles d'origine
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
SELECT v.column1, v.column2, v.column3, p.price
FROM (VALUES
(1,1,1),
(2,2,2),
(3,6,3),
(4,11,1),
(5,3,1),
(6,9,2),
(7,12,4),
(8,8,1),
(9,16,1),
(10,5,1),
(11,13,2),
(12,18,2),
(13,4,1),
(14,7,2),
(15,19,1),
(16,14,10),
(17,17,2),
(18,1,1),
(19,15,3),
(20,10,2),
(21,2,1),
(22,11,2),
(23,20,1),
(24,6,5),
(25,8,2),
(26,4,2),
(27,9,1),
(28,5,2),
(29,12,6),
(30,18,1),
(31,1,1),
(32,13,3),
(33,16,2),
(34,7,1),
(35,17,1),
(36,19,2),
(37,14,20),
(38,6,4),
(39,20,2),
(40,3,1)
) AS v
JOIN products p ON p.id = v.column2;

-- Articles supplémentaires : 1 à 4 articles par commande
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
SELECT o.order_id, p.id, 1, p.price
FROM (SELECT order_id, MIN(product_id) AS first_id FROM order_items
      WHERE order_id IN (SELECT id FROM orders WHERE id % 4 <> 0) GROUP BY order_id) o
JOIN (SELECT v.column1 AS order_id, v.column2 AS product_id FROM (VALUES (1,1),(2,2),(3,6),(4,11),(5,3),(6,9),(7,12),(8,8),(9,16),(10,5),(11,13),(12,18),(13,4),(14,7),(15,19),(16,14),(17,17),(18,1),(19,15),(20,10),(21,2),(22,11),(23,20),(24,6),(25,8),(26,4),(27,9),(28,5),(29,12),(30,18),(31,1),(32,13),(33,16),(34,7),(35,17),(36,19),(37,14),(38,6),(39,20),(40,3)) AS v) f ON f.order_id = o.order_id
JOIN products p ON p.id = (f.product_id - 1 + 5) % 20 + 1;
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
SELECT o.order_id, p.id, 1, p.price
FROM (SELECT order_id, MIN(product_id) AS first_id FROM order_items
      WHERE order_id IN (SELECT id FROM orders WHERE id % 3 = 0) GROUP BY order_id) o
JOIN (SELECT v.column1 AS order_id, v.column2 AS product_id FROM (VALUES (1,1),(2,2),(3,6),(4,11),(5,3),(6,9),(7,12),(8,8),(9,16),(10,5),(11,13),(12,18),(13,4),(14,7),(15,19),(16,14),(17,17),(18,1),(19,15),(20,10),(21,2),(22,11),(23,20),(24,6),(25,8),(26,4),(27,9),(28,5),(29,12),(30,18),(31,1),(32,13),(33,16),(34,7),(35,17),(36,19),(37,14),(38,6),(39,20),(40,3)) AS v) f ON f.order_id = o.order_id
JOIN products p ON p.id = (f.product_id - 1 + 11) % 20 + 1;
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
SELECT o.order_id, p.id, 1, p.price
FROM (SELECT order_id, MIN(product_id) AS first_id FROM order_items
      WHERE order_id IN (SELECT id FROM orders WHERE id % 8 = 1) GROUP BY order_id) o
JOIN (SELECT v.column1 AS order_id, v.column2 AS product_id FROM (VALUES (1,1),(2,2),(3,6),(4,11),(5,3),(6,9),(7,12),(8,8),(9,16),(10,5),(11,13),(12,18),(13,4),(14,7),(15,19),(16,14),(17,17),(18,1),(19,15),(20,10),(21,2),(22,11),(23,20),(24,6),(25,8),(26,4),(27,9),(28,5),(29,12),(30,18),(31,1),(32,13),(33,16),(34,7),(35,17),(36,19),(37,14),(38,6),(39,20),(40,3)) AS v) f ON f.order_id = o.order_id
JOIN products p ON p.id = (f.product_id - 1 + 16) % 20 + 1;
