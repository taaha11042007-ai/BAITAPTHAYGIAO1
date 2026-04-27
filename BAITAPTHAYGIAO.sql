CREATE DATABASE baitapthaygiao;
USE baitapthaygiao;

CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    birth_year INT,
    nationality VARCHAR(100)
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE,
    registration_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    author_id INT,
    price DECIMAL(10,2) NOT NULL DEFAULT 0,
    publish_year INT,
    CONSTRAINT chk_price CHECK (price >= 0),
    CONSTRAINT fk_author
        FOREIGN KEY (author_id)
        REFERENCES authors(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

INSERT INTO authors (full_name, birth_year, nationality) VALUES
('Nguyễn Nhật Ánh', 1955, 'Việt Nam'),
('Agatha Christie', 1890, 'Anh'),
('Dale Carnegie', 1888, 'Mỹ');

INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES
('Mắt biếc', 'Văn học', 1, 75000, 1990),
('Cho tôi xin một vé đi tuổi thơ', 'Văn học', 1, 65000, 2008),
('Tôi thấy hoa vàng trên cỏ xanh', 'Văn học', 1, 80000, 2010),
('Án mạng trên chuyến tàu tốc hành phương Đông', 'Trinh thám', 2, 90000, 1934),
('Vụ án bí ẩn tại Styles', 'Trinh thám', 2, 85000, 1920),
('Đắc nhân tâm', 'Kỹ năng', 3, 100000, 1936),
('Quẳng gánh lo đi và vui sống', 'Kỹ năng', 3, 95000, 1948),
('Nghệ thuật nói trước công chúng', 'Kỹ năng', 3, 88000, 1915);

INSERT INTO customers (full_name, email, phone) VALUES
('Trần Văn A', 'a@gmail.com', '0900000001'),
('Nguyễn Thị B', 'b@gmail.com', '0900000002'),
('Lê Văn C', 'c@gmail.com', '0900000003'),
('Phạm Thị D', 'd@gmail.com', '0900000004'),
('Hoàng Văn E', 'e@gmail.com', '0900000005');

SELECT book_name, price
FROM books
WHERE category = 'Trinh thám'
AND price < 100000;

SELECT full_name, email
FROM customers
WHERE email LIKE '%@gmail.com';

SELECT book_name, price
FROM books
ORDER BY price DESC
LIMIT 3;

UPDATE books
SET price = price * 0.9
WHERE publish_year < 2020;