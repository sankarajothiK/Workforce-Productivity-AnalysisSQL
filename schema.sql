Create database Workforce_Productivity;
use Workforce_Productivity;
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    role VARCHAR(30),
    joining_date DATE
);
CREATE TABLE work_logs (
    log_id INT PRIMARY KEY,
    emp_id INT,
    work_date DATE,
    login_time TIME,
    logout_time TIME,
    break_minutes INT,
    tasks_completed INT,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);
CREATE TABLE performance_scores (
    emp_id INT,
    month_year VARCHAR(7),
    productivity_score INT,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);