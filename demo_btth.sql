CREATE DATABASE demo_btth;

CREATE TABLE categories
(
    id          SERIAL PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    description TEXT
);

CREATE TABLE books
(
    id          SERIAL PRIMARY KEY,
    title       VARCHAR(100) NOT NULL,
    author      VARCHAR(100) NOT NULL,
    price       NUMERIC(10, 2),
    stock       INT,
    publish     DATE,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories (id)
);

-- câu 1:
INSERT INTO categories (name)
VALUES ('Công nghệ'),
       ('Văn học'),
       ('Kinh doanh');

-- câu 2:
INSERT INTO books (title, author, price, stock, category_id)
VALUES ('Lập trình Java cơ bản', 'Nguyễn Văn A', 150000, 20, 1),
       ('Dế mèn phiêu lưu ký', 'Tô hoài', 85000, 50, 2),
       ('Tư duy kinh doanh', 'John Smith', 220000, 12, 3),
       ('Học máy cho người bắt đầu', 'Trần Thị B', 350000, 5, 1),
       ('Truyển tập thơ văn học', 'Nhiều tác giả', NULL, 0, 2);

INSERT INTO books (title, author, price, stock, publish, category_id)
VALUES ('Truyện kiều', 'Nguyễn Du', 120000, 15, '2025-05-05', 3);

-- câu 3:
-- 3.1
UPDATE books
SET price = price * 0.9
WHERE category_id = 1;
-- 3.2
UPDATE books
SET stock = 15,
    price = 95000
WHERE id = 5;

-- câu 4:
DELETE
FROM books
WHERE stock = 0
  AND date_part('year', publish) < 2023;

-- câu 5:
SELECT id, title, author, price
FROM books;

-- câu 6:
SELECT DISTINCT author FROM books;

-- câu 7:
SELECT * FROM books WHERE price > 100000 AND stock > 10;

-- câu 8:
SELECT * FROM books WHERE price BETWEEN 80000 AND 250000;

-- câu 9:
-- 9.1:
SELECT * FROM books WHERE title LIKE 'Lập trình%';
-- 9.2:
SELECT * FROM books WHERE author ILIKE '%smith%';

-- câu 10:
SELECT * FROM books WHERE price IS NULL;

-- câu 11:
SELECT * FROM books ORDER BY price DESC, title ASC;

-- câu 12:
SELECT * FROM books LIMIT 3 OFFSET 3;


