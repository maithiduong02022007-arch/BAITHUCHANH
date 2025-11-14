CREATE DATABASE quanlysinhvien;
USE `quanlysinhvien`;
CREATE TABLE student (
Student_id INT PRIMARY KEY auto_increment ,
Full_name VARCHAR(100) NOT NULL UNIQUE ,
Date_of_birth DATE NOT NULL,
sex BIT Default b'1', -- 0 là nữ, 1 là nam,
Phone varchar (11) NOT NULL UNIQUE ,
Address VARCHAR (150) NOT NULL,
point int NOT NULL check ( point>=0) default 100
);
INSERT INTO student (Full_name, Date_of_birth, sex, Phone, Address, point) 
VALUES
('Nguyen Van A', '2003-05-12', b'1', '0912345678', 'Hà Nội', 85),
('Tran Thi B', '2004-08-23', b'0', '0912345679', 'Hồ Chí Minh', 90),
('Le Van C', '2002-11-30', b'1', '0912345680', 'Đà Nẵng', 95),
('Pham Thi D', '2003-01-15', b'0', '0912345681', 'Cần Thơ', 88),
('Hoang Van E', '2004-03-22', b'1', '0912345682', 'Hải Phòng', 92),
('Nguyen Thi F', '2002-07-19', b'0', '0912345683', 'Huế', 87),
('Tran Van G', '2003-09-10', b'1', '0912345684', 'Bình Dương', 80),
('Le Thi H', '2004-12-05', b'0', '0912345685', 'Nghệ An', 93),
('Pham Van I', '2002-06-25', b'1', '0912345686', 'Quảng Ninh', 89),
('Hoang Thi K', '2003-04-18', b'0', '0912345687', 'Lâm Đồng', 91);
UPDATE student
SET point = 60
WHERE sex = b'1';
DELETE FROM student 
WHERE POINT <30 ;
SELECT student_id, full_name, sex,point
FROM student;
SELECT full_name, date_of_birth, sex, point
FROM student
WHERE point >= 80;