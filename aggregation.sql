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


SELECT WORKER_ID
FROM worker w 
JOIN worker_copy t 
ON w.WORKER_ID = t.WORKER_ID;