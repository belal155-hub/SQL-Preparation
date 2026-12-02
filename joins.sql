SELECT w.FIRST_NAME, t.WORKER_TITLE															-- 24. Write SQL Query to print details who are also managers. 
FROM worker w
JOIN title t 
ON w.WORKER_ID = t.WORKER_REF_ID
WHERE t.WORKER_TITLE = 'Manager';

SELECT w.WORKER_ID, w.FIRST_NAME																-- 29. Write SQL Query to display intesecting records of two tables. 
FROM worker w 
JOIN worker_copy t 
ON w.WORKER_ID = t.WORKER_ID;



SELECT t.WORKER_ID, t.FIRST_NAME													 		-- 30. Write SQL Query to show records from table that are not present in another table. 
FROM worker_copy t 
LEFT JOIN worker w 
ON t.WORKER_ID = w.WORKER_ID
WHERE w.WORKER_ID IS NULL;

SELECT w.*																				-- 30. Second way to write 30th question solution
FROM Worker w
LEFT JOIN Worker_Copy t
ON w.WORKER_ID = t.WORKER_ID
WHERE t.WORKER_ID IS NULL;


SELECT w.WORKER_ID, w.FIRST_NAME													-- 38. Write SQL Query to fetch intesecting records of two tables. 
FROM worker w 
INNER JOIN worker_copy t 
ON w.WORKER_ID = t.WORKER_ID;
