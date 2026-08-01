CREATE DATABASE hr_workforce_analytics;
USE hr_workforce_analytics;

CREATE TABLE date_dim (
    date_key DATE PRIMARY KEY,
    year_num INT,
    month_num INT,
    month_name VARCHAR(20),
    quarter_num INT,
    period_label VARCHAR(7)
);

INSERT INTO date_dim (date_key, year_num, month_num, month_name, quarter_num, period_label)
WITH RECURSIVE months AS (
    SELECT DATE('2024-01-01') AS d
    UNION ALL
    SELECT DATE_ADD(d, INTERVAL 1 MONTH) FROM months WHERE d < '2025-12-01'
)
SELECT d, YEAR(d), MONTH(d), MONTHNAME(d), QUARTER(d), DATE_FORMAT(d, '%Y-%m')
FROM months;


ALTER TABLE date_dim ADD COLUMN month_sequence INT;

SET SQL_SAFE_UPDATES = 0;
SET @seq = 0;
UPDATE date_dim SET month_sequence = (@seq := @seq + 1) ORDER BY date_key;
SET SQL_SAFE_UPDATES = 1;

CREATE TABLE employee_exit_month AS
SELECT
    EmployeeNumber,
    Attrition,
    CASE WHEN Attrition = 'Yes' THEN FLOOR(1 + RAND() * 24) ELSE NULL END AS exit_month_number
FROM employees_base;

CREATE TABLE monthly_headcount AS
SELECT
    e.EmployeeNumber,
    d.date_key,
    d.month_sequence,
    e.Department,
    e.JobRole,
    e.Gender,
    e.MonthlyIncome,
    CASE
        WHEN x.exit_month_number IS NULL THEN 'Active'
        WHEN d.month_sequence < x.exit_month_number THEN 'Active'
        WHEN d.month_sequence = x.exit_month_number THEN 'Left'
        ELSE 'Gone'
    END AS status
FROM employees_base e
JOIN employee_exit_month x ON e.EmployeeNumber = x.EmployeeNumber
CROSS JOIN date_dim d
WHERE x.exit_month_number IS NULL OR d.month_sequence <= x.exit_month_number;