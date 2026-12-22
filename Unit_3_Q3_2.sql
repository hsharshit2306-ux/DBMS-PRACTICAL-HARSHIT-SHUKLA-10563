-- Name: Harshit Shukla
-- Roll Number: RU-25-10563
-- Unit 3 | Question 3.2: Retail Analytics
-- DBMS: PostgreSQL

DROP SCHEMA IF EXISTS hs_q3_2 CASCADE;
CREATE SCHEMA hs_q3_2;
SET search_path TO hs_q3_2;

CREATE TABLE customer(cid INT PRIMARY KEY, name TEXT);
CREATE TABLE product(pid INT PRIMARY KEY, name TEXT, category TEXT, price INT);
CREATE TABLE orders(oid INT PRIMARY KEY, cid INT REFERENCES customer, odate DATE);
CREATE TABLE item(oid INT REFERENCES orders, pid INT REFERENCES product, qty INT CHECK(qty>0), PRIMARY KEY(oid,pid));
INSERT INTO customer VALUES (1,'Mohit'),(2,'Pooja'),(3,'Yash'),(4,'Isha');
INSERT INTO product VALUES (1,'Phone','Electronics',15000),(2,'Earphone','Electronics',900),(3,'Bag','Fashion',1200),(4,'Shoes','Fashion',2500),(5,'Pen','Stationery',20);
INSERT INTO orders VALUES (1,1,'2026-10-03'),(2,2,'2026-11-09'),(3,1,'2026-11-21'),(4,3,'2026-12-04');
INSERT INTO item VALUES (1,1,1),(1,2,2),(2,3,1),(3,4,1),(4,5,10);
CREATE VIEW sales AS SELECT o.oid, o.cid, o.odate, p.category, i.qty*p.price AS amount FROM orders o JOIN item i USING(oid) JOIN product p USING(pid);
-- Customer totals (LEFT JOIN)
SELECT c.name, COALESCE(SUM(s.amount),0) total FROM customer c LEFT JOIN sales s USING(cid) GROUP BY c.cid, c.name ORDER BY total DESC;
-- Unsold products (subquery)
SELECT name FROM product p WHERE NOT EXISTS (SELECT 1 FROM item i WHERE i.pid=p.pid);
-- Highest value order
SELECT oid, SUM(amount) value FROM sales GROUP BY oid ORDER BY value DESC LIMIT 1;
-- Monthly revenue
SELECT TO_CHAR(odate,'YYYY-MM') AS month, SUM(amount) revenue FROM sales GROUP BY 1 ORDER BY 1;
-- Category sales above 1000 (HAVING)
SELECT category, SUM(amount) total FROM sales GROUP BY category HAVING SUM(amount)>1000 ORDER BY total DESC;
-- Orders above average order value
SELECT oid, SUM(amount) value FROM sales GROUP BY oid
HAVING SUM(amount) > (SELECT AVG(v) FROM (SELECT SUM(amount) v FROM sales GROUP BY oid) t);
