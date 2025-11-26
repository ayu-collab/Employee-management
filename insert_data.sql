INSERT INTO department (name, manager_id) VALUES
('HR', NULL),
('Engineering', NULL),
('Sales', NULL);

SELECT * FROM department;

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'employee';


-- Insert employees
INSERT INTO employee (first_name, last_name, email, department_id, hire_date)
VALUES
    ('Aayush', 'Shah', 'aayush@company.com', 2, '2022-01-15'),
    ('Garima', 'Devkota', 'garima@company.com', 1, '2023-05-10'),
    ('Ravi', 'Shrestha', 'ravi@company.com', 3, '2021-11-20');

-- Verify employees
SELECT * FROM employee;

-- Insert salary history
INSERT INTO salary_history (employee_id, effective_date, salary_amount)
VALUES
    (1, '2023-01-15', 80000),
    (2, '2023-05-10', 60000),
    (3, '2021-11-20', 75000);

-- Verify salary
SELECT * FROM salary_history;

-- Insert attendance
INSERT INTO attendance (employee_id, attendance_date, status)
VALUES
    (1, '2025-11-20', 'Present'),
    (2, '2025-11-20', 'Absent'),
    (3, '2025-11-20', 'Present'),
    (1, '2025-11-21', 'Present'),
    (2, '2025-11-21', 'Present'),
    (3, '2025-11-21', 'Present');

-- Verify attendance
SELECT * FROM attendance;


-- Insert performance reviews
INSERT INTO performance_review (employee_id, review_date, score, comments)
VALUES
    (1, DATE '2025-06-30', 9, 'Excellent work ethic'),
    (2, DATE '2025-06-30', 8, 'Good performance'),
    (3, DATE '2025-06-30', 7, 'Satisfactory');