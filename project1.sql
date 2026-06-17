CREATE DATABASE E_COMMERCE;

USE  E_COMMERCE;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE product (
    product_id VARCHAR(50),
    product_name VARCHAR(100),
    price DECIMAL(10,2)
);

CREATE TABLE orders(
	order_id VARCHAR(10) PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY(customer_id) REFERENCES customers(customer_id)
    );

INSERT INTO customers
VALUES 
(1,'Ajay','Bangalore'),
(2,'Rahul','Mysore'),
(3,'Priya','Pune'),
(4,'Anita','Mumbai');

INSERT INTO product
VALUES 
("P001","Wireless mouse",500),
("P002","Keyboard",1200),
("P003","Headphone",2500)
;

INSERT INTO orders
VALUES 
("O001",1,'2026-04-12',2000),
("O002",2,'2026-04-15',2000),
("O003",1,'2026-05-05',1200),
("O004",3,'2026-05-10',3200),
("O005",1,'2026-05-12',500)
;

#top customers#

SELECT c.customer_id,
		c.customer_name,
        SUM(o.total_amount) AS total_spent
FROM customers AS c
JOIN  orders AS o
ON c.customer_id=o.customer_id
GROUP BY customer_id,customer_name
ORDER BY total_spent DESC
LIMIT 5;


#total order 
SELECT c.customer_id,
		c.customer_name,
        COUNT(o.order_id) AS total_order
FROM  customers AS c
JOIN orders AS o
ON c.customer_id=o.customer_id
GROUP BY c.customer_id,c.customer_name
HAVING COUNT(o.order_id)>1;


# monthly revenue
SELECT 
	YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(total_amount) AS monthly_revenue
FROM orders
GROUP BY YEAR(order_date),
		MONTH(order_date)
ORDER BY year,month;

#REVENUE BY CITY

SELECT 
	c.city,
    SUM(o.total_amount) AS total_revenue
FROM customers AS c
JOIN orders AS o
ON c.customer_id=o.customer_id
GROUP BY c.city
ORDER BY total_revenue DESC;



SELECT * FROM customers;
SELECT * FROM product;
SELECT * FROM orders;