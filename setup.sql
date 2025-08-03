-- Create DEPARTMENTS table
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

-- Create EMPLOYEES table
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    hire_date DATE,
    salary DECIMAL(10, 2),
    department_id INT
);

-- Create PROJECTS table
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE
);

-- Create EMPLOYEE_PROJECTS table
CREATE TABLE employee_projects (
    employee_id INT,
    project_id INT,
    assigned_date DATE,
    PRIMARY KEY (employee_id, project_id)
);

-- Insert data into DEPARTMENTS
INSERT INTO departments (department_id, department_name) VALUES
(1, 'Human Resources'),
(2, 'Finance'),
(3, 'Information Technology'),
(4, 'Marketing'),
(5, 'Legal'),
(6, 'Operations'),
(7, 'Customer Service'),
(8, 'Sales'),
(9, 'Research and Development'),
(10, 'Procurement');

-- Insert original employee data into EMPLOYEES (corrected typo: 'malzemeleri' to 1)
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id) VALUES
(101, 'Alice', 'Johnson', 'alice.johnson@company.com', '2015-03-15', 4500.00, 1),
(102, 'Bob', 'Smith', 'bob.smith@company.com', '2018-06-23', 5200.00, 3),
(103, 'Carol', 'Adams', 'carol.adams@company.com', '2012-09-10', 6700.00, 2),
(104, 'David', 'Lee', 'david.lee@company.com', '2020-01-05', 3800.00, 4),
(105, 'Eve', 'Martins', 'eve.martins@company.com', '2019-12-11', 4000.00, 5),
(106, 'Frank', 'Green', 'frank.green@company.com', '2017-07-08', 6000.00, 8),
(107, 'Grace', 'Brown', 'grace.brown@company.com', '2014-11-02', 4000.00, 5),
(108, 'Hank', 'Wilson', 'hank.wilson@company.com', '2013-02-17', 3100.00, 6),
(109, 'Ivy', 'Clark', 'ivy.clark@company.com', '2021-08-30', 2700.00, 9),
(110, 'Jake', 'White', 'jake.white@company.com', '2022-05-19', 3600.00, 7);

-- Insert data into PROJECTS
INSERT INTO projects (project_id, project_name, start_date, end_date) VALUES
(201, 'HR Revamp', '2023-01-01', '2023-12-31'),
(202, 'Finance Automation', '2022-05-15', '2023-04-30'),
(203, 'IT Infrastructure Upgrade', '2024-01-01', NULL),
(204, 'Marketing Blitz 2025', '2025-02-01', '2025-06-30'),
(205, 'Legal Compliance', '2023-07-10', '2024-01-10'),
(206, 'Customer Portal', '2021-11-01', '2022-10-31'),
(207, 'Sales Booster', '2022-04-01', '2023-03-31'),
(208, 'R&D Pilot', '2025-01-01', NULL),
(209, 'Procurement Tracker', '2024-03-15', '2024-11-15'),
(210, 'Operations Streamline', '2022-09-01', '2023-09-01');

-- Insert data into EMPLOYEE_PROJECTS
INSERT INTO employee_projects (employee_id, project_id, assigned_date) VALUES
(101, 201, '2023-01-10'),
(102, 203, '2024-01-05'),
(103, 202, '2022-05-20'),
(104, 204, '2025-02-10'),
(105, 203, '2024-01-07'),
(106, 207, '2022-04-15'),
(107, 205, '2023-07-15'),
(108, 210, '2022-09-10'),
(109, 208, '2025-01-10'),
(110, 206, '2021-11-05');