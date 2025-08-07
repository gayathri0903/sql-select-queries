-- Create a sample employees_demo table
CREATE TABLE employees_demo (
    id INTEGER PRIMARY KEY,
    name TEXT,
    department TEXT,
    salary INTEGER,
    experience INTEGER
);

-- Insert sample data into employees_demo
INSERT INTO employees_demo (id, name, department, salary, experience) VALUES
(1, 'Alice Johnson', 'HR', 45000, 3),
(2, 'Bob Smith', 'Engineering', 70000, 5),
(3, 'Charlie Brown', 'Marketing', 52000, 4),
(4, 'David Wilson', 'Engineering', 80000, 6),
(5, 'Eve Davis', 'HR', 47000, 2);

-- Select all columns from the employees_demo table
SELECT * FROM employees_demo;

-- Select specific columns
SELECT name, department FROM employees_demo;

-- Filter rows using WHERE
SELECT * FROM employees_demo WHERE department = 'HR';

-- Filter with multiple conditions (AND)
SELECT * FROM employees_demo WHERE salary > 50000 AND department = 'Engineering';

-- Filter using OR
SELECT * FROM employees_demo WHERE department = 'HR' OR department = 'Marketing';

-- Use LIKE to find names containing 'John'
SELECT * FROM employees_demo WHERE name LIKE '%John%';

-- Use BETWEEN to filter salary range
SELECT * FROM employees_demo WHERE salary BETWEEN 40000 AND 70000;

-- Sort results by salary in ascending order
SELECT * FROM employees_demo ORDER BY salary ASC;

-- Sort results by experience in descending order
SELECT * FROM employees_demo ORDER BY experience DESC;

-- Limit the number of results
SELECT * FROM employees_demo LIMIT 5;

-- Use aliasing for columns
SELECT name AS Employee_Name, salary AS Monthly_Salary FROM employees_demo;

-- Use DISTINCT to find unique departments
SELECT DISTINCT department FROM employees_demo;

-- Compare value using IN
SELECT * FROM employees_demo WHERE department IN ('HR', 'Marketing');

-- Show difference between = and IN
-- = checks for a single value
SELECT * FROM employees_demo WHERE department = 'HR';

-- IN checks for multiple possible matches
SELECT * FROM employees_demo WHERE department IN ('HR', 'Engineering');

-- What is the default sort order? (Ascending)
SELECT * FROM employees_demo ORDER BY salary;

-- Apply multiple ORDER BY columns
SELECT * FROM employees_demo ORDER BY department ASC, salary DESC;