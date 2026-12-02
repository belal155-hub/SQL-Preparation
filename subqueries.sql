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