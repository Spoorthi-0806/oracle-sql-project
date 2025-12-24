CREATE OR REPLACE FUNCTION annual_salary (
    p_emp_id NUMBER
) RETURN NUMBER
IS
    v_salary NUMBER;
BEGIN
    SELECT salary * 12 INTO v_salary
    FROM employees
    WHERE emp_id = p_emp_id;

    RETURN v_salary;
END;

SELECT annual_salary(101) FROM dual;
