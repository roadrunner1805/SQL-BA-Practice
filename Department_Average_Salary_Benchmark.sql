-- Schema: employees(employee_id, department, salary, employment_type)
-- Prompt: Find each department and its average salary (AVG(salary)), considering only 'full_time' employees, and showing only departments where the average salary is greater than $75,000.

SELECT
  department,
  AVG(salary) AS average_salary
FROM employees
WHERE employment_type = 'full_time'
GROUP BY department
HAVING AVG(salary) > 75000;