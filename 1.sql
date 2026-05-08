-- Phan 1 --
CREATE DATABASE bookstore;
USE bookstore;

CREATE TABLE cats (
    cat_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    cat_name VARCHAR (100) NOT NULL,
    cat_des VARCHAR (255)
);

CREATE TABLE book (
    book_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    book_title VARCHAR (150) NOT NULL,
    book_status INT DEFAULT 1,
    publish_date DATE,
    price DECIMAL,
    cat_id INT,
    FOREIGN KEY (cat_id) REFERENCES cats(cat_id)
);

CREATE TABLE bookorder (
    order_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    customer_name VARCHAR (100) NOT NULL,
    book_id INT,
    FOREIGN KEY (book_id) REFERENCES book(book_id),
    order_date DATE DEFAULT (CURRENT_DATE),
	delivery_date DATE
);

-- Phan 2 --

ALTER TABLE book
ADD author_name VARCHAR (100) NOT NULL;

ALTER TABLE bookorder
MODIFY customer_name VARCHAR (200) NOT NULL;

ALTER TABLE bookorder 
ADD CONSTRAINT chk_delivery CHECK (delivery_date IS NULL OR delivery_date >= order_date);

-- Phan 3 --

INSERT INTO cats (cat_id, cat_name, cat_des) VALUE
(1, 'IT & TECH', 'Sách Lập Trình'),
(2, 'Business', 'Sách kinh doanh'),
(3, 'Novel', 'Tiểu Thuyết');

INSERT INTO book (book_id, book_title, book_status, publish_date, price, cat_id, author_name) VALUE
(1, 'Clean Code', 1, "2020-05-10", 500000, 1, 'Robert C. Martin'),
(2, 'Đắc Nhân Tâm', 0, "2018-08-20", 150000, 2, 'Dale Carnegie'),
(3, 'JavaScript Nâng cao', 1, "2023-01-15", 350000, 1, 'Kyle Simpson'),
(4, 'Nhà Giả Kim', 0, "2015-11-25", 120000, 3, 'Paulo Coelho');


INSERT INTO bookorder (order_id, customer_name, book_id, order_date, delivery_date) VALUE
(101, 'Nguyen Hai Nam', 1, "2025-01-10", "2025-01-15"),
(102, 'Tran Bao Ngoc', 3, "2025-02-05", "2025-02-10"),
(103, 'Le Hoang Yen', 4, "2025-03-12", NULL);

UPDATE book
SET price = price + 50000
WHERE cat_id = 1;

UPDATE bookorder
SET delivery_date = '2025-12-31'
WHERE delivery_date IS NULL;

DELETE FROM bookorder
WHERE order_date < '2025-02-01';

-- Phan 4 --

SELECT book_title, author_name,
       CASE 
         WHEN status = 1 THEN 'Còn hàng'
         ELSE 'Hết hàng'
       END AS book_status
FROM book;

SELECT UPPER(book_title) AS title_upper,
       YEAR(CURDATE()) - YEAR(publish_date) AS years_published
FROM books;

SELECT b.book_title, b.price, c.cat_name
FROM book b
INNER JOIN cats c ON b.cat_id = c.cat_id;

SELECT book_title, price
FROM book
ORDER BY price DESC
LIMIT 2;

SELECT cat_id, COUNT(*) AS book_count
FROM book
GROUP BY cat_id
HAVING COUNT(*) >= 2;

SELECT book_title, price
FROM book
WHERE price > (SELECT AVG(price) FROM book);

SELECT *
FROM book
WHERE book_id IN (SELECT book_id FROM bookorder); 

SELECT book_title, price, cat_id
FROM book b
WHERE price = (
    SELECT MAX(price)
    FROM book
    WHERE cat_id = b.cat_id
);













	