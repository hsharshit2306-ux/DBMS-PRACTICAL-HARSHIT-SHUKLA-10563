-- Name: Harshit Shukla
-- Roll Number: RU-25-10563
-- Unit 4 | Question 4.2: Normalization 1NF to BCNF
-- DBMS: PostgreSQL

DROP SCHEMA IF EXISTS hs_q4_2 CASCADE;
CREATE SCHEMA hs_q4_2;
SET search_path TO hs_q4_2;

-- Original: order_id, order_date, cust_id, cust_name, city, prod_id, prod_name, price, qty
-- FDs: order_id->order_date,cust_id ; cust_id->cust_name,city ; prod_id->prod_name,price ; (order_id,prod_id)->qty
-- Anomalies: repeated data (update), no product without order (insert), losing data (delete)
-- 1NF: atomic values, key (order_id,prod_id)
-- 2NF: separate order and product (remove partial dependency)
-- 3NF: separate customer (remove transitive dependency)
-- BCNF: every determinant is a key. Decomposition is lossless and keeps all FDs.
CREATE TABLE customer(cust_id INT PRIMARY KEY, cust_name TEXT, city TEXT);
CREATE TABLE product(prod_id INT PRIMARY KEY, prod_name TEXT, price INT);
CREATE TABLE orders(order_id INT PRIMARY KEY, order_date DATE, cust_id INT REFERENCES customer);
CREATE TABLE order_line(order_id INT REFERENCES orders, prod_id INT REFERENCES product, qty INT CHECK(qty>0), PRIMARY KEY(order_id,prod_id));
INSERT INTO customer VALUES (1,'Mohit','Indore'),(2,'Pooja','Bhopal');
INSERT INTO product VALUES (1,'Printer',7000),(2,'Paper',300);
INSERT INTO orders VALUES (101,'2026-11-02',1),(102,'2026-11-08',2);
INSERT INTO order_line VALUES (101,1,1),(101,2,3),(102,2,5);
SELECT * FROM orders JOIN customer USING(cust_id) JOIN order_line USING(order_id) JOIN product USING(prod_id) ORDER BY order_id, prod_id;
