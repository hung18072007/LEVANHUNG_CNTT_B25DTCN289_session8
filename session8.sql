CREATE DATABASE CarRentalDB;
USE CarRentalDB;
SET SQL_SAFE_UPDATES = 0;
DROP DATABASE CARRENTALDB;

CREATE TABLE Customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    license_no VARCHAR(20) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL,
    address VARCHAR(200) NOT NULL
);

CREATE TABLE STAFFS (
    STAFF_ID VARCHAR(10) PRIMARY KEY,
    FULL_NAME VARCHAR(100) NOT NULL,
    BRANCH VARCHAR(50) NOT NULL,
    SALARY_BASE DECIMAL(15,2) CHECK(SALARY_BASE >= 0),
    PERFORMANCE_SCORE DECIMAL(3,2) DEFAULT 0
);
CREATE TABLE RENTALS (
	RENTAL_ID INT PRIMARY KEY AUTO_INCREMENT,
	CUSTOMER_ID VARCHAR(10),
	FOREIGN KEY (CUSTOMER_ID) REFERENCES CUSTOMERS(CUSTOMER_ID),
	STAFF_ID VARCHAR(10),
	FOREIGN KEY (STAFF_ID) REFERENCES STAFFS(STAFF_ID),
	RENTAL_DATE TIMESTAMP NOT NULL,
	RETURN_DATE timestamp NOT NULL,
	`STATUS` ENUM('Booked', 'PickedUp', 'Returned', 'Cancelled')
);
CREATE TABLE PAYMENTS (
	PAYMENT_ID INT PRIMARY KEY auto_increment,
    RENTAL_ID INT,
    foreign key (RENTAL_ID) references RENTALS(RENTAL_ID),
    payment_method VARCHAR(50) NOT NULL,
    payment_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    AMOUNT decimal(15,2) CHECK (AMOUNT > 0)
);

INSERT INTO Customers (customer_id, full_name, license_no, phone, address) VALUES
('C001', 'Nguyễn Văn An', 'B2-11111', '0901234567', 'Quận 1, TP.HCM'),
('C002', 'Trần Thị Bình', 'B2-22222', '0912345678', 'Hải Châu, Đà Nẵng'),
('C003', 'Lê Văn Cường', 'B2-33333', '0988888888', 'Hoàn Kiếm, Hà Nội'),
('C004', 'Phạm Minh Đức', 'B2-44444', '0905111222', 'Ninh Kiều, Cần Thơ'),
('C005', 'Hoàng Lan Anh', 'B2-55555', '0935333444', 'Sơn Trà, Đà Nẵng'),
('C006', 'Đặng HOANG Phúc', 'B2-66666', '0944555666', 'Quận 3, TP.HCM'),
('C007', 'Bùi Quang Huy', 'B2-77777', '0977888999', 'Ba Đình, Hà Nội'),
('C008', 'Ngô HOANG Vân', 'B2-88888', '0911222333', 'Liên Chiểu, Đà Nẵng'),
('C009', 'Lý Gia Hân', 'B2-99999', '0966777888', 'Quận 7, TP.HCM'),
('C010', 'Vũ Đình Trọng', 'B2-10101', '0922333444', 'Thanh Xuân, Hà Nội');

-- Chèn 10 Nhân viên
INSERT INTO Staffs (staff_id, full_name, branch, salary_base, performance_score) VALUES
('S001', 'Hoàng Minh Tú', 'Hanoi', 15000000, 4.50),
('S002', 'Phan Thanh Nam', 'Da Nang', 12000000, 3.80),
('S003', 'Nguyễn Thu Thủy', 'HCM', 14500000, 4.90),
('S004', 'Lê Quốc Anh', 'Hanoi', 13000000, 4.20),
('S005', 'Trần Đức Bo', 'Da Nang', 11000000, 3.50),
('S006', 'Phạm Mai Phương', 'HCM', 16000000, 4.70),
('S007', 'Nguyễn Văn Hùng', 'Hanoi', 12500000, 4.00),
('S008', 'Võ Thị Sáu', 'HCM', 14000000, 4.30),
('S009', 'Đỗ Nam Trung', 'Da Nang', 13500000, 4.60),
('S010', 'Trịnh Trần Phương Tuấn', 'HCM', 15500000, 4.80);

