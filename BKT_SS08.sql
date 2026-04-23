CREATE DATABASE BookStoreDB;

USE BookStoreDB;

-- tao bang Category
CREATE TABLE Category (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL,
    description VARCHAR(255)
);

-- tao bang Book
CREATE TABLE Book (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    status INT DEFAULT 1,
    publish_date DATE,
    price DECIMAL(10, 2), 
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Category(category_id)
);

-- tao bang BookOrder
CREATE TABLE BookOrder (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    book_id INT,
    order_date DATE DEFAULT (CURRENT_DATE),
    delivery_date DATE,
    FOREIGN KEY (book_id) REFERENCES Book(book_id) ON DELETE CASCADE
);

-- them cot author_name vao bang Book
ALTER TABLE Book 
ADD COLUMN author_name VARCHAR(100) NOT NULL;

-- sua cot customer_name varchar(200)
ALTER TABLE BookOrder 
MODIFY COLUMN customer_name VARCHAR(200);

-- them dieu kien check cho delivery_date
ALTER TABLE BookOrder 
ADD CHECK (delivery_date >= order_date);

-- them du lieu mau cho bang Category
INSERT INTO Category (category_name, description) 
VALUES
('IT & Tech', 'Sách lập trình'),
('Business', 'Sách kinh doanh'),
('Novel', 'Tiểu thuyết');

-- them du lieu mau cho bang Book
INSERT INTO Book (title, status, publish_date, price, category_id, author_name) 
VALUES
('Clean Code', 1, '2020-05-10', 500000, 1, 'Robert C. Martin'),
('Đắc Nhân Tâm', 0, '2018-08-20', 150000, 2, 'Dale Carnegie'),
('JavaScript Nâng cao', 1, '2023-01-15', 350000, 1, 'Kyle Simpson'),
('Nhà Giả Kim', 0, '2015-11-25', 120000, 3, 'Paulo Coelho');

-- them du lieu mau cho bang BookOrder
INSERT INTO BookOrder (order_id, customer_name, book_id, order_date, delivery_date) 
VALUES
(101, 'Nguyen Hai Nam', 1, '2025-01-10', '2025-01-15'),
(102, 'Tran Bao Ngoc', 3, '2025-02-05', '2025-02-10'),
(103, 'Le Hoang Yen', 4, '2025-03-12', NULL);

-- sua du lieu gia trong bang Book
UPDATE Book 
SET price = price + 50000 
WHERE category_id = 1;

-- sua ngay trong bang BookOrder
UPDATE BookOrder 
SET delivery_date = '2025-12-31' 
WHERE delivery_date IS NULL;

-- Xoa ngay 
DELETE FROM BookOrder 
WHERE order_date < '2025-02-01';

-- hien thi status
SELECT title, author_name,
	CASE 
		WHEN status = 1 THEN 'Con hang'
        WHEN status = 0 THEN 'Het hang'
	END AS Status
FROM Book;

-- viet hoa toan bo title
SELECT 
    UPPER(title) AS Book_Title_Uppercase,
    YEAR(CURDATE()) - YEAR(publish_date) AS Years_Since_Published
FROM Books;

-- su dung INNER JOIN de ghep bang
SELECT 
    b.title, 
    b.price, 
    c.category_name
FROM Books b
INNER JOIN Categories c 
ON b.category_id = c.id;

-- sap xep gia tien cua sach giam dan va gioi han 2 hang
SELECT *
FROM Books
ORDER BY price DESC
LIMIT 2;

-- thong ke sach theo tung the loai va in ra nhung cai co tong so sach lon hon 2
SELECT 
    category_id, 
    COUNT(*) AS total_books
FROM Books
GROUP BY category_id
HAVING COUNT(*) >= 2;

-- nhung cuon sach co gia cao hon muc trung binh cua cua hang
SELECT *
FROM Books
WHERE price > (SELECT AVG(price) FROM Books);

-- cac cuon sach da tung dat hang it nhat 1 lan
SELECT * FROM Book 
WHERE book_id IN (SELECT DISTINCT book_id FROM BookOrder);

-- nhung cuon sach co gia cao nhat trong chinh the loai cu chung
SELECT * FROM Book b1
WHERE price = (
    SELECT MAX(price) 
    FROM Book b2 
    WHERE b2.category_id = b1.category_id
);