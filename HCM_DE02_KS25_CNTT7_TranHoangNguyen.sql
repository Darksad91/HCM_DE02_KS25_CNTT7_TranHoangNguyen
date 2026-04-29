-- PHẦN 2: DDL

CREATE DATABASE LibraryManagement;
USE LibraryManagement;

CREATE TABLE Book (
    book_id VARCHAR(10) PRIMARY KEY,
    title VARCHAR(255),
    author VARCHAR(255),
    publish_year INT,
    quantity INT
);

CREATE TABLE Reader (
    reader_id VARCHAR(10) PRIMARY KEY,
    fullname VARCHAR(255),
    email VARCHAR(255),
    phone VARCHAR(20)
);

CREATE TABLE Borrow_Card (
    card_id VARCHAR(10) PRIMARY KEY,
    reader_id VARCHAR(10),
    borrow_date DATE,
    FOREIGN KEY (reader_id) REFERENCES Reader(reader_id)
);

CREATE TABLE Borrow_Detail (
    card_id VARCHAR(10),
    book_id VARCHAR(10),
    status VARCHAR(50),
    PRIMARY KEY (card_id, book_id),
    FOREIGN KEY (card_id) REFERENCES Borrow_Card(card_id),
    FOREIGN KEY (book_id) REFERENCES Book(book_id)
);

-- ALTER
ALTER TABLE Reader ADD address VARCHAR(255);

ALTER TABLE Book CHANGE publish_year NamPhatHanh INT;

-- PHẦN 3: DML

-- INSERT BOOK
INSERT INTO Book VALUES
('B001','Mat Biec','Nguyễn Nhật Ánh',2019,10),
('B002','Toi thay hoa vang','Nguyễn Nhật Ánh',2015,8),
('B003','SQL Co Ban','Nguyen Van A',2020,5),
('B004','Lap trinh SQL can ban','Nguyen Van B',2021,6),
('B005','Jack London Story','Jack London',2018,7);

-- INSERT READER
INSERT INTO Reader VALUES
('R001','Nguyen Van Nam','nam@gmail.com','0901','HN'),
('R002','Tran Thi Lan',NULL,'0902','HCM'),
('R003','Le Van A','a@gmail.com','0903','DN'),
('R004','Pham Thi B','b@gmail.com','0904','HN'),
('R005','Hoang Van C','c@gmail.com','0905','HCM');

-- INSERT BORROW_CARD
INSERT INTO Borrow_Card VALUES
('PM001','R001','2026-04-10'),
('PM002','R003','2026-04-15'),
('PM003','R004','2026-03-20'),
('PM004','R005','2026-04-05'),
('PM005','R001','2026-02-01');

-- INSERT BORROW_DETAIL
INSERT INTO Borrow_Detail VALUES
('PM001','B001','Da tra'),
('PM001','B004','Dang muon'),
('PM002','B002','Dang muon'),
('PM003','B005','Da tra'),
('PM004','B004','Dang muon');

-- UPDATE
UPDATE Book
SET quantity = quantity + 5
WHERE author = 'Nguyễn Nhật Ánh';

-- DELETE
DELETE FROM Reader
WHERE email IS NULL;

-- PHẦN 4: SELECT

-- 1
SELECT * FROM Book
WHERE NamPhatHanh BETWEEN 2015 AND 2023;

-- 2
SELECT r.fullname, b.card_id
FROM Reader r
JOIN Borrow_Card b ON r.reader_id = b.reader_id
WHERE MONTH(b.borrow_date) = 4 AND YEAR(b.borrow_date) = 2026;

-- 3
SELECT bk.title
FROM Book bk
JOIN Borrow_Detail bd ON bk.book_id = bd.book_id
WHERE bd.card_id = 'PM001';

-- 4
SELECT r.fullname, r.phone
FROM Reader r
JOIN Borrow_Card bc ON r.reader_id = bc.reader_id
JOIN Borrow_Detail bd ON bc.card_id = bd.card_id
JOIN Book bk ON bd.book_id = bk.book_id
WHERE bk.title = 'Lap trinh SQL can ban';

-- 5
SELECT bc.card_id, bk.title, bd.status
FROM Borrow_Card bc
JOIN Borrow_Detail bd ON bc.card_id = bd.card_id
JOIN Book bk ON bd.book_id = bk.book_id
WHERE bk.author = 'Jack London';

-- DROP

DROP TABLE Borrow_Detail;
DROP TABLE Borrow_Card;