
-- Sử dụng lại CSDL ss6 để thực hành lại bài này 
USE ss6;

-- Tạo bảng employees
CREATE TABLE IF NOT EXISTS employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY, 
    full_name VARCHAR(100) NOT NULL,            
    position VARCHAR(50) NOT NULL,              
    salary DECIMAL(10, 2) NOT NULL,             
    hire_date DATE NOT NULL,                    
    department VARCHAR(50) NOT NULL            
);

-- Thêm bản ghi vào employees
INSERT INTO employees (full_name, position, salary, hire_date, department)
VALUES
('Nguyen Van An', 'Software Engineer', 15000000.00, '2022-05-01', 'IT'),
('Tran Thi Bich', 'HR Specialist', 12000000.00, '2021-03-15', 'Human Resources'),
('Le Van Cuong', 'Sales Manager', 18000000.00, '2020-11-20', 'Sales'),
('Pham Minh Hoang', 'Marketing Specialist', 14000000.00, '2023-01-10', 'Marketing'),
('Do Thi Ha', 'Accountant', 13000000.00, '2021-07-25', 'Finance'),
('Hoang Quang Huy', 'Project Manager', 20000000.00, '2019-06-05', 'IT');


--- Tìm nhân viên có mức lương cao hơn mức lương trung bình
SELECT
    full_name,
    position,
    salary
FROM
    employees
WHERE
    salary > (SELECT AVG(salary) FROM employees);
    
---  Tìm phòng ban có từ 2 nhân viên trở lên
SELECT
    full_name,
    department
FROM
    employees
WHERE
    department IN (
        SELECT
            department
        FROM
            employees
        GROUP BY
            department
        HAVING
            COUNT(employee_id) >= 2
    );

--- Tìm nhân viên có mức lương cao nhất trong từng phòng ban
SELECT
    e.full_name,
    e.department,
    e.salary
FROM
    employees AS e
INNER JOIN
    (SELECT department, MAX(salary) AS max_salary FROM employees GROUP BY department) AS sub
ON
    e.department = sub.department AND e.salary = sub.max_salary;

--- Tìm nhân viên được tuyển dụng sớm nhất trong từng phòng ban
SELECT
    e.full_name,
    e.department,
    e.hire_date
FROM
    employees AS e
INNER JOIN
    (SELECT department, MIN(hire_date) AS min_hire_date FROM employees GROUP BY department) AS sub
ON
    e.department = sub.department AND e.hire_date = sub.min_hire_date;
