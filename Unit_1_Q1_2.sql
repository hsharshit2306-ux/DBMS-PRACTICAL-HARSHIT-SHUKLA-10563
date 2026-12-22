-- Name: Harshit Shukla
-- Roll Number: RU-25-10563
-- Unit 1 | Question 1.2: Clinic Database Design
-- DBMS: PostgreSQL

DROP SCHEMA IF EXISTS hs_q1_2 CASCADE;
CREATE SCHEMA hs_q1_2;
SET search_path TO hs_q1_2;

-- Schema = structure of tables; Instance = rows present at a given time
-- DBMS vs files: less redundancy, constraints, concurrent access, recovery
CREATE TABLE patient(pid INT PRIMARY KEY, name TEXT NOT NULL, phone TEXT UNIQUE);
CREATE TABLE doctor(did INT PRIMARY KEY, name TEXT NOT NULL, speciality TEXT NOT NULL);
CREATE TABLE appointment(aid INT PRIMARY KEY, pid INT NOT NULL REFERENCES patient, did INT NOT NULL REFERENCES doctor,
  visit_at TIMESTAMP NOT NULL, status TEXT NOT NULL CHECK(status IN ('Booked','Done','Cancelled')));
-- A cancelled slot can be booked again
CREATE UNIQUE INDEX one_slot ON appointment(did, visit_at) WHERE status <> 'Cancelled';
CREATE TABLE prescription(rx_id INT PRIMARY KEY, aid INT NOT NULL REFERENCES appointment, medicine TEXT NOT NULL, days INT CHECK(days>0));
CREATE TABLE bill(bill_id INT PRIMARY KEY, aid INT NOT NULL UNIQUE REFERENCES appointment, amount NUMERIC(8,2) CHECK(amount>=0), paid BOOLEAN DEFAULT FALSE);
INSERT INTO patient VALUES (1,'Mohit','9222200001'),(2,'Pooja','9222200002');
INSERT INTO doctor VALUES (1,'Dr. Iyer','ENT'),(2,'Dr. Sethi','Orthopaedic');
INSERT INTO appointment VALUES (1,1,1,'2026-12-01 10:00','Done'),(2,2,2,'2026-12-02 11:00','Booked');
INSERT INTO prescription VALUES (1,1,'Medicine X',5);
INSERT INTO bill VALUES (1,1,400,TRUE);
SELECT a.aid, p.name patient, d.name doctor, a.visit_at, a.status, b.amount
FROM appointment a JOIN patient p USING(pid) JOIN doctor d USING(did) LEFT JOIN bill b USING(aid) ORDER BY a.aid;
