SELECT UPPER(FIRST_NAME) AS FIRST_NAME											-- 1. Write SQL query to display FIRST_NAME with alias WORKER_NAME
FROM worker;

SELECT DISTINCT(DEPARTMENT)														-- 2. Write SQL Query to Display Unique DEPARTMENT Values from the Worker Table.
FROM worker;

SELECT SUBSTRING(FIRST_NAME, 1,3) AS FIRST_3_CHARS								-- 3. Write SQL Query to Display the First 3 Chars of FIRST_NAME from the Worker Table.
FROM worker;

SELECT 																			-- 4. Write SQL Query to Find the Position of Alphabet ‘a’ in the FIRST_NAME Column.
	FIRST_NAME,
    LOCATE('a', FIRST_NAME) AS POSITON_OF_A
FROM worker;

SELECT RTRIM(FIRST_NAME)														-- 5. Write SQL Query to Fetch FIRST_NAME from the Worker Table With No White Spaces on the Right.
FROM worker;

SELECT LTRIM(DEPARTMENT) AS DEPARTMENT											-- 6. Write SQL Query to List DEPARTMENT from the Worker Table With No White Spaces on the Left.
FROM worker;

SELECT DISTINCT(DEPARTMENT), LENGTH(DEPARTMENT) AS LENGTH						-- 7. Write SQL Query to Display Unique DEPARTMENT Values and Their Lengths from the Worker Table.
FROM worker;

SELECT REPLACE(FIRST_NAME, 'a', 'A')											-- 8. Write SQL Query to Replace ‘a’ with ‘A’ in FIRST_NAME from the Worker Table.
FROM worker;

SELECT CONCAT(FIRST_NAME, ' ', LAST_NAME)AS COMPLETE_NAME						-- 9.  Write SQL Query to Combine FIRST_NAME and LAST_NAME into COMPLETE_NAME.
FROM worker;

SELECT FIRST_NAME, DEPARTMENT													-- 10. Write SQL Query to Print Worker Details Ordered by FIRST_NAME Ascending and DEPARTMENT Descending.
FROM worker
ORDER BY FIRST_NAME ASC, DEPARTMENT DESC;

SELECT*																			-- 11. Write SQL Query to Print Worker Details with First Names “Vipul” and “Satish”.
FROM worker 
WHERE FIRST_NAME IN ("Vipul", "Satish");

SELECT*																			-- 12. Write SQL Query to Print Worker Details Excluding First Names (“Vipul” and “Satish”).
FROM worker
WHERE FIRST_NAME NOT IN ("Vipul", "Satish");

SELECT *																		-- 13. Write SQL Query to Print Worker Details with DEPARTMENT Name as “Admin”.
FROM worker
WHERE DEPARTMENT LIKE '%Admin%';

SELECT*																			-- 14. Write SQL Query to Print Worker Details Whose FIRST_NAME Contains ‘a’.
FROM worker 
WHERE FIRST_NAME LIKE '%a%';

SELECT*																			-- 15. Write a SQL Query to List Workek Info Whose FIRST_NAME Ends with 'a'. 
FROM worker
WHERE FIRST_NAME LIKE '%a';

SELECT* 																		-- 16. Write SQL Query to fetch workers whose FIRST_NAME ends with 'h' and has 6 letters. 
FROM worker
WHERE FIRST_NAME LIKE '%h' AND
LENGTH(FIRST_NAME) = 6;


SELECT*																			-- 17. Write a SQL query to show worker info whose salary is between 100000 & 500000. 
FROM worker 
WHERE SALARY BETWEEN 100000 AND 500000;

SELECT*																			-- 18. Write SQL Query to display workers who joined in feb 2021. 
FROM worker
WHERE JOINING_DATE >= '2021-02-01'
AND JOINING_DATE < '2021=02-28';

SELECT COUNT(*) AS EMPLOYEE_COUNT												-- 19. Writer SQL Query to print employee count in 'Admin' department. 
WHERE DEPARTMENT = 'Admin';


SELECT FIRST_NAME, SALARY														-- 20. Write SQL Query to fetch worker names with salaries >= 50000 and <= 100000. 
FROM worker
WHERE SALARY >= 50000
AND SALARY <= 100000;













