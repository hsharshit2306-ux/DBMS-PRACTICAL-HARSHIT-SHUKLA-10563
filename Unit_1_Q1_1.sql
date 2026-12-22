-- Name: Harshit Shukla
-- Roll Number: RU-25-10563
-- Unit 1 | Question 1.1: University Database Blueprint
-- DBMS: PostgreSQL

DROP SCHEMA IF EXISTS hs_q1_1 CASCADE;
CREATE SCHEMA hs_q1_1;
SET search_path TO hs_q1_1;

-- Users: Admin (backup, security), Teacher (class list), Student (own courses)
-- Three schema levels: views = external, tables = conceptual, indexes/storage = internal
CREATE TABLE dept(dept_id INT PRIMARY KEY, dept_name TEXT NOT NULL UNIQUE);
CREATE TABLE student(roll_no INT PRIMARY KEY, name TEXT NOT NULL, dept_id INT NOT NULL REFERENCES dept, mobile TEXT);
CREATE TABLE course(code TEXT PRIMARY KEY, title TEXT NOT NULL, dept_id INT NOT NULL REFERENCES dept);
CREATE TABLE registration(roll_no INT REFERENCES student, code TEXT REFERENCES course, PRIMARY KEY(roll_no, code));
INSERT INTO dept VALUES (1,'Computer Applications'),(2,'Commerce');
INSERT INTO student VALUES (11,'Nisha',1,'9111100001'),(12,'Rahul',1,'9111100002'),(13,'Tanvi',2,NULL);
INSERT INTO course VALUES ('CA101','Database Systems',1),('CO101','Accounting',2);
INSERT INTO registration VALUES (11,'CA101'),(12,'CA101'),(13,'CO101');
-- External view hides mobile number
CREATE VIEW class_list AS SELECT c.title, s.roll_no, s.name FROM registration r JOIN student s USING(roll_no) JOIN course c USING(code);
SELECT * FROM class_list ORDER BY roll_no;
-- Physical data independence: new index, same query
CREATE INDEX idx_student_dept ON student(dept_id);
-- Logical data independence: new column, view still works
ALTER TABLE student ADD COLUMN email TEXT;
SELECT * FROM class_list ORDER BY roll_no;
