-- SQL Project - Retail Store
-- Step 1: Database Initialization

CREATE DATABASE retail_store;
USE retail_store;

-- Step 2: Creating Tables (DDLs)

-- ========================================================
-- STEP 2: CREATING TABLES (DDL SCRIPTS)
-- ========================================================

-- --------------------------------------------------------
-- a. Table Structure for 'customers'
-- --------------------------------------------------------
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- --------------------------------------------------------
-- b. Table Structure for 'products'
-- --------------------------------------------------------
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    added_on DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- --------------------------------------------------------
-- c. Table Structure for 'orders'
-- --------------------------------------------------------
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'Pending',
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- --------------------------------------------------------
-- d. Table Structure for 'order_items'
-- --------------------------------------------------------
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL CHECK (quantity > 0),
    item_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- --------------------------------------------------------
-- e. Table Structure for 'payments'
-- --------------------------------------------------------
CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    amount_paid DECIMAL(10,2) NOT NULL CHECK (amount_paid > 0),
    method VARCHAR(20) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

-- --------------------------------------------------------
-- f. Table Structure for 'product_reviews'
-- --------------------------------------------------------
CREATE TABLE product_reviews (
    review_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT,
    customer_id INT,
    rating INT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    review_text TEXT,
    review_date DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

ALTER TABLE product_reviews MODIFY COLUMN review_date DATETIME DEFAULT CURRENT_TIMESTAMP;

-- ========================================================
-- STEP 3: INSERTING DATA (DML SCRIPTS)
-- ========================================================

ALTER TABLE product_reviews MODIFY COLUMN review_date DATETIME DEFAULT CURRENT_TIMESTAMP;

-- --------------------------------------------------------
-- 1. Inserting Data into 'payments' Table
-- --------------------------------------------------------
INSERT INTO payments (payment_id, order_id, payment_date, amount_paid, method) VALUES 
(391, 391, '2024-12-28 05:55:03', 4733.08, 'Net Banking'),
(392, 392, '2024-11-12 21:31:20', 27858.02, 'Debit Card'),
(393, 393, '2024-12-17 21:51:26', 44504.56, 'Debit Card'),
(394, 394, '2025-06-05 19:34:21', 18154.3, 'Net Banking'),
(395, 395, '2025-02-11 06:37:16', 12331.34, 'Debit Card'),
(396, 396, '2024-07-21 05:27:22', 35029.57, 'UPI'),
(397, 397, '2024-11-10 15:54:55', 26820.1, 'Credit Card'),
(398, 398, '2024-11-07 15:28:53', 13212.61, 'Debit Card'),
(399, 399, '2025-02-08 17:33:16', 19557.58, 'UPI'),
(400, 400, '2024-10-22 18:18:29', 5269.5, 'Credit Card');

-- --------------------------------------------------------
-- 2. Inserting Data into 'product_reviews' Table
-- --------------------------------------------------------
INSERT INTO product_reviews (review_id, product_id, customer_id, rating, review_text, review_date) VALUES 
(1, 1, 21, 2, 'Great product, loved it!', '2024-11-07 02:40:51'),
(2, 9, 27, 4, 'Product arrived damaged, had to return.', '2025-06-08 02:40:51'),
(3, 42, 21, 5, 'Very fast delivery, happy with the purchase.', '2024-10-01 02:40:51'),
(4, 13, 28, 2, 'Average quality, but acceptable.', '2024-12-23 02:40:51'),
(5, 45, 9, 4, 'Good value for money.', '2024-10-07 02:40:51'),
(6, 47, 30, 5, 'Product arrived damaged, had to return.', '2024-07-06 02:40:51'),
(7, 6, 25, 4, 'Product arrived damaged, had to return.', '2024-11-10 02:40:51'),
(8, 27, 29, 5, 'Great product, loved it!', '2024-08-02 02:40:51'),
(9, 5, 13, 1, 'Average quality, but acceptable.', '2024-11-09 02:40:51'),
(10, 49, 23, 3, 'Product arrived damaged, had to return.', '2025-05-19 02:40:51'),
(11, 6, 10, 3, 'Good value for money.', '2025-03-29 02:40:51'),
(12, 31, 22, 5, 'Good value for money.', '2024-08-20 02:40:51'),
(13, 49, 14, 4, 'Good value for money.', '2024-08-28 02:40:51'),
(14, 4, 17, 2, 'Didn''t meet expectations.', '2024-06-21 02:40:51'),
(15, 30, 13, 4, 'Would definitely recommend.', '2024-10-26 02:40:51'),
(16, 14, 1, 2, 'Not worth the price.', '2025-02-14 02:40:51'),
(17, 33, 26, 2, 'Excellent build quality!', '2025-05-05 02:40:51'),
(18, 50, 15, 1, 'Didn''t meet expectations.', '2025-04-11 02:40:51'),
(19, 11, 22, 1, 'Great product, loved it!', '2025-06-08 02:40:51'),
(20, 44, 25, 5, 'Exactly as described, works well.', '2025-03-27 02:40:51'),
(21, 1, 1, 5, 'Great product, loved it!', '2024-09-15 02:40:51'),
(22, 25, 10, 5, 'Product arrived damaged, had to return.', '2025-06-01 02:40:51'),
(23, 21, 2, 1, 'Average quality, but acceptable.', '2024-10-24 02:40:51'),
(24, 18, 7, 3, 'Exactly as described, works well.', '2024-11-24 02:40:51'),
(25, 12, 27, 5, 'Exactly as described, works well.', '2025-05-27 02:40:51'),
(26, 4, 4, 5, 'Product arrived damaged, had to return.', '2024-06-29 02:40:51'),
(27, 11, 23, 3, 'Average quality, but acceptable.', '2025-02-13 02:40:51'),
(28, 7, 11, 4, 'Very fast delivery, happy with the purchase.', '2025-04-28 02:40:51'),
(29, 39, 15, 4, 'Good value for money.', '2024-11-10 02:40:51'),
(30, 5, 19, 4, 'Exactly as described, works well.', '2024-11-30 02:40:51'),
(31, 37, 22, 1, 'Excellent build quality!', '2025-03-24 02:40:51'),
(32, 42, 17, 5, 'Great product, loved it!', '2025-06-07 02:40:51'),
(33, 6, 22, 3, 'Would definitely recommend.', '2024-12-27 02:40:51'),
(34, 29, 28, 1, 'Very fast delivery, happy with the purchase.', '2024-08-11 02:40:51'),
(35, 42, 21, 4, 'Product arrived damaged, had to return.', '2025-04-07 02:40:51'),
(36, 17, 13, 3, 'Average quality, but acceptable.', '2024-11-27 02:40:51'),
(37, 1, 17, 5, 'Would definitely recommend.', '2025-01-31 02:40:51'),
(38, 2, 29, 4, 'Very fast delivery, happy with the purchase.', '2025-06-05 02:40:51'),
(39, 21, 15, 1, 'Exactly as described, works well.', '2025-06-09 02:40:51'),
(40, 31, 19, 1, 'Didn''t meet expectations.', '2024-09-02 02:40:51'),
(41, 8, 6, 5, 'Great product, loved it!', '2025-05-23 02:40:51'),
(42, 49, 1, 2, 'Would definitely recommend.', '2024-09-21 02:40:51'),
(43, 13, 1, 3, 'Would definitely recommend.', '2025-01-24 02:40:51'),
(44, 12, 6, 5, 'Great product, loved it!', '2025-02-14 02:40:51'),
(45, 26, 17, 2, 'Didn''t meet expectations.', '2024-10-11 02:40:51'),
(46, 18, 29, 4, 'Good value for money.', '2025-03-07 02:40:51'),
(47, 32, 22, 5, 'Product arrived damaged, had to return.', '2025-03-07 02:40:51'),
(48, 43, 20, 1, 'Excellent build quality!', '2024-06-30 02:40:51'),
(49, 10, 13, 5, 'Good value for money.', '2024-12-20 02:40:51'),
(50, 38, 27, 2, 'Excellent build quality!', '2025-04-26 02:40:51');


-- STEP 3: INSERTING DATA (DML SCRIPTS)
-- ========================================================

ALTER TABLE product_reviews MODIFY COLUMN review_date DATETIME DEFAULT CURRENT_TIMESTAMP;

-- --------------------------------------------------------
-- 1. Inserting Data into 'payments' Table
-- --------------------------------------------------------
INSERT INTO payments (payment_id, order_id, payment_date, amount_paid, method) VALUES 
(391, 391, '2024-12-28 05:55:03', 4733.08, 'Net Banking'),
(392, 392, '2024-11-12 21:31:20', 27858.02, 'Debit Card'),
(393, 393, '2024-12-17 21:51:26', 44504.56, 'Debit Card'),
(394, 394, '2025-06-05 19:34:21', 18154.3, 'Net Banking'),
(395, 395, '2025-02-11 06:37:16', 12331.34, 'Debit Card'),
(396, 396, '2024-07-21 05:27:22', 35029.57, 'UPI'),
(397, 397, '2024-11-10 15:54:55', 26820.1, 'Credit Card'),
(398, 398, '2024-11-07 15:28:53', 13212.61, 'Debit Card'),
(399, 399, '2025-02-08 17:33:16', 19557.58, 'UPI'),
(400, 400, '2024-10-22 18:18:29', 5269.5, 'Credit Card');

            -- Level 1: Basics --
-- 1. Retrieve customer names and emails for email marketing --
SELECT name, email 
FROM customers;
-- Insight --


-- 2. View complete product catalog with all available details --
SELECT * FROM products;

-- 3. List all unique product categories -- 
SELECT DISTINCT category 
FROM products;

-- 4. Show all products priced above ₹1,000 -- 
SELECT * FROM products 
WHERE price > 1000;

-- 5. Display products within a mid-range price bracket (₹2,000 to ₹5,000) -- 
SELECT * FROM products 
WHERE price BETWEEN 2000 AND 5000;

-- 6. Fetch data for specific customer IDs (e.g., from loyalty program list) -- 
SELECT * FROM customers 
WHERE customer_id IN (1, 3, 5);

-- 7. Identify customers whose names start with the letter ‘A' -- 
SELECT * FROM customers 
WHERE name LIKE 'A%';

-- 8. List electronics products priced under ₹3,000 -- 
SELECT * FROM products 
WHERE category = 'Electronics' AND price < 3000;

-- 9. Display product names and prices in descending order of price --
SELECT name, price 
FROM products 
ORDER BY price DESC;

-- 10. Display product names and prices, sorted by price and then by name -- 
SELECT name, price 
FROM products 
ORDER BY price ASC, name ASC;


-------------- -- Level 2: Filtering & Formatting –-------

-- 1. Retrieve orders where customer information is missing (possibly due to data migration or deletion). --
SELECT * FROM orders 
WHERE customer_id IS NULL;

-- 2.Display customer names and emails using column aliases for frontend readability -- 
SELECT name AS Customer_Name, email AS Customer_Email 
FROM customers;

-- 3. Calculate total value per item ordered by multiplying quantity and item price --
SELECT order_id, quantity, item_price, (quantity * item_price) AS Total_Value 
FROM order_items;

-- 4. Combine customer name and phone number in a single column. -- 
SELECT CONCAT(name, ' (', phone, ')') AS Customer_Contact_Details 
FROM customers;

-- 5. Extract only the date part from order timestamps for date-wise reporting. --
SELECT order_id, DATE(order_date) AS Order_Date_Only 
FROM orders;

-- check desc product --
DESC products;

-- 6. List products that do not have any stock left --
SELECT * FROM products 
WHERE stock_quantity = 0;

 -----------------  -- Level 3: Aggregations -- --------------
 -- 1.Count the total number of orders placed. --
 SELECT COUNT(order_id) AS Total_Orders_Placed 
FROM orders;

-- 2. Calculate the total revenue collected from all order --
SELECT SUM(quantity * item_price) AS Total_Revenue_Collected 
FROM order_items;

-- 3.Calculate the average order value. --
SELECT AVG(quantity * item_price) AS Average_Order_Value 
FROM order_items;

-- 4.Count the number of customers who have placed at least one order.-- 
SELECT COUNT(DISTINCT customer_id) AS Active_Customers_Count 
FROM orders;

-- 5. Find the number of orders placed by each customer. --
SELECT customer_id, COUNT(order_id) AS Total_Orders 
FROM orders GROUP BY customer_id;

-- 6.Find total sales amount made by each customer.--
SELECT customer_id, SUM(total_amount) AS Total_Spent 
FROM orders GROUP BY customer_id;

-- 7.List the number of products sold per category. -- 
SELECT p.category, SUM(oi.quantity) AS Total_Products_Sold 
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category;

-- 8.Find the average item price per category.--
SELECT category, AVG(price) AS Average_Item_Price 
FROM products GROUP BY category;

-- 9.Show number of orders placed per day. --
SELECT DATE(order_date) AS Order_Date, COUNT(order_id) AS Total_Orders 
FROM orders
GROUP BY DATE(order_date)
ORDER BY Order_Date DESC;

-- 10.List total payments received per payment method.--
SELECT method, SUM(amount_paid) AS Total_Payments_Received 
FROM payments
GROUP BY method
ORDER BY Total_Payments_Received DESC;

-- check desc payments --
DESC payments;

--------------- Level 4 : -------------------------

-- 1.Retrieve order details along with the customer name (INNER JOIN). -- 
SELECT o.order_id, o.order_date, o.total_amount, c.name AS Customer_Name
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id;

-- 2. Get list of products that have been sold (INNER JOIN with order_items). --
SELECT DISTINCT p.product_id, p.name AS Product_Name, p.category, p.price
FROM products p
INNER JOIN order_items oi ON p.product_id = oi.product_id;

-- 3. List all orders with their payment method (INNER JOIN). --
SELECT o.order_id, o.customer_id, o.total_amount, o.order_date, p.method AS Payment_Method
FROM orders o
INNER JOIN payments p ON o.order_id = p.order_id;

-- 4.Get list of customers and their orders (LEFT JOIN). --
SELECT c.customer_id, c.name AS Customer_Name, o.order_id, o.order_date, o.total_amount
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- 5. List all products along with order item quantity (LEFT JOIN). --
SELECT p.product_id, p.name AS Product_Name, p.category, oi.quantity AS Ordered_Quantity
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id;

-- 6.List all payments including those with no matching orders (RIGHT JOIN). --
SELECT o.order_id, o.customer_id, o.order_date, p.payment_id, p.amount_paid, p.method AS Payment_Method
FROM orders o
RIGHT JOIN payments p ON o.order_id = p.order_id;

-- 7.Combine data from three tables: customer, order, and payment.--
SELECT c.customer_id, c.name AS Customer_Name, o.order_id, o.order_date, o.total_amount, p.payment_id, p.method AS Payment_Method, p.amount_paid
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN payments p ON o.order_id = p.order_id;  

---------- Level 5: Subqueries (Inner-Queries) -----------

-- 1.List all products priced above the average product price. --
SELECT product_id, name AS Product_Name, category, price
FROM products
WHERE price > (SELECT AVG(price) FROM products)
ORDER BY price DESC;

-- 2.Find customers who have placed at least one order. --
SELECT customer_id, name AS Customer_Name, email
FROM customers
WHERE customer_id IN (SELECT DISTINCT customer_id FROM orders);

-- 3.Show orders whose total amount is above the average for that customer --
SELECT order_id, customer_id, order_date, total_amount
FROM orders o
WHERE total_amount > (
    SELECT AVG(total_amount) 
    FROM orders 
    WHERE customer_id = o.customer_id
);

-- 4.Display customers who haven’t placed any orders. --
SELECT customer_id, name AS Customer_Name, email
FROM customers
WHERE customer_id NOT IN (
    SELECT DISTINCT customer_id 
    FROM orders 
    WHERE customer_id IS NOT NULL
);

-- .5. Show products that were never ordered --
SELECT product_id, name AS Product_Name, category, price
FROM products
WHERE product_id NOT IN (
    SELECT DISTINCT product_id 
    FROM order_items 
    WHERE product_id IS NOT NULL
);

-- 6.Show highest value order per customer. --
SELECT o1.order_id, o1.customer_id, o1.order_date, o1.total_amount
FROM orders o1
WHERE o1.total_amount = (
    SELECT MAX(o2.total_amount)
    FROM orders o2
    WHERE o2.customer_id = o1.customer_id
)
ORDER BY o1.customer_id;

-- 7. Highest Order Per Customer (Including Names). --
SELECT c.customer_id, c.name AS Customer_Name, o1.order_id, o1.order_date, o1.total_amount
FROM orders o1
INNER JOIN customers c ON o1.customer_id = c.customer_id
WHERE o1.total_amount = (
    SELECT MAX(o2.total_amount)
    FROM orders o2
    WHERE o2.customer_id = o1.customer_id
)
ORDER BY c.customer_id;


------------  -- Level 6: Set Operations – ------------

-- 1. List all customers who have either placed an order or written a product review. --
SELECT c.customer_id, c.name AS Customer_Name, c.email
FROM customers c
WHERE c.customer_id IN (
    SELECT customer_id FROM orders
    UNION
    SELECT customer_id FROM product_reviews
);

-- 2.List all customers who have placed an order as well as reviewed a product (Without INTERSECT). --
SELECT DISTINCT c.customer_id, c.name AS Customer_Name, c.email
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN product_reviews pr ON c.customer_id = pr.customer_id;


