-- CTEs

WITH CTE_Example AS
(
SELECT gender, AVG(salary) AS avg_sal, MAX(salary) AS max_sal, MIN(salary) AS min_sal, COUNT(salary) AS count_sal
FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender 
)
SELECT AVG(avg_sal)
FROM CTE_Example
;

WITH CTE_Example (Gender, Avg_Sal, Max_Sal, Min_Sal, Count_Sal) AS
(
SELECT gender, AVG(salary) , MAX(salary) , MIN(salary) , COUNT(salary) 
FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender 
)
SELECT *
FROM CTE_Example
;

SELECT AVG(avg_sal)
FROM (SELECT gender, AVG(salary) AS avg_sal, MAX(salary) AS max_sal, MIN(salary) AS min_sal, COUNT(salary) AS count_sal
FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender 
) AS example_subquery
;

WITH CTE_Example AS
(
SELECT employee_id, gender, birth_date
FROM employee_demographics
WHERE birth_date > '1985-01-01'
),
CTE_Example2 AS
( 
SELECT employee_id, salary
FROM employee_salary
WHERE salary > 50000
)
SELECT *
FROM CTE_Example
JOIN CTE_Example2
	ON CTE_Example.employee_id = CTE_Example2.employee_id
;


-- Temporary Table

CREATE TEMPORARY TABLE temp_table
(
First_Name varchar(50),
last_name VARCHAR(50),
Favourite_Movie VARCHAR(100)
);

SELECT *
FROM temp_table;

INSERT INTO temp_table
VALUEs('Oshoke', 'Ilegogie', 'Game Of Thrones');

SELECT *
FROM temp_table;


SELECT *
FROM employee_salary;

CREATE TEMPORARY TABLE Salary_0ver_50k
SELECT *
FROM employee_salary
WHERE Salary >= 50000;

SELECT *
FROM Salary_0ver_50k;





