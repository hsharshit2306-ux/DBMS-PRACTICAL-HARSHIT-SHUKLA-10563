-- Name: Harshit Shukla
-- Roll Number: RU-25-10563
-- Unit 5 | Question 5.2: Audit Trail Using Triggers
-- DBMS: PostgreSQL

DROP SCHEMA IF EXISTS hs_q5_2 CASCADE;
CREATE SCHEMA hs_q5_2;
SET search_path TO hs_q5_2;

CREATE TABLE item(id INT PRIMARY KEY, name TEXT, stock INT CHECK(stock>=0));
CREATE TABLE item_audit(audit_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY, item_id INT, action TEXT,
  old_stock INT, new_stock INT, done_by TEXT, done_at TIMESTAMP DEFAULT now());
INSERT INTO item VALUES (1,'Chalk',100),(2,'Duster',20),(3,'Marker',40);
CREATE FUNCTION log_item() RETURNS TRIGGER LANGUAGE plpgsql SECURITY DEFINER SET search_path = hs_q5_2 AS $$
BEGIN
  INSERT INTO item_audit(item_id,action,old_stock,new_stock,done_by)
  VALUES (OLD.id, TG_OP, OLD.stock, CASE WHEN TG_OP='UPDATE' THEN NEW.stock END, session_user);
  RETURN NULL;
END $$;
CREATE TRIGGER item_log AFTER UPDATE OR DELETE ON item FOR EACH ROW EXECUTE FUNCTION log_item();
UPDATE item SET stock=90 WHERE id=1;
DELETE FROM item WHERE id=3;
SELECT item_id, action, old_stock, new_stock FROM item_audit ORDER BY audit_id;
-- Roles (needs permission to create roles)
DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname='hs_clerk') THEN CREATE ROLE hs_clerk; END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname='hs_viewer') THEN CREATE ROLE hs_viewer; END IF;
END $$;
GRANT USAGE ON SCHEMA hs_q5_2 TO hs_clerk, hs_viewer;
GRANT SELECT, UPDATE ON item TO hs_clerk;
GRANT SELECT ON item, item_audit TO hs_viewer;
SET ROLE hs_clerk;
UPDATE item SET stock=18 WHERE id=2;
RESET ROLE;
