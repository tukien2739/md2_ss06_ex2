CREATE TABLE customers (
    customer_id   INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(255),
    email         VARCHAR(255)
);

CREATE TABLE orders (
    order_id    INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date  DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_details (
    order_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id        INT,
    product_id      INT,
    quantity        INT,
    price           DECIMAL(12,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);
INSERT INTO customers (customer_name, email) VALUES
('Nguyen Van A', 'a@example.com'),
('Tran Thi B',   'b@example.com');
SELECT
    customers.customer_id,
    customers.customer_name,
    customers.email
FROM customers
INNER JOIN orders
    ON customers.customer_id = orders.customer_id
GROUP BY
    customers.customer_id,
    customers.customer_name,
    customers.email;
SELECT
    customers.customer_id,
    customers.customer_name,
    customers.email
FROM customers
LEFT JOIN orders
    ON customers.customer_id = orders.customer_id
WHERE orders.order_id IS NULL;

SELECT
    c.customer_id,
    c.customer_name,
    SUM(od.quantity * od.price) AS total_revenue
FROM customers      AS c
JOIN orders         AS o
    ON c.customer_id = o.customer_id
JOIN order_details  AS od
    ON o.order_id = od.order_id
GROUP BY
    c.customer_id,
    c.customer_name;
    -- Tìm giá cao nhất từng xuất hiện trong order_details
SELECT
    c.customer_id,
    c.customer_name,
    od.price AS max_price_bought
FROM customers     AS c
JOIN orders        AS o
    ON c.customer_id = o.customer_id
JOIN order_details AS od
    ON o.order_id = od.order_id
WHERE od.price = (
    SELECT MAX(price) FROM order_details
);