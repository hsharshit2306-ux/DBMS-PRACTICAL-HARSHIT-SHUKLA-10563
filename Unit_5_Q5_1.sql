-- Name: Harshit Shukla
-- Roll Number: RU-25-10563
-- Unit 5 | Question 5.1: PL/pgSQL Function and Procedure
-- DBMS: PostgreSQL

DROP SCHEMA IF EXISTS hs_q5_1 CASCADE;
CREATE SCHEMA hs_q5_1;
SET search_path TO hs_q5_1;

CREATE TABLE emp(id INT PRIMARY KEY, name TEXT, dept TEXT, basic NUMERIC, allow NUMERIC, deduct NUMERIC);
CREATE TABLE salary(id INT REFERENCES emp, month DATE, net NUMERIC, PRIMARY KEY(id,month));
INSERT INTO emp VALUES (1,'Yash','Sales',30000,4000,2000),(2,'Isha','Sales',35000,5000,2500),(3,'Dev','HR',32000,3000,1500);
CREATE FUNCTION net_pay(b NUMERIC, a NUMERIC, d NUMERIC) RETURNS NUMERIC LANGUAGE plpgsql AS $$
BEGIN
  IF b IS NULL OR a IS NULL OR d IS NULL OR LEAST(b,a,d) < 0 OR d > b+a THEN
    RAISE EXCEPTION 'Invalid salary values';
  END IF;
  RETURN b+a-d;
END $$;
CREATE PROCEDURE run_payroll(p_dept TEXT, p_month DATE) LANGUAGE plpgsql AS $$
DECLARE r RECORD;
BEGIN
  IF NOT EXISTS (SELECT 1 FROM emp WHERE dept=p_dept) THEN
    RAISE EXCEPTION 'No employee in department %', p_dept;
  END IF;
  FOR r IN SELECT * FROM emp WHERE dept=p_dept LOOP   -- implicit cursor
    INSERT INTO salary VALUES (r.id, p_month, net_pay(r.basic,r.allow,r.deduct))
    ON CONFLICT (id,month) DO UPDATE SET net = EXCLUDED.net;
  END LOOP;
END $$;
CALL run_payroll('Sales','2026-12-01');
SELECT * FROM salary ORDER BY id;
-- Should fail: CALL run_payroll('Xyz','2026-12-01');
