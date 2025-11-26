--List all employees with department name
SELECT 
    e.id AS employee_id,
    e.first_name || ' ' || e.last_name AS full_name,
    e.email,
    d.name AS department_name
FROM employee e
JOIN department d ON e.department_id = d.id;

--Average salary per department
SELECT 
    d.name AS department_name,
    ROUND(AVG(s.salary_amount), 2) AS average_salary
FROM employee e
JOIN department d ON e.department_id = d.id
JOIN salary_history s ON e.id = s.employee_id
GROUP BY d.name;

--Attendance summary for each employee
SELECT 
    e.first_name || ' ' || e.last_name AS full_name,
    SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) AS days_present,
    SUM(CASE WHEN a.status = 'Absent' THEN 1 ELSE 0 END) AS days_absent,
    SUM(CASE WHEN a.status = 'Leave' THEN 1 ELSE 0 END) AS days_leave
FROM employee e
JOIN attendance a ON e.id = a.employee_id
GROUP BY e.id;

--Performance review scores with employee and department
SELECT 
    e.first_name || ' ' || e.last_name AS full_name,
    d.name AS department_name,
    p.score,
    p.comments
FROM performance_review p
JOIN employee e ON p.employee_id = e.id
JOIN department d ON e.department_id = d.id;

--Top performing employees (score ≥ 8)
SELECT 
    e.first_name || ' ' || e.last_name AS full_name,
    d.name AS department_name,
    p.score
FROM performance_review p
JOIN employee e ON p.employee_id = e.id
JOIN department d ON e.department_id = d.id
WHERE p.score >= 8
ORDER BY p.score DESC;


