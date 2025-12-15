CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    name TEXT,
    email TEXT,
    city TEXT
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT,
    price REAL
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    item_id INTEGER PRIMARY KEY,
    order_id INTEGER,
    product_id INTEGER,
    quantity INTEGER,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

#inserting the values

INSERT INTO customers VALUES
(1, 'Anil', 'anil@gmail.com', 'Bangalore'),
(2, 'Ravi', 'ravi@gmail.com', 'Chennai');

INSERT INTO products VALUES
(1, 'Laptop', 60000),
(2, 'Mouse', 500);

INSERT INTO orders VALUES
(101, 1, '2024-01-10'),
(102, 2, '2024-01-12');

INSERT INTO order_items VALUES
(1, 101, 1, 1),
(2, 101, 2, 2),
(3, 102, 2, 1);

#queries
select * from customers;

#joins
SELECT c.name, o.order_id, o.order_date
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id;


SELECT o.order_id,
       SUM(p.price * oi.quantity) AS total_amount
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY o.order_id;

SELECT c.name, o.order_id, o.order_date
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id;

SELECT name FROM customers
WHERE customer_id IN (
    SELECT customer_id FROM orders
);

SELECT 
  SUM(p.price * oi.quantity) / COUNT(DISTINCT o.customer_id) AS ARPU
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id;

SELECT name, IFNULL(email, 'Not Provided') AS email
FROM customers;

CREATE VIEW order_summary AS
SELECT o.order_id, c.name,
       SUM(p.price * oi.quantity) AS total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY o.order_id;

SELECT * FROM order_summary;

