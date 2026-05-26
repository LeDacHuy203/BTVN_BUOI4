-- khoi tao CSDL
CREATE DATABASE products_buoi4;

-- khoi tao bang
CREATE TABLE products(
    id SERIAL PRIMARY KEY ,
    name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);
-- Them du lieu
INSERT INTO products(name ,category ,price ,stock )
    VALUES ('Laptop Dell','Electronics',1500.00,5),
            ('Chuột Logitech','Electronics',25.50,50),
            ('Bàn phím Razer','Electronics',120.00,20),
            ('Tủ lạnh LG','Home Appliances',800.00,3),
            ('Máy giặt Samsung','Home Appliances',600.00,2);
-- Select
SELECT p.id,p.name,p.category,p.price,p.stock
    FROM products p ;
-- 1. Thêm sản phẩm mới: 'Điều hòa Panasonic', category 'Home Appliances', giá 400.00, stock 10
INSERT INTO products(name ,category ,price ,stock )
    VALUES ('Điều hòa Panasonic','Home Appliances',400.00,10);
-- 2.Cập nhật stock của 'Laptop Dell' thành 7
UPDATE products
    SET stock = 7
        WHERE name='Laptop Dell';
-- 3. Xóa các sản phẩm có stock bằng 0 (nếu có)
DELETE FROM products
    WHERE stock = 0;
-- 4 Liệt kê tất cả sản phẩm theo giá tăng dần
SELECT p.id,p.name,p.category,p.price,p.stock
    FROM products p
        ORDER BY price;
-- 5.Liệt kê danh mục duy nhất của các sản phẩm (DISTINCT)
SELECT DISTINCT p.category
    FROM products p;
-- 6. Liệt kê sản phẩm có giá từ 100 đến 1000
SELECT p.id,p.name,p.category,p.price,p.stock
    FROM products p
        WHERE price BETWEEN 100 AND 1000;
-- 7. Liệt kê các sản phẩm có tên chứa từ 'LG' hoặc 'Samsung' (sử dụng LIKE/ILIKE)
SELECT p.id,p.name,p.category,p.price,p.stock
FROM products p
WHERE name LIKE '%LG' OR name LIKE '%Samsung';
-- 8. Hiển thị 2 sản phẩm đầu tiên theo giá giảm dần, hoặc lấy sản phẩm thứ 2 đến thứ 3 bằng LIMIT và OFFSET
SELECT p.id,p.name,p.category,p.price,p.stock
FROM products p
ORDER BY price DESC LIMIT 2;

SELECT p.id,p.name,p.category,p.price,p.stock
FROM products p
ORDER BY price DESC LIMIT 2 OFFSET 1;