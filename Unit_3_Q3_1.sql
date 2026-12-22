-- Name: Harshit Shukla
-- Roll Number: RU-25-10563
-- Unit 3 | Question 3.1: Academic Records: DDL, DML, Constraints
-- DBMS: PostgreSQL

DROP SCHEMA IF EXISTS hs_q3_1 CASCADE;
CREATE SCHEMA hs_q3_1;
SET search_path TO hs_q3_1;

CREATE TABLE department(did INT PRIMARY KEY, dname TEXT NOT NULL UNIQUE);
CREATE TABLE student(sid INT PRIMARY KEY, name TEXT NOT NULL, age INT CHECK(age>=16), did INT REFERENCES department);
CREATE TABLE faculty(fid INT PRIMARY KEY, name TEXT NOT NULL, did INT REFERENCES department);
CREATE TABLE course(cid INT PRIMARY KEY, title TEXT NOT NULL, fid INT REFERENCES faculty);
CREATE TABLE enrollment(eid INT PRIMARY KEY, sid INT REFERENCES student, cid INT REFERENCES course, grade TEXT, UNIQUE(sid,cid));
INSERT INTO department VALUES (1,'CS'),(2,'Commerce'),(3,'Science');
INSERT INTO student VALUES (1,'Nisha',19,1),(2,'Rahul',20,1),(3,'Tanvi',18,2),(4,'Mohit',21,2),(5,'Pooja',19,3),(6,'Yash',20,3),(7,'Isha',18,1),(8,'Dev',22,2);
INSERT INTO faculty VALUES (1,'Dr. Iyer',1),(2,'Prof. Sethi',1),(3,'Dr. Nair',2),(4,'Prof. Das',3);
INSERT INTO course VALUES (1,'DBMS',1),(2,'Java',2),(3,'Accounting',3),(4,'Economics',3),(5,'Physics',4),(6,'Chemistry',4);
INSERT INTO enrollment VALUES (1,1,1,'A'),(2,1,2,'B'),(3,2,1,'B'),(4,2,2,'A'),(5,3,3,'A'),(6,3,4,'C'),(7,4,3,'B'),(8,5,5,'A'),(9,5,6,'B'),(10,6,5,'C'),(11,7,1,'A'),(12,8,4,'B');
ALTER TABLE student ADD COLUMN city TEXT DEFAULT 'Indore';
UPDATE enrollment SET grade='B' WHERE eid=6;
DELETE FROM enrollment WHERE eid=12;
SELECT * FROM student ORDER BY sid;
SELECT * FROM enrollment ORDER BY eid;
-- Should fail: INSERT INTO student VALUES (9,'Kid',12,1);
