-- Write SQL Query to determine the nth (say n=5) highest salary. 


SELECT DISTINCT SALARY																-- first way
FROM worker
ORDER BY SALARY DESC
LIMIT 4, 1;


SELECT*																				-- second way
FROM worker
WHERE SALARY =(
	SELECT DISTINCT SALARY
    FROM worker
    ORDER BY SALARY DESC
    LIMIT 4, 1
);




SELECT *																		-- third way
FROM (
    SELECT *,
           ROW_NUMBER() OVER (ORDER BY SALARY DESC) AS rn
    FROM Worker
) AS ranked_workers
WHERE rn = 5;


SELECT DISTINCT w1.SALARY
FROM worker w1
WHERE 4 = (
	SELECT COUNT(DISTINCT w2.SALARY)
    FROM worker w2
    WHERE w2.SALARY > w1.SALARY
);


SELECT DISTINCT * 														-- 35. Write SQL Query to fetch the list of employees with same salary. 
FROM worker
WHERE SALARY IN (
	SELECT SALARY
    FROM worker
    GROUP BY SALARY
    HAVING COUNT(*) > 1
);


SELECT*																	-- 36. Write SQL Query to list the employee with second highest salary. 																	
FROM worker
WHERE SALARY =(
	SELECT DISTINCT SALARY
    FROM worker
    ORDER BY SALARY DESC
    LIMIT 1, 1
);


SELECT * 																-- 37. Write SQL Query to display one row twice in the results from a table. 
FROM worker
WHERE WORKER_ID = 1

UNION ALL

SELECT *
FROM worker
WHERE WORKER_ID = 1;


SELECT *																			-- 39. Write SQL Query to fetch the first 50% of records from a table. 
FROM (
	SELECT*,
		ROW_NUMBER() OVER (ORDER BY WORKER_ID ASC) AS rn
	FROM worker
)
 AS workers_number
WHERE rn <= 4;


SELECT * 																				-- (i) from this query we get number when given row is in consecutive order like 1, 2, 3, 4, If Ids wehr 2, 5, 10, 3, it would not fetch half records
FROM worker 
WHERE WORKER_ID <= (
	SELECT COUNT(WORKER_ID)/2 
    FROM worker
);


SELECT CEIL(COUNT(*) /2)																-- (ii) this is used in when we need 50% number and given ids have odd number so we use CEIL() to round down and FLOOR() to round up
FROM worker;


	SELECT *
FROM worker
WHERE DEPARTMENT IN (
	SELECT DEPARTMENT
    FROM worker
    GROUP BY DEPARTMENT
    HAVING COUNT(*) < 5
);
    
    
SELECT DEPARTMENT, COUNT(*)																-- 40. Write SQL Query to fetch departments with less than five people in them. 
FROM worker
GROUP BY DEPARTMENT
HAVING COUNT(*) < 5;


SELECT DEPARTMENT, COUNT(*)																-- 41. Write SQL Query to show all departments with the number of people in there. 
FROM worker
GROUP BY DEPARTMENT;


SELECT *																				-- 42. Write SQL Query to show last record from a table. 
FROM worker
ORDER BY WORKER_ID DESC
LIMIT 1;

SELECT * 																				-- 43. Write SQL Query to fetch the first row of a table
FROM worker
ORDER BY WORKER_ID ASC
LIMIT 1;

SELECT *																				-- (ii) given hint 
FROM Worker
WHERE WORKER_ID = (
    SELECT MIN(WORKER_ID)
    FROM Worker
);

SELECT *																				-- 44. Write SQL Query to fetch the last five records from a table. 										
FROM worker
ORDER BY WORKER_ID DESC
LIMIT 5;


SELECT DEPARTMENT, MAX(SALARY)															-- 45. Write SQL Query to show employees with highest salary in each department. 
FROM worker
GROUP BY DEPARTMENT;

SELECT DISTINCT SALARY																	-- 46. Write SQL Query to fetch top three max salaries from a table. 
FROM worker
ORDER BY SALARY DESC
LIMIT 3;

SELECT DISTINCT SALARY																	-- 47. Write SQL Query to fetch top three minimum salaries from a table. 
FROM worker
ORDER BY SALARY ASC
LIMIT 3;


SELECT DISTINCT SALARY 																		-- 48. Write SQL Query to fetch the nth max salaries fromo a table. 
FROM worker
ORDER BY SALARY DESC
LIMIT 2, 1;



SELECT * 																					-- 50. Write SQL Query to fetch workers with the highest salary. 
FROM worker
WHERE SALARY = (
	SELECT MAX(SALARY)
    FROM worker
);


SELECT *																						-- it gave all worker from highest to lowest. 
FROM worker
ORDER BY SALARY DESC;


































