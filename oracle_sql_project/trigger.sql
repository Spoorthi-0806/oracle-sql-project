//Prevent salary below 20000
CREATE OR REPLACE TRIGGER check_salary
BEFORE INSERT OR UPDATE ON employees
FOR EACH ROW
BEGIN
    IF :NEW.salary < 20000 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Salary cannot be less than 20000');
    END IF;
END;
/
