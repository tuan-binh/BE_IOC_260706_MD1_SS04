CREATE DATABASE demo_ss04;
-- tạo 1 bảng thông tin về department (phòng ban)\
-- 1. id
-- 2. name
-- 3. max_capacity

CREATE TABLE departments (
    id SERIAL PRIMARY KEY ,
    name VARCHAR(100),
    max_capacity INT
);

-- INSERT INTO <table_name> (col1, col2, col3,...)
-- VALUES (val1, val2, val3,...)

INSERT INTO departments (name, max_capacity)
VALUES ('Sales',50);


INSERT INTO departments (name, max_capacity)
VALUES ('Marketing',10),
       ('System Design',5);

-- sửa thông tin phòng system design thành IT và số lượng tối đa = 30
-- UPDATE <table_name> SET col1 = new_val1, col2 = new_val2 WHERE condition (thường là update theo id)
UPDATE departments SET name = 'IT', max_capacity = 30 WHERE id = 3;

-- Xóa phòng ban marketing
-- DELETE FROM <table_name> WHERE condition (thường là xóa theo id)
DELETE FROM departments WHERE id = 2;

-- SELECT
-- lấy danh sách tất cả phòng ban
SELECT * FROM departments;

-- giới hạn (sử dụng phân trang)
SELECT id,name FROM departments LIMIT 3 OFFSET 6;

-- loại bỏ những giá trị trùng lặp
SELECT DISTINCT name FROM departments;

-- sắp xếp
SELECT id, name FROM departments ORDER BY name;

SELECT id,name FROM departments WHERE name ILIKE '%I%' AND max_capacity > 5;

SELECT id,name,max_capacity FROM departments WHERE max_capacity BETWEEN 5 AND 10;

