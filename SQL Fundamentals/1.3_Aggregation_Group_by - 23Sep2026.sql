-- EXERCISE 1.3 AGGREGATION AND GROUP BY

-- Business Context: Department and role-level salary analytics for budgeting

-- 1.3.1 Department Salary Summary
SELECT * FROM employees_sample;
SELECT
	e.department,
    COUNT(e.employee_id) as Headcount,
    MIN(e.salary) as Min_Salary,
    MAX(e.salary) as Max_Salary,
    ROUND(avg(e.salary), 2) as AVG_Sal,
    ROUND(sum(e.salary), 2) as Tot_Payroll
FROM employees_sample e
WHERE e.status = 'Active'
GROUP BY e.department
ORDER BY Tot_Payroll DESC;      

-- 1.3.2 Job Title Analysis - identify high-cost vs low cost roles
SELECT * FROM employees_sample
WHERE job_title = 'Senior Developer';
SELECT 
	job_title,
    COUNT(employee_id) as Emp_Count,
    ROUND(AVG(salary), 2) as Avg_Salary,
    ROUND(SUM(salary), 2) as Tot_Cost
FROM employees_sample
WHERE status = 'Active'
GROUP BY job_title
-- HAVING COUNT(employee_id) >= 2
ORDER BY Tot_Cost DESC;

-- 1.3.3 Salary by Hire year cohort
SELECT * FROM employees_sample;
SELECT 
	YEAR(hire_date) AS Hire_Year,
    COUNT(employee_id) AS Headcount,
    ROUND(AVG(salary), 2) AS Avg_Sal_byCohort
FROM employees_sample
WHERE status = 'Active'
GROUP BY Hire_Year
ORDER BY Hire_Year;

-- finding which employee has the Null year value
SELECT * FROM employees_sample
WHERE Hire_date IS NULL
	AND status = 'Active'; -- still shows zero rows this means that the hire date format is not Null but could not be read as a Date Format
    
SELECT employee_id, status, hire_date
FROM employees_sample
WHERE Hire_date IS NULL
	OR YEAR(hire_date) IS NULL
    OR hire_date = ''; -- found one employee with blank hire date

SELECT employee_id, hire_date,
		hire_date IS NULL AS is_null,
        hire_date = '' AS is_emptystr
FROM employees_sample
WHERE employee_id = 'E017'; -- this identified that the hire_date was blank from the beginning and not Null, solution is to get the actual hiring date from the personnel file and update the database accordingly
