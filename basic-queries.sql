-- Select all employees
SELECT * FROM employess;

-- Employees earning more than 50000
SELECT name, salary
FROM employess
WHERE salary > 50000;

-- Count employees per department
SELECT dept, COUNT(*) AS total_employees
FROM employess
GROUP BY dept;

-- Find duplicate names
SELECT name
FROM employess
GROUP BY name
HAVING COUNT(*) > 1;

-- Third highest salary
SELECT MAX(salary)
FROM employess
WHERE salary < (
    SELECT MAX(salary)
    FROM employess
    WHERE salary < (
        SELECT MAX(salary)
        FROM employess
    )
);
