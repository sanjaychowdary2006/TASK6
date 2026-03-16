CREATE DATABASE AuditLoggingSystem;
USE AuditLoggingSystem;

-- Main Table (Example: Employee Table)
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    department VARCHAR(100),
    salary DECIMAL(10,2)
);

-- Audit Log Table
CREATE TABLE Employee_Audit_Log (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    action_type VARCHAR(20),
    old_salary DECIMAL(10,2),
    new_salary DECIMAL(10,2),
    action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Trigger for INSERT
DELIMITER $$

CREATE TRIGGER after_employee_insert
AFTER INSERT ON Employees
FOR EACH ROW
BEGIN
    INSERT INTO Employee_Audit_Log
    (emp_id, action_type, old_salary, new_salary)
    VALUES
    (NEW.emp_id, 'INSERT', NULL, NEW.salary);
END$$

DELIMITER ;

-- Trigger for UPDATE
DELIMITER $$

CREATE TRIGGER after_employee_update
AFTER UPDATE ON Employees
FOR EACH ROW
BEGIN
    INSERT INTO Employee_Audit_Log
    (emp_id, action_type, old_salary, new_salary)
    VALUES
    (NEW.emp_id, 'UPDATE', OLD.salary, NEW.salary);
END$$

DELIMITER ;

-- Sample Data Insert
INSERT INTO Employees (name, department, salary)
VALUES ('Sanju', 'IT', 50000);

-- Sample Update
UPDATE Employees
SET salary = 55000
WHERE emp_id = 1;

-- View for Daily Activity Report
CREATE VIEW Daily_Activity_Report AS
SELECT 
    DATE(action_time) AS activity_date,
    COUNT(*) AS total_actions
FROM Employee_Audit_Log
GROUP BY DATE(action_time);

-- View to see detailed logs
CREATE VIEW Detailed_Audit_Report AS
SELECT * FROM Employee_Audit_Log;

-- To check reports
SELECT * FROM Daily_Activity_Report;
SELECT * FROM Detailed_Audit_Report;