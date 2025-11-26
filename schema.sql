CREATE TABLE department (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    manager_id INT
);

CREATE TABLE employee (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INT REFERENCES department(id)
);

CREATE TABLE salary_history (
    id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employee(id),
    effective_date DATE NOT NULL,
    salary_amount NUMERIC(10,2) NOT NULL
);

CREATE TABLE attendance (
    id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employee(id),
    attendance_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL
);

CREATE TABLE performance_review (
    id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employee(id),
    review_date DATE NOT NULL,
    score NUMERIC(3,1) NOT NULL,
    comments TEXT
);
