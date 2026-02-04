SELECT * 
FROM employee_demographics;

SELECT * 
FROM employee_salary;


SELECT *
FROM employee_demographics demo
JOIN employee_salary sal
ON demo.employee_id = sal.employee_id 
;


SELECT *
FROM employee_demographics demo
RIGHT JOIN employee_salary sal
ON demo.employee_id = sal.employee_id 
;

SELECT *
FROM employee_demographics demo
JOIN employee_salary sal
ON demo.employee_id = sal.employee_id 
WHERE demo.first_name LIKE '%a%' ;

SELECT *
FROM employee_demographics demo
JOIN employee_salary sal
ON demo.employee_id = sal.employee_id 
WHERE demo.first_name LIKE '%a%' 
	AND demo.age > 30
;



SELECT first_name, occupation, AVG(salary) avg_salary
FROM employee_salary
GROUP BY first_name, occupation
ORDER BY avg_salary
;


SELECT first_name, occupation, AVG(salary) avg_salary
FROM employee_salary
GROUP BY first_name, occupation
HAVING avg_salary > 50000
;

SELECT first_name, last_name, CONCAT (first_name, ' ', last_name)
FROM employee_salary;


SELECT first_name, last_name, 'old lady'AS label
FROM employee_demographics
WHERE age > 30 AND gender = 'female' 
UNION ALL
SELECT first_name, last_name, 'young' AS label
FROM employee_demographics
WHERE age < 30 AND gender ='male' OR 'female'
UNION ALL
SELECT first_name, last_name, 'old man' AS label
FROM employee_demographics
WHERE age > 60 AND gender = 'male';



SELECT first_name, last_name, 'old lady'AS label
FROM employee_demographics
WHERE age > 30 AND gender = 'female' 
UNION ALL
SELECT first_name, last_name, 'old man' AS label
FROM employee_demographics
WHERE age > 30 AND gender ='male'
UNION ALL
SELECT first_name, last_name, 'highly paid' AS label
FROM employee_salary
WHERE salary > 50000;

SELECT first_name, last_name, salary,
CASE
	WHEN salary < 50000 THEN salary * 1.02
	WHEN salary > 50000 THEN salary * 1.05
END AS New_Salary,
CASE 
	WHEN dept_id = 6 THEN salary * .10
END AS bonus
FROM employee_salary;


SELECT *
FROM employee_demographics
WHERE employee_id IN 
			( SELECT employee_id
				FROM employee_salary
                WHERE dept_id = 1)
;


SELECT AVG(max_age)
FROM 
	(SELECT gender,
    AVG(age) AS avg_age,
    MAX(age) AS max_age,
    MIN(age) AS min_age,
    COUNT(age)
	FROM employee_demographics
	GROUP BY gender) AS Agg_table
;


SELECT dem.first_name, dem.last_name, gender,
AVG(salary)OVER(PARTITION BY gender) AS Avg_sal
FROM employee_demographics AS dem
JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id ;



SELECT dem.first_name, dem.last_name, gender, salary,
SUM(salary)OVER(PARTITION BY gender ORDER BY dem.employee_id) AS Rolling_salary
FROM employee_demographics AS dem
JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id ;
    
    
    
SELECT dem.employee_id, dem.first_name, dem.last_name, gender, salary,
ROW_NUMBER() OVER(PARTITION BY gender ORDER BY salary DESC)
FROM employee_demographics AS dem
JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id ;
    
    
SELECT dem.employee_id, dem.first_name, dem.last_name, gender, salary,
ROW_NUMBER() OVER(PARTITION BY gender ORDER BY salary DESC) AS row_num,
RANK() OVER(PARTITION BY gender ORDER BY salary DESC) AS rank_num
FROM employee_demographics AS dem
JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id ;
    
    
SELECT dem.employee_id, dem.first_name, dem.last_name, gender, salary,
ROW_NUMBER() OVER(PARTITION BY gender ORDER BY salary DESC) AS row_num,
RANK() OVER(PARTITION BY gender ORDER BY salary DESC) AS rank_num,
DENSE_RANK() OVER(PARTITION BY gender ORDER BY salary DESC) AS dense_rank_num
FROM employee_demographics AS dem
JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id ;
    
    -- ADVANCE SQL
WITH MINE AS  
(
SELECT gender,
 AVG(salary) avg_salary,
 MAX(salary) max_salary,
 MIN(salary) min_salary,
 COUNT(salary) count_salary
 FROM employee_demographics dem
 JOIN employee_salary sal
 ON dem.employee_id = sal.employee_id
 GROUP BY gender
 )
SELECT *
FROM MINE 
;




WITH MINE AS  
(
SELECT employee_id, gender, birth_date
 FROM employee_demographics 
WHERE birth_date > '1983-01-01'
 ),
YOURS AS 
(
SELECT employee_id, salary
FROM employee_salary
WHERE salary > 50000
)
SELECT*
FROM MINE 
JOIN  YOURS
	ON MINE.employee_id = YOURS.employee_id
; 


CREATE TEMPORARY TABLE salary_over_50k
SELECT *
FROM employee_salary
WHERE salary >= 50000;


SELECT * 
FROM salary_over_50k;


CREATE PROCEDURE High_salaries()
SELECT *
FROM employee_salary 
WHERE salary >= 50000;

CALL High_salaries();

DELIMITER $$
CREATE PROCEDURE High_salaries2()
BEGIN
	SELECT *
	FROM employee_salary 
	WHERE salary >= 50000;
	SELECT *
	FROM employee_salary
	WHERE salary >= 10000; 
END $$ 
DELIMITER ;

CALL High_salaries2();



DELIMITER $$
CREATE PROCEDURE High_salaries4(identity INT)
BEGIN
	SELECT salary
	FROM employee_salary 
    WHERE employee_id = identity
	;
END $$ 
DELIMITER ;
CALL High_salaries4(6);

DELIMITER $$
CREATE TRIGGER addition 
	AFTER INSERT ON employee_salary
    FOR EACH ROW 
BEGIN
	INSERT INTO employee_demographics (employee_id, first_name, last_name)
    VALUES (NEW.employee_id, NEW.first_name, NEW.last_name);
END $$
 

SELECT * 
FROM employee_salary;

SELECT * 
FROM employee_demographics;


INSERT INTO employee_salary (employee_id, first_name, last_name, occupation, salary, dept_id)
VALUES(13, 'Obio', 'James', 'Content Creation', 100000, NULL);


 DELIMITER $$
 CREATE EVENT retirees
 ON SCHEDULE EVERY  60 SECOND
 DO
 BEGIN
	DELETE 
    FROM employee_demographics
    WHERE age >= 60;
 END $$
DELIMITER ; 

SELECT * 
FROM employee_demographics;

SHOW VARIABLES LIKE 'event%';