SELECT * FROM employees;

//join
SELECT e.emp_name, d.dept_name, e.salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id;

//Employeess earning more than 30000
SELECT emp_name, salary
FROM employees
WHERE salary > 30000;

//Aggregate functions
-- Total employees in each department
SELECT dept_id, COUNT(*) AS total_employees
FROM employees
GROUP BY dept_id;

-- Average salary
SELECT AVG(salary) FROM employees;
