SELECT DEPARTMENT, COUNT(*)															-- 25. Write SQL Query to fetch duplicate records with matching data in specific field of a table. 
FROM worker
GROUP BY DEPARTMENT
HAVING COUNT(*) > 1;

SELECT*																				-- 25 (II)
FROM worker
WHERE FIRST_NAME IN (
	SELECT FIRST_NAME
    FROM worker
    GROUP BY FIRST_NAME
    HAVING COUNT(*) > 1
);

SELECT FIRST_NAME, COUNT(*)															-- 25 (III)
FROM worker
GROUP BY FIRST_NAME
HAVING COUNT(*) >1;

SELECT*																				-- 26. Write SQL Query to show only odd rows from a table. 
FROM worker
WHERE WORKER_ID % 2 = 1;


SELECT* 																			-- 27. Write SQL Query to show only even rows from a table. 
FROM worker
WHERE WORKER_ID % 2 = 0;

CREATE TABLE worker_copy AS															-- 28. Write SQL Query to clone a new table from another table. 
SELECT * FROM worker;

SELECT NOW();																		-- 31. Write SQL Query to show the current date and time. 
SELECT CURTIME();																	-- (I) Its shows current time.
SELECT CURDATE();																	-- (II) Its shows current date. 

SELECT* 																			-- 32. Write SQL Query to show the top n (say 10) records of a table. 
FROM worker	
LIMIT 10;


SELECT DEPARTMENT,																	-- 49. Write SQL Query to fetch department and their total salaries. 
	AVG(SALARY) AS AVERAGE_SALARY
FROM worker
GROUP BY DEPARTMENT;






















