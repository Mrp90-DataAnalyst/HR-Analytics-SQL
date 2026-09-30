-- Exercise 1.4: Combining SELECT, JOIN AND AGGREGATION
-- Skill: Multi-table queries, calculated fields  
-- Business Context: Build a payroll expense report by department and role.

-- 1.4.1: Department expense report with employee count and avg salary
SELECT * FROM departments_sample;
SELECT * FROM employees_sample;
SELECT 
	d.department_id,
    d.department_name,
    COUNT(DISTINCT e.employee_id) AS Active_Emp,
    ROUND(AVG(e.salary),2) AS Avg_Salary,
    ROUND(SUM(e.salary),2) AS Tot_Payroll,
    d.budget,
    ROUND(d.budget - SUM(e.salary), 2) AS Budget_Remaining,
    CASE -- this is to give an analysis value whether the total payroll is within the budget or not
		WHEN d.budget - COALESCE(SUM(e.salary), 0) >=0 THEN 'Within Budget'
        ELSE 'Over Budget'
	END AS Budget_Status
FROM departments_sample d
LEFT JOIN employees_sample e ON e.department = d.department_name and e.status = 'Active'
WHERE status = 'Active'
GROUP BY d.department_name, d.department_id, d.budget
ORDER BY Tot_Payroll DESC;

 -- 1.4.2: Manager effectiveness - show each manager and their team size + cost
 SELECT * FROM employees_sample;
 SELECT * FROM departments_sample;
 SELECT
	COALESCE(CONCAT(m.first_name, ' ', m.last_name), 'Unassigned') AS manager_name,
    m.department,
    COUNT(e.employee_id) AS Direct_reports,
    ROUND(AVG(e.salary), 2) AS Avg_DR_Salary,
    ROUND(SUM(e.salary), 2) AS Team_Payroll
FROM employees_sample e
LEFT JOIN employees_sample m ON e.manager_id = m.employee_id
WHERE e.status = 'Active'
GROUP BY e.manager_id, m.first_name, m.last_name, m.department
ORDER BY Team_Payroll DESC;

    