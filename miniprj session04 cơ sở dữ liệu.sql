create database rikkeiedu;
use rikkeiedu;

create table student(
studentID varchar(5) primary key,
fullname varchar(50),
birthday date,
email varchar(50) unique

);

create table course(
courseID varchar(5) primary key,
courseName varchar(100),
lession int

);

create table teacher(
teacherID varchar(5) primary key,
teacherName varchar(50),
email varchar(50) unique
);

create table enrollment(
enrollmentID varchar(5) primary key,
registration date
);

create table Result(
resultID varchar(5) primary key,
studentID varchar(50) not null,
courseID varchar(50) not null,
midtermScore decimal(3,1) check (midtermScore between 0 and 10),
finalScore decimal (3,1) check (finalScore between 0 and 10),
foreign key  (studentID) references student(studentID),
foreign key ( courseID) references course(courseID)

);
INSERT INTO teacher
 VALUES
('GV001', 'Trần Thị Lan', 'lan.tran@uni.edu.vn'),
('GV002', 'Nguyễn Văn Minh', 'minh.nguyen@uni.edu.vn'),
('GV003', 'Lê Thị Hoa', 'hoa.le@uni.edu.vn'),
('GV004', 'Phạm Quang Huy', 'huy.pham@uni.edu.vn'),
('GV005', 'Đặng Ngọc Ánh', 'anh.dang@uni.edu.vn');


INSERT INTO student 
VALUES
('SV001', 'Nguyễn Văn An', '2003-05-15', 'an.nguyen@uni.edu.vn'),
('SV002', 'Trần Thị Bích', '2004-08-20', 'bich.tran@uni.edu.vn'),
('SV003', 'Lê Văn Cường', '2003-11-10', 'cuong.le@uni.edu.vn'),
('SV004', 'Phạm Thị Dung', '2004-02-25', 'dung.pham@uni.edu.vn'),
('SV005', 'Hoàng Minh Quân', '2003-07-05', 'quan.hoang@uni.edu.vn');


INSERT INTO course 
 VALUES
('KH001', 'Lập trình Python cơ bản', 'Khóa học giới thiệu Python cho người mới bắt đầu', 12, 'GV001'),
('KH002', 'Cơ sở dữ liệu SQL', 'Học SQL từ cơ bản đến nâng cao', 15, 'GV002'),
('KH003', 'Lập trình Web với HTML/CSS/JS', 'Xây dựng website tĩnh và động', 10, 'GV003'),
('KH004', 'Machine Learning cơ bản', 'Giới thiệu Machine Learning với Python', 18, 'GV004'),
('KH005', 'Thiết kế cơ sở dữ liệu', 'Thiết kế ERD và chuẩn hóa CSDL', 8, 'GV005');


INSERT INTO enrollment 
 VALUES
('SV001', 'KH001', '2026-01-10'),
('SV001', 'KH002', '2026-01-12'),
('SV002', 'KH001', '2026-01-15'),
('SV002', 'KH003', '2026-01-18'),
('SV003', 'KH002', '2026-02-01'),
('SV003', 'KH004', '2026-02-05'),
('SV004', 'KH003', '2026-02-10'),
('SV005', 'KH005', '2026-02-15');

INSERT INTO Result 
VALUES
('SV001', 'KH001', 8.5, 9.0),
('SV001', 'KH002', 7.0, 8.5),
('SV002', 'KH001', 9.0, 8.0),
('SV002', 'KH003', 6.5, 7.5),
('SV003', 'KH002', 8.0, 9.5),
('SV003', 'KH004', 7.5, 8.0),
('SV004', 'KH003', 9.5, 9.0),
('SV005', 'KH005', 8.5, 7.0);

update student
set email = 'abc@gmail.com'
where studentID = 'SV001';

update course
set courseName = 'khóa học cơ sở dữ liệu'
where courseID = 'KH001';

update Result
set finalScore = 9 
where studentID = 'SV001' and courseID = 'KH001';

delete from Result
where studentID = 'SV002' and courseID = 'KH004';

select* from student;
select*from teacher;
select*from course;
select*from enrollment;
select*from Result;
