
CREATE DATABASE librarydb_buoi4;


CREATE TABLE books(
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    author VARCHAR(255),
    category VARCHAR(100),
    publish_year INT,
    price INT,
    stock INT
);


INSERT INTO books(title, author, category, publish_year, price, stock)
VALUES
    ('Lập trình C cơ bản', 'Nguyễn Văn Nam', 'CNTT', 2018, 95000, 20),
    ('Học SQL qua ví dụ', 'Trần Thị Hạnh', 'CSDL', 2020, 125000, 12),
    ('Lập trình C cơ bản', 'Nguyễn Văn Nam', 'CNTT', 2018, 95000, 20),
    ('Phân tích dữ liệu với Python', 'Lê Quốc Bảo', 'CNTT', 2022, 180000, NULL),
    ('Quản trị cơ sở dữ liệu', 'Nguyễn Thị Minh', 'CSDL', 2021, 150000, 5),
    ('Học máy cho người mới bắt đầu', 'Nguyễn Văn Nam', 'AI', 2023, 220000, 8),
    ('Khoa học dữ liệu cơ bản', 'Nguyễn Văn Nam', 'AI', 2023, 220000, NULL);

SELECT b.id,b.title,b.author,b.category,b.publish_year,b.price,b.stock
FROM books b;
-- 1. Cập nhật giá
-- Tăng 10% cho sách xuất bản từ 2021 trở đi
-- và giá nhỏ hơn 200000
UPDATE books
SET price = price * 1.1
WHERE publish_year >= 2021
  AND price < 200000;

-- 2. Xử lý lỗi nhập
-- Cập nhật stock = 0 nếu NULL
UPDATE books
SET stock = 0
WHERE stock IS NULL;

-- 3. Truy vấn nâng cao
-- Sách thuộc CNTT hoặc AI
-- Giá từ 100000 đến 250000
SELECT b.id,b.title,b.author,b.category,b.publish_year,b.price,b.stock
FROM books b
WHERE
    (category = 'CNTT' OR category = 'AI')
  AND price BETWEEN 100000 AND 250000
ORDER BY price DESC, title ASC;


-- 4. Tìm kiếm tự do
-- Tìm sách có tiêu đề chứa từ "học"
SELECT *
FROM books
WHERE title ILIKE '%học%';

-- 5. Thống kê chuyên mục
-- Liệt kê các thể loại duy nhất
-- có sách xuất bản sau năm 2020
SELECT DISTINCT category
FROM books
WHERE publish_year > 2020;

-- 6. Phân trang kết quả
-- Hiển thị 2 kết quả
-- bỏ qua 1 kết quả đầu tiên
SELECT *
FROM books
LIMIT 2 OFFSET 1;