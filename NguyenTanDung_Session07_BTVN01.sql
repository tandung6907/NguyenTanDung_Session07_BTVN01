CREATE DATABASE `Session07`;

USE `Session07`;

CREATE TABLE `Instructor`(
	`Instructor_Id` INT PRIMARY KEY AUTO_INCREMENT,
    `Instructor_Name` VARCHAR(255) NOT NULL
);

CREATE TABLE `Courses`(
	`Course_Id` INT PRIMARY KEY AUTO_INCREMENT,
    `Title` VARCHAR(150) NOT NULL,
    `Price` BIGINT,
    `Instructor_Id` INT,
    CONSTRAINT `fk_Instructor_Course`
    FOREIGN KEY (`Instructor_Id`) REFERENCES `Instructor`(`Instructor_Id`)
);


INSERT INTO `Instructor`
VALUES
	(1,'Nguyễn Văn A'),
    (2,'Trần Thị B'),
    (3,'Ngô Văn C'),
    (4,'Lê Văn Giỏi'),
    (5,'DEMON :Đ');

INSERT INTO `courses`
VALUES
	(1, 'Bài số 01', 20000, 1),
    (2, 'Bài số 02', 80000, 1),
    (3, 'Bài số 03', 900000, 2),
    (4, 'Bài số 04', 100000, 4),
    (5, 'Bài số 05', 10000000, 5);

-- select sai 
SELECT `Title`, `Price`
FROM `courses`
WHERE `Price` = (SELECT `Price` FROM `courses` WHERE `Instructor_Id` = 1);

-- Khi mình sử dụng toán tử '='  thì khi chạy thì khi giả sử có 1 giá trị thì sẽ chạy bình thường, Còn khi có nhiều thì hệ thống
-- Không xác định được đâu là giá mà mình muốn chọn, từ đó gây lỗi cho hệ thống nhưng vẫn chạy và Message là OK 
-- Từ đó nên sử dụng IN để có thể lấy niều dữ liệu từ cột hay có nhiều người mở khóa học khác của họ

SELECT `Title`, `Price`
FROM `courses`
WHERE `Price` IN (SELECT `Price` FROM `courses` WHERE `Instructor_Id` = 1);