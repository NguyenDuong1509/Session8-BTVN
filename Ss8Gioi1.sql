CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    emp_name VARCHAR(100),
    job_level INT,
    salary NUMERIC
);
INSERT INTO employees (emp_name, job_level, salary) VALUES
('Nguyen Van A', 1, 1000),
('Tran Thi B', 2, 2000),
('Le Van C', 3, 3000),
('Pham Minh D', 1, 1200),
('Hoang Lan E', 2, 2500),
('Do Hung F', 3, 3500),
('Vu Hai G', 1, 1100),
('Dang Thu H', 2, 2200),
('Bui Quang I', 3, 3200),
('Ngo Quoc J', 1, 1050);
--Yeu cau 1
CREATE OR REPLACE PROCEDURE adjust_salary(p_emp_id INT,OUT p_new_salary NUMERIC)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE employees
    SET salary = CASE
    WHEN job_level = 1 THEN salary * 1.05
    WHEN job_level = 2 THEN salary * 1.10
    WHEN job_level = 3 THEN salary * 1.15
    ELSE salary
    END
    WHERE emp_id = p_emp_id
    RETURNING salary INTO p_new_salary;
    IF NOT FOUND THEN
    RAISE EXCEPTION 'Không tìm thấy nhân viên có emp_id = %', p_emp_id;
    END IF;
END;
$$;

--Yeu cau 2
CALL adjust_salary(4, NULL);
SELECT p_new_salary;



