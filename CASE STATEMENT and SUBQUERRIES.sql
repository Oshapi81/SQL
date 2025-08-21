-- CASA STATEMENT

SELECT first_name,
last_name,
age,
CASE
	WHEN age <= 30 THEN 'young'
    WHEN age BETWEEN 31 and 49 THEN 'Old'
    WHEN age >= 50 THEN  "on death's door"
End AS sge_bracket
FROM employee_demographics
;


-- Pay Increase and Bonus
-- < 50000 = 5%
-- > 50000 = 7%
-- FINANCE = 10%

SELECT first_name, last_name, salary,
CASE
	WHEN salary < 50000 THEN salary * 1.05
    WHEN salary > 50000 THEN salary * 1.07
END AS New_Salary,
CASE
	WHEN  dept_id = 6 THEN salary * .10
END AS Bonus
FROM employee_salary
;

SELECT *
FROM employee_salary;
SELECT *
FROM parks_departments;


-- Subquries 

SELECT *
FROM employee_demographics;

SELECT *
FROM employee_salary;

SELECT *
FROM parks_departments;

SELECT *
FROM employee_demographics
WHERE employee_id IN
					(SELECT employee_id
						FROM employee_salary
							WHERE  dept_id = 1)
;


SELECT first_name, salary, 
	(SELECT AVG(salary)
		FROM employee_salary)
FROM employee_salary;

SELECT gender, AVG(age), MAX(age), MIN(age), COUNT(age)
FROM employee_demographics
GROUP BY gender 
;

SELECT gender, AVG(`MAX(age)`)
From
(SELECT gender, AVG(age), MAX(age), MIN(age), COUNT(age)
FROM employee_demographics
GROUP BY gender) AS Agg_table
GROUP BY gender
;

SELECT AVG(max_age)
From
(SELECT gender, 
AVG(age) AS avg_age, 
MAX(age) AS max_age, 
MIN(age) min_age, 
COUNT(age)
FROM employee_demographics
GROUP BY gender) AS Agg_table
;













