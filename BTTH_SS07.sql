CREATE DATABASE company_management;
USE company_management;

CREATE TABLE departments (
    dept_id INT AUTO_INCREMENT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    salary DECIMAL(10,2),
    dept_id INT,
    hire_date DATE,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

INSERT INTO departments (dept_name, location) VALUES
('IT', 'Hanoi'),
('Sales', 'Ho Chi Minh'),
('HR', 'Da Nang'),
('Marketing', 'Hanoi'),
('Finance', 'Ho Chi Minh');

INSERT INTO employees (first_name, last_name, salary, dept_id, hire_date) VALUES
('Anh', 'Nguyen', 1500.00, 1, '2023-01-10'),
('Binh', 'Le', 2500.00, 1, '2022-05-15'),
('Chi', 'Tran', 1200.00, 2, '2024-02-20'),
('Dung', 'Pham', 3000.00, 2, '2021-11-05'),
('Giang', 'Vu', 1800.00, 3, '2023-08-12'),
('Hoang', 'Do', 2200.00, NULL, '2024-01-01'),
('Huong', 'Ly', 2100.00, 4, '2023-03-15'),
('Khanh', 'Ngo', 1700.00, 4, '2022-12-01'),
('Lan', 'Mai', 2800.00, 1, '2021-06-20'),
('Minh', 'Phan', 1400.00, 5, '2024-04-10');

SELECT  first_name, last_name, salary
FROM employees
ORDER BY salary DESC;

select concat(e.first_name, ' ', e.last_name) as full_name, d.dept_name
from employees e
inner join departments d
on e.dept_id = d.dept_id;

select concat(e.first_name, ' ', e.last_name) as full_name, d.dept_name
from employees e
left join departments d
on e.dept_id = d.dept_id;

SELECT *
FROM employees
WHERE dept_id IN (
    SELECT dept_id
    FROM departments
    WHERE location = 'Hanoi'
);

SELECT first_name, last_name, salary
FROM employees
WHERE salary > (
    SELECT AVG(salary) FROM employees
);

SELECT e.first_name, e.last_name, e.salary, e.dept_id
FROM employees e
WHERE e.salary > (
    SELECT AVG(salary) AS avg_salary
    FROM employees
    WHERE dept_id = e.dept_id
);


