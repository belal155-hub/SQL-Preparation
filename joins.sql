SELECT w.FIRST_NAME, t.WORKER_TITLE													-- 24. Write SQL Query to print details who are also managers. 
FROM worker w
JOIN title t 
ON w.WORKER_ID = t.WORKER_REF_ID
WHERE t.WORKER_TITLE = 'Manager';

SELECT w.WORKER_ID																	-- 25. Write SQL Query to display intesecting records of two tables. 
FROM worker w 
JOIN worker_copy t 
ON w.WORKER_ID = t.WORKER_ID;

