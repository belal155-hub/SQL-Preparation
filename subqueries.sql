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
















