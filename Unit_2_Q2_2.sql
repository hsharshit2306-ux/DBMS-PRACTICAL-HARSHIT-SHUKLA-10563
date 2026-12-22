-- Name: Harshit Shukla
-- Roll Number: RU-25-10563
-- Unit 2 | Question 2.2: Keys and Integrity Constraints (Online Exam)
-- DBMS: PostgreSQL

DROP SCHEMA IF EXISTS hs_q2_2 CASCADE;
CREATE SCHEMA hs_q2_2;
SET search_path TO hs_q2_2;

-- Candidate keys: candidate(cid), candidate(email); PK = cid. result PK = (cid, paper_id)
CREATE TABLE candidate(cid INT PRIMARY KEY, name TEXT NOT NULL, email TEXT NOT NULL UNIQUE);
CREATE TABLE paper(paper_id INT PRIMARY KEY, subject TEXT NOT NULL, max_marks INT NOT NULL CHECK(max_marks>0));
CREATE TABLE result(cid INT REFERENCES candidate, paper_id INT REFERENCES paper, marks INT NOT NULL CHECK(marks>=0), PRIMARY KEY(cid,paper_id));
INSERT INTO candidate VALUES (1,'Nisha','nisha@test.in'),(2,'Rahul','rahul@test.in');
INSERT INTO paper VALUES (501,'DBMS',50),(502,'Java',50);
INSERT INTO result VALUES (1,501,44),(2,501,37),(1,502,41);
SELECT c.name, p.subject, r.marks FROM result r JOIN candidate c USING(cid) JOIN paper p USING(paper_id) ORDER BY c.cid, p.paper_id;
-- Uncomment one at a time to see errors:
-- INSERT INTO candidate VALUES (1,'X','x@test.in');        -- entity integrity
-- INSERT INTO result VALUES (9,501,10);                    -- referential integrity
-- INSERT INTO result VALUES (2,502,-5);                    -- domain integrity
