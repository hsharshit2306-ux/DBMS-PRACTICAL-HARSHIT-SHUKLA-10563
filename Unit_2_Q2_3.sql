-- Name: Harshit Shukla
-- Roll Number: RU-25-10563
-- Unit 2 | Question 2.3: Relational Algebra Queries
-- DBMS: PostgreSQL

DROP SCHEMA IF EXISTS hs_q2_3 CASCADE;
CREATE SCHEMA hs_q2_3;
SET search_path TO hs_q2_3;

CREATE TABLE department(dept_id INT PRIMARY KEY, dept_name TEXT);
CREATE TABLE student(student_id INT PRIMARY KEY, name TEXT, dept_id INT REFERENCES department);
CREATE TABLE course(course_id INT PRIMARY KEY, title TEXT, dept_id INT REFERENCES department);
CREATE TABLE enrollment(student_id INT REFERENCES student, course_id INT REFERENCES course, grade TEXT, PRIMARY KEY(student_id,course_id));
INSERT INTO department VALUES (1,'Computer Science'),(2,'Physics');
INSERT INTO student VALUES (1,'Nisha',1),(2,'Rahul',1),(3,'Tanvi',2);
INSERT INTO course VALUES (1,'DBMS',1),(2,'Networks',1),(3,'Optics',2),(4,'Mechanics',2);
INSERT INTO enrollment VALUES (1,1,'A'),(1,2,'A'),(2,1,'B'),(3,3,'A');
-- Selection + join: sigma dept_name='Computer Science'(student JOIN department)
SELECT name FROM student JOIN department USING(dept_id) WHERE dept_name='Computer Science' ORDER BY name;
-- Projection: pi name(student JOIN enrollment JOIN sigma title='DBMS'(course))
SELECT name FROM student JOIN enrollment USING(student_id) JOIN course c USING(course_id) WHERE c.title='DBMS' ORDER BY name;
-- Difference: courses with no enrolment
SELECT course_id FROM course EXCEPT SELECT course_id FROM enrollment;
-- Division: students who took every CS course
SELECT name FROM student s WHERE NOT EXISTS (
  SELECT course_id FROM course WHERE dept_id=1 EXCEPT SELECT course_id FROM enrollment e WHERE e.student_id=s.student_id);
-- Union: DBMS or Optics
SELECT student_id FROM enrollment WHERE course_id=1 UNION SELECT student_id FROM enrollment WHERE course_id=3 ORDER BY 1;
