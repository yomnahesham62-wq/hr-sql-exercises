-- retrieve all emloyees'name and emails --  

SELECT first_name, last_name, email FROM employees;

-- insert a new department

INSERT INTO departments (dep_id,dep_name,manager_id,location_id)
VALUES (280, 'training', 101 , 1700);

-- update an employee's salary

UPDATE employees 
SET salary = 3000
WHERE employee_id = 199;

-- delete job record--

DELETE FROM jobs
WHERE job_id = 'PR_REF';

-- list employees hired in 2005

SELECT first_name, last_name, hire_date
FROM employees
WHERE YEAR(hire_date) = 2005;

-- find employees with high salary

SELECT first_name, last_name, salary 
FROM employees
WHERE salary BETWEEN 10000 AND 15000 
ORDER BY salary DESC;

-- search for employees by name 

SELECT first_name, last_name, email
FROM employees
WHERE last_name LIKE '%son%';

-- List top 5 highest-paid employees

SELECT first_name, last_name, salary
FROM employees
ORDER BY salary DESC
LIMIT 5;

-- Join employees with their departments

SELECT e.first_name, e.last_name, d.department_name
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id;

-- List departments in specific locations

SELECT d.department_name, l.city
FROM departments d
JOIN locations l
ON d.location_id = l.location_id
WHERE l.city LIKE 'S%';

-- Count employees per department

SELECT d.department_name, COUNT(e.employee_id) AS num_employees
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_name;

-- Find departments with high average salaries

SELECT d.department_name, AVG(e.salary) AS avg_salary
FROM departments d
JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_name
HAVING AVG(e.salary) > 8000;

-- List employees with their job titles

SELECT e.first_name, e.last_name, j.job_title
FROM employees e
JOIN jobs j
ON e.job_id = j.job_id
WHERE j.job_title LIKE '%Manager%';

-- Total salary by region

SELECT r.region_name, SUM(e.salary) AS total_salary
FROM employees e
JOIN departments d ON e.department_id = d.department_id
JOIN locations l ON d.location_id = l.location_id
JOIN countries c ON l.country_id = c.country_id
JOIN regions r ON c.region_id = r.region_id
GROUP BY r.region_name;

-- Employees earning more than dept average

SELECT e.first_name, e.last_name, e.salary, d.department_name
FROM employees e
JOIN departments d ON e.department_id = d.department_id
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);

-- Create a view for employee details

CREATE VIEW employee_details AS
SELECT e.first_name, e.last_name, e.email, j.job_title, d.department_name
FROM employees e
JOIN jobs j ON e.job_id = j.job_id
JOIN departments d ON e.department_id = d.department_id;
SELECT * FROM employee_details;

-- Find employees hired after their manager

SELECT e.first_name, e.last_name, e.hire_date, m.first_name AS manager_first, m.hire_date AS manager_hire_date
FROM employees e
JOIN employees m ON e.manager_id = m.employee_id
WHERE e.hire_date > m.hire_date;

-- Employees with same job title as 'Steven King'

SELECT first_name, last_name, job_id
FROM employees
WHERE job_id = (
    SELECT job_id
    FROM employees
    WHERE first_name = 'Steven' AND last_name = 'King'
);

-- Department with highest total salary

SELECT d.department_name, SUM(e.salary) AS total_salary
FROM employees e
JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_name
ORDER BY total_salary DESC
LIMIT 1;

-- Employees without managers

SELECT first_name, last_name
FROM employees
WHERE manager_id IS NULL;





