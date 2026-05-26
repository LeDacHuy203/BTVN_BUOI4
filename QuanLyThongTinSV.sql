-- Khoi tao Db
CREATE DATABASE students_buoi4;

-- Khoi tao bâng student
CREATE TABLE students(
    id SERIAL primary key ,
    name VARCHAR(50),
    age INT,
    major VARCHAR,
    gpa DECIMAL(3,2)
);
-- Insert du lieu
INSERT INTO students(name,age,major,gpa)
    VALUES ('An',20,'CNTT',3.5),
           ('Bình',21,'Toán',3.2),
           ('Cường',22,'CNTT',3.8),
           ('Dương',20,'Vật lý',3.0),
           ('Em',21,'CNTT',2.9);

SELECT sv.id, sv.name,sv.age,sv.major,sv.gpa  FROM students AS sv;

-- 1. Thêm sinh viên mới: "Hùng", 23 tuổi, chuyên ngành "Hóa học", GPA 3.4
INSERT INTO students(name,age,major,gpa)
    VALUES ('Hùng',23,'Hóa học',3.4);
-- 2. Cập nhật GPA của sinh viên "Bình" thành 3.6
UPDATE students
SET gpa = 3.6
WHERE name = 'Bình';
-- 3. Xóa sinh viên có GPA thấp hơn 3.0
DELETE FROM students WHERE gpa <3.0;
-- 4. Liệt kê tất cả sinh viên, chỉ hiển thị tên và chuyên ngành, sắp xếp theo GPA giảm dần
SELECT sv.name, sv.major FROM students sv ORDER BY sv.gpa DESC ;
-- 5.Liệt kê tên sinh viên đầu tiên tìm thấy có chuyên ngành "CNTT"
SELECT sv.name FROM students sv WHERE major='CNTT' LIMIT 1;
-- 6. Liệt kê sinh viên có GPA từ 3.0 đến 3.6
SELECT sv.id, sv.name,sv.age,sv.major,sv.gpa
    FROM students AS sv
            WHERE gpa BETWEEN 3.0 AND 3.6;

-- 7.Liệt kê sinh viên có tên bắt đầu bằng chữ 'C' (sử dụng LIKE/ILIKE)
SELECT sv.id, sv.name,sv.age,sv.major,sv.gpa
    FROM students AS sv
        WHERE name LIKE 'C%';
-- 8. Hiển thị 3 sinh viên đầu tiên theo thứ tự tên tăng dần, hoặc lấy từ sinh viên thứ 2 đến thứ 4 bằng LIMIT và OFFSET
SELECT sv.id, sv.name,sv.age,sv.major,sv.gpa
FROM students AS sv
ORDER BY name LIMIT 3;

SELECT sv.id, sv.name,sv.age,sv.major,sv.gpa
FROM students AS sv
ORDER BY name LIMIT 3 OFFSET 1;