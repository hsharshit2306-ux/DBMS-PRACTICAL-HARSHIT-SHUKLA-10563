-- Name: Harshit Shukla
-- Roll Number: RU-25-10563
-- Unit 4 | Question 4.1: Functional Dependencies and Candidate Key
-- DBMS: PostgreSQL

DROP SCHEMA IF EXISTS hs_q4_1 CASCADE;
CREATE SCHEMA hs_q4_1;
SET search_path TO hs_q4_1;

-- FDs: sid->sname,dept_id ; dept_id->dept_name ; cid->cname,fid ; fid->fname ; (sid,cid)->grade
-- (sid)+ = {sid,sname,dept_id,dept_name}; (cid)+ = {cid,cname,fid,fname}
-- (sid,cid)+ = all attributes, so it is the only candidate key (chosen as PK)
-- Superkey: any set containing (sid,cid)
-- Partial: sid->sname,dept_id ; cid->cname,fid
-- Transitive: sid->dept_id->dept_name ; cid->fid->fname
CREATE TABLE record(sid INT, sname TEXT, dept_id INT, dept_name TEXT, cid INT, cname TEXT, fid INT, fname TEXT, grade TEXT, PRIMARY KEY(sid,cid));
INSERT INTO record VALUES (1,'Nisha',1,'CS',11,'DBMS',7,'Dr. Iyer','A'),(1,'Nisha',1,'CS',12,'Java',8,'Prof. Sethi','B'),(2,'Rahul',1,'CS',11,'DBMS',7,'Dr. Iyer','A');
SELECT * FROM record ORDER BY sid,cid;
-- Check FD sid->sname (0 rows expected)
SELECT sid FROM record GROUP BY sid HAVING COUNT(DISTINCT sname)>1;