-- Chèn 10 Hợp đồng (Rentals)
INSERT INTO Rentals (customer_id, staff_id, rental_date, return_date, `status`) VALUES
('C001', 'S003', '2026-04-01 08:00:00', '2026-04-03 17:00:00', 'Returned'),
('C002', 'S002', '2026-04-05 09:00:00', '2026-04-07 09:00:00', 'Returned'),
('C003', 'S001', '2026-04-10 14:00:00', '2026-04-12 14:00:00', 'Returned'),
('C004', 'S006', '2026-04-15 10:00:00', '2026-04-18 10:00:00', 'PickedUp'),
('C005', 'S009', '2026-04-16 08:30:00', '2026-04-17 08:30:00', 'PickedUp'),
('C006', 'S008', '2026-04-20 07:00:00', '2026-04-21 19:00:00', 'Booked'),
('C007', 'S004', '2026-04-21 13:00:00', '2026-04-23 13:00:00', 'Booked'),
('C008', 'S005', '2026-04-22 15:00:00', '2026-04-25 15:00:00', 'Cancelled'),
('C009', 'S010', '2026-04-23 09:00:00', '2026-04-24 09:00:00', 'Booked'),
('C010', 'S007', '2026-04-24 11:00:00', '2026-04-26 11:00:00', 'Booked');

-- Chèn 10 Phiếu thanh toán (Ví dụ thanh toán cho các đơn đã thuê)
-- Xóa dữ liệu cũ trong bảng Payments để nạp lại cho chuẩn
DELETE FROM Payments;

-- Chèn lại 10 dòng dữ liệu có đầy đủ ngày giờ
INSERT INTO Payments (rental_id, payment_method, payment_date, amount) VALUES
(1, 'Cash', '2026-02-03 17:30:00', 2500000.00),
(2, 'Credit Card', '2026-01-07 09:15:00', 1800000.00),
(3, 'Bank Transfer', '2026-04-12 14:45:00', 3000000.00),
(4, 'Credit Card', '2026-04-18 11:00:00', 4500000.00),
(5, 'Cash', '2026-04-17 09:00:00', 1200000.00),
(1, 'Cash', '2026-04-03 18:00:00', 500000.00), -- Phụ phí đơn 1
(2, 'Credit Card', '2026-04-07 10:00:00', 200000.00), -- Phụ phí đơn 2
(3, 'Bank Transfer', '2026-04-12 16:00:00', 1000000.00), -- Phụ phí đơn 3
(4, 'Momo', '2026-04-18 12:30:00', 150000.00),
(5, 'ZaloPay', '2026-04-17 10:30:00', 300000.00);

-- Kiểm tra lại kết quả
SELECT * FROM Payments ORDER BY payment_date DESC;
-- CÂU  3.
UPDATE CUSTOMERS
SET ADDRESS = 'LIEN CHIEU, DA NANG'
WHERE CUSTOMER_ID = 'C003';

-- CÂU 4
UPDATE STAFFS
SET SALARY_BASE = SALARY_BASE * 1.1, PERFORMANCE_SCORE = 4.8
WHERE STAFF_ID = 'S002';
SELECT * FROM STAFFS;
-- Xóa các hợp đồng có trạng thái "Cancelled" và có ngày thuê trước "2024-01-01".
-- CÂU 5
DELETE FROM RENTALS
WHERE `STATUS` = 'CANCELLED' AND RENTAL_DATE < '2027-01-01';
SELECT * FROM RENTALS;
-- CÂU 6
ALTER TABLE CUSTOMERS
modify column ADDRESS varchar(200) DEFAULT 'UNKNOWN';
select * from customers;
-- CÂU 7 
alter table staffs
add column email varchar(100);
select * from staffs;
 -- CÂU 8
