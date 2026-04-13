create table employees (
    emp_id serial primary key  ,
    name varchar(50) ,
    position varchar(50)
);
create table employee_log (
    log_id serial primary key ,
    emp_name varchar(50) ,
    action_time timestamp
);
/*
 Viết TRIGGER AFTER UPDATE để ghi log khi thông tin nhân viên thay đổi
Thực hiện UPDATE và kiểm tra bảng employee_log

 */
CREATE OR REPLACE FUNCTION log_employee_update()
    RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO employee_log(emp_name, action_time)
    VALUES (NEW.name, NOW());

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;
CREATE TRIGGER trg_log_update
    AFTER UPDATE ON employees
    FOR EACH ROW
EXECUTE FUNCTION log_employee_update();
INSERT INTO employees(name, position)
VALUES
    ('Nguyen Van A', 'IT'),
    ('Tran Thi B', 'HR');
UPDATE employees
SET position = 'Manager'
WHERE emp_id = 1;
SELECT * FROM employee_log;

