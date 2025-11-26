# Employee Management SQL Project

## Overview
This project demonstrates the creation and management of a small **employee management database** using **PostgreSQL (Neon)**.  
It covers **database design, data insertion, and analytical SQL queries** to generate insights on employee performance, salary, and attendance.

---

## Database Structure

### Tables

1. **Department**
   - `id` (Primary Key)  
   - `name` (Department Name)  
   - `manager_id` (Nullable)

2. **Employee**
   - `id` (Primary Key)  
   - `first_name`  
   - `last_name`  
   - `email` (Unique)  
   - `department_id` (Foreign Key)  
   - `hire_date`

3. **Salary History**
   - `id` (Primary Key)  
   - `employee_id` (Foreign Key)  
   - `salary_amount`  
   - `effective_date`

4. **Attendance**
   - `id` (Primary Key)  
   - `employee_id` (Foreign Key)  
   - `attendance_date`  
   - `status` (Present / Absent / Leave)

5. **Performance Review**
   - `id` (Primary Key)  
   - `employee_id` (Foreign Key)  
   - `review_date`  
   - `score`  
   - `comments`

---

## Sample Data
- 3 Departments: HR, Engineering, Sales  
- 3 Employees with assigned departments  
- Salary history for each employee  
- Attendance records for multiple days  
- Performance reviews with scores and comments

---

## SQL Queries / Insights
The project demonstrates the following SQL operations:

1. **Employee list with department name**  
2. **Average salary per department**  
3. **Attendance summary for each employee**  
4. **Performance review scores with employee and department**  
5. **Top performing employees (score ≥ 8)**  

These queries use **joins, aggregations, and conditional statements** to generate meaningful insights.

---

## Tech Stack
- **Database:** PostgreSQL (Neon)  
- **SQL Client:** VS Code + SQLTools Extension  
- **Language:** SQL

---

## How to Run
1. Create tables by running `schema.sql`  
2. Insert sample data by running `insert.sql`  
3. Run analytical queries from `queries.sql` to view results  

---

## Outcome / Learning
- Learned to design **relational database schema**  
- Practiced **foreign key relationships and constraints**  
- Generated **business insights using SQL joins and aggregations**  

---

## Author
**Your Name:** Ayushma Devkota  
**Email:** devkotaaayushma08@gmail.com  
**GitHub:** [https://github.com/ayu-collab](https://github.com/ayu-collab)  
**LinkedIn:** [https://linkedin.com/in/ayushma-devkota-2b0922300](https://linkedin.com/in/ayushma-devkota-2b0922300)