update payments
set amount = amount * 0.95
where payment_method = 'cash';
select * from payments;

CREATE TABLE Staff_Backup AS 
SELECT * FROM Staffs;

-- CÂU 9 
alter table rentals
add constraint ftk check(return_date >= rental_date);

-- CÂU 1 
select * from staffs
 where performance_score > 4.0 and branch = 'hanoi';
-- CÂU2 
 select full_name , phone from customers where full_name like '%HOANG%';
 SELECT rental_id, rental_date, status from rentals order by rental_date desc;
 
--  CÂU 3
select * from payments
WHERE payment_method = 'credit card'
order by payment_date desc
limit 3;

-- CÂU 4
select staff_id , full_name from staffs
limit 3 offset 2;

-- CÂU 5
select * from payments
where amount between 1000000 and 5000000;

-- CÂU 6
SELECT * FROM rentals
WHERE rental_date BETWEEN '2026-04-01' AND '2026-04-30 23:59:59';

-- cách khác
select * from rentals
where month(rental_date) = 4 and year(rental_date) = 2026; 

-- CÂU 7
select distinct branch from staffs;

-- CÂU 8
select * from staffs
where branch = 'hanoi' or branch ='da nang';

-- CÂU 9
select * from customers where license_no is null;

-- câu 11 
SELECT 
    r.RENTAL_ID, 
    c.full_name AS customer_name, 
    s.FULL_NAME AS staff_name, 
    r.STATUS
FROM RENTALS as r
JOIN Customers as c
 ON r.CUSTOMER_ID = c.customer_id
JOIN STAFFS as s
 ON r.STAFF_ID = s.STAFF_ID
WHERE r.STATUS = 'PickedUp';
-- câu 12
SELECT 
    s.FULL_NAME, 
    r.RENTAL_ID
FROM STAFFS as s
LEFT JOIN RENTALS as r 
ON s.STAFF_ID = r.STAFF_ID; 
-- BÀI 13 
SELECT 
    payment_method AS 'Phương thức thanh toán', 
    SUM(AMOUNT) AS 'Tổng doanh thu'
FROM 
    PAYMENTS
GROUP BY 
    payment_method;
-- bài 14
SELECT 
    s.FULL_NAME, 
    COUNT(r.RENTAL_ID) AS total_rentals
FROM STAFFS as s
JOIN RENTALS as r 
ON s.STAFF_ID = r.STAFF_ID
GROUP BY s.STAFF_ID, s.FULL_NAME
HAVING COUNT(r.RENTAL_ID) > 2;
-- bài 15
SELECT 
    s.FULL_NAME, 
    COUNT(r.RENTAL_ID) AS total_rentals
FROM STAFFS as s
JOIN RENTALS as r
ON s.STAFF_ID = r.STAFF_ID
GROUP BY s.STAFF_ID, s.FULL_NAME
HAVING COUNT(r.RENTAL_ID) > 2; 

-- bài 16
SELECT 
    c.full_name, 
    SUM(p.AMOUNT) AS total_paid
FROM Customers as c
JOIN RENTALS as r
 ON c.customer_id = r.CUSTOMER_ID
JOIN PAYMENTS as p
 ON r.RENTAL_ID = p.RENTAL_ID
WHERE r.STATUS = 'Returned'
GROUP BY c.customer_id, c.full_name; 

--  bài 17
SELECT 
    r.RENTAL_ID, 
    c.full_name AS customer_name, 
    s.FULL_NAME AS staff_name, 
    p.payment_method, 
    p.AMOUNT
FROM RENTALS as r
JOIN Customers as c
 ON r.CUSTOMER_ID = c.customer_id
JOIN STAFFS as s 
ON r.STAFF_ID = s.STAFF_ID
JOIN PAYMENTS  as p 
ON r.RENTAL_ID = p.RENTAL_ID;

 