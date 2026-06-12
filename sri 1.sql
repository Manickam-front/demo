create database school;
use school;
CREATE TABLE Students(
StudentID INT PRIMARY KEY,
StudentName VARCHAR(50),
Gender VARCHAR(10),
Class VARCHAR(10),
Section CHAR(1), 
Phone VARCHAR(15),
Address VARCHAR(100)
);
CREATE TABLE FeeStructure(
FeeID INT PRIMARY KEY,
Class VARCHAR(10),
FeeAmount DECIMAL(10,2)
);
CREATE TABLE FeePayments(
PaymentID INT PRIMARY KEY,
StudentID INT,
FeeID INT,
PaidAmount DECIMAL(10,2),
PaymentDate DATE,
DueDate DATE,
FOREIGN KEY(StudentID) REFERENCES Students(StudentID),
FOREIGN KEY(FeeID) REFERENCES FeeStructure(FeeID)
);
CREATE TABLE Penalties(
PenaltyID INT PRIMARY KEY,
PaymentID INT,
PenaltyAmount DECIMAL(10,2),
FOREIGN KEY(PaymentID) REFERENCES FeePayments(PaymentID)
);
CREATE TABLE Receipts(
ReceiptID INT PRIMARY KEY,
PaymentID INT,
ReceiptDate DATE,
FOREIGN KEY(PaymentID) REFERENCES FeePayments(PaymentID)
);
INSERT INTO Students VALUES
(101,'Arun','Male','6th','A','9876543210','Vellore'),
(102,'Bala','Male','6th','A','9876543211','Vellore'),
(103,'Charan','Male','6th','B','9876543212','Vellore'),
(104,'Deepak','Male','7th','A','9876543213','Vellore'),
(105,'Ezhil','Male','7th','B','9876543214','Vellore'),
(106,'Farook','Male','7th','A','9876543215','Vellore'),
(107,'Ganesh','Male','8th','A','9876543216','Vellore'),
(108,'Hari','Male','8th','B','9876543217','Vellore'),
(109,'Irfan','Male','8th','A','9876543218','Vellore'),
(110,'Jagan','Male','9th','A','9876543219','Vellore'),
(111,'Karthik','Male','9th','B','9876543220','Vellore'),
(112,'Lokesh','Male','9th','A','9876543221','Vellore'),
(113,'Manoj','Male','10th','A','9876543222','Vellore'),
(114,'Naveen','Male','10th','B','9876543223','Vellore'),
(115,'Praveen','Male','10th','A','9876543224','Vellore'),
(116,'Raja','Male','6th','A','9876543225','Vellore'),
(117,'Suresh','Male','7th','B','9876543226','Vellore'),
(118,'Tamil','Male','8th','A','9876543227','Vellore'),
(119,'Uday','Male','9th','B','9876543228','Vellore'),
(120,'Vicky','Male','10th','A','9876543229','Vellore'),
(121,'Asha','Female','6th','A','9876543230','Vellore'),
(122,'Bhavya','Female','6th','B','9876543231','Vellore'),
(123,'Divya','Female','7th','A','9876543232','Vellore'),
(124,'Fathima','Female','7th','B','9876543233','Vellore'),
(125,'Gayathri','Female','8th','A','9876543234','Vellore'),
(126,'Hema','Female','8th','B','9876543235','Vellore'),
(127,'Janani','Female','9th','A','9876543236','Vellore'),
(128,'Keerthi','Female','9th','B','9876543237','Vellore'),
(129,'Lavanya','Female','10th','A','9876543238','Vellore'),
(130,'Meena','Female','10th','B','9876543239','Vellore');

select * from Students;
INSERT INTO FeeStructure (FeeID, Class, FeeAmount) VALUES
(1, '6th', 15000.00),
(2, '7th', 16000.00),
(3, '8th', 17000.00),
(4, '9th', 18000.00),
(5, '10th', 20000.00);
select * from FeeStructure;
INSERT INTO FeePayments
(PaymentID, StudentID, FeeID, PaidAmount, PaymentDate, DueDate)
VALUES
(1,101,1,15000,'2026-01-10','2026-01-15'),
(2,102,1,15000,'2026-01-12','2026-01-15'),
(3,103,1,10000,'2026-01-20','2026-01-15'),
(4,104,2,16000,'2026-01-14','2026-01-15'),
(5,105,2,8000,'2026-01-25','2026-01-15'),
(6,106,2,16000,'2026-01-13','2026-01-15'),
(7,107,3,17000,'2026-01-11','2026-01-15'),
(8,108,3,12000,'2026-01-22','2026-01-15'),
(9,109,3,17000,'2026-01-15','2026-01-15'),
(10,110,4,18000,'2026-01-18','2026-01-15'),

(11,111,4,10000,'2026-01-28','2026-01-15'),
(12,112,4,18000,'2026-01-14','2026-01-15'),
(13,113,5,20000,'2026-01-12','2026-01-15'),
(14,114,5,15000,'2026-01-30','2026-01-15'),
(15,115,5,20000,'2026-01-15','2026-01-15'),
(16,116,1,15000,'2026-01-10','2026-01-15'),
(17,117,2,16000,'2026-01-19','2026-01-15'),
(18,118,3,17000,'2026-01-13','2026-01-15'),
(19,119,4,18000,'2026-01-16','2026-01-15'),
(20,120,5,20000,'2026-01-14','2026-01-15'),

(21,121,1,15000,'2026-01-11','2026-01-15'),
(22,122,1,9000,'2026-01-24','2026-01-15'),
(23,123,2,16000,'2026-01-15','2026-01-15'),
(24,124,2,12000,'2026-01-26','2026-01-15'),
(25,125,3,17000,'2026-01-12','2026-01-15'),
(26,126,3,17000,'2026-01-21','2026-01-15'),
(27,127,4,18000,'2026-01-13','2026-01-15'),
(28,128,4,11000,'2026-01-27','2026-01-15'),
(29,129,5,20000,'2026-01-14','2026-01-15'),
(30,130,5,20000,'2026-01-20','2026-01-15');

select * from FeePayments;
INSERT INTO Receipts
(ReceiptID, PaymentID, ReceiptDate)
VALUES
(1,1,'2026-01-10'),
(2,2,'2026-01-12'),
(3,3,'2026-01-20'),
(4,4,'2026-01-14'),
(5,5,'2026-01-25'),
(6,6,'2026-01-13'),
(7,7,'2026-01-11'),
(8,8,'2026-01-22'),
(9,9,'2026-01-15'),
(10,10,'2026-01-18'),
(11,11,'2026-01-28'),
(12,12,'2026-01-14'),
(13,13,'2026-01-12'),
(14,14,'2026-01-30'),
(15,15,'2026-01-15'),
(16,16,'2026-01-10'),
(17,17,'2026-01-19'),
(18,18,'2026-01-13'),
(19,19,'2026-01-16'),
(20,20,'2026-01-14'),
(21,21,'2026-01-11'),
(22,22,'2026-01-24'),
(23,23,'2026-01-15'),
(24,24,'2026-01-26'),
(25,25,'2026-01-12'),
(26,26,'2026-01-21'),
(27,27,'2026-01-13'),
(28,28,'2026-01-27'),
(29,29,'2026-01-14'),
(30,30,'2026-01-20');
select * from Receipts;
INSERT INTO Penalties
(PenaltyID, PaymentID, PenaltyAmount)
VALUES
(1,3,500),
(2,5,500),
(3,8,500),
(4,10,500),
(5,11,500),
(6,14,500),
(7,17,500),
(8,19,500),
(9,22,500),
(10,24,500),
(11F,26,500),
(12,28,500),
(13,30,500);
select * from Penalties;
select * from students;
select StudentName, Class from students;
select count(*) StudentsName from students;
select Gender, count(*)  totalstudents from students group by Gender;
select * from students where class = '10th';
select StudentName from students where class = '10th';
select StudentName, PaidAmount
from students
join FeePayments
on students.StudentID = FeePayments.StudentID;
select s.StudentName,
s.Class,
fs.FeeAmount
from students s
join FeePayments fp
on s.StudentID = fp.StudentID
join FeeStructure fs
on fp.FeeID = fs.FeeID;

select s.StudentName,
fs.FeeAmount,
fp.PaidAmount,
(fs.FeeAmount - fp.PaidAmount) as balance
from students s
join FeePayments fp
on s.StudentID = fp.StudentID
join FeeStructure fs
on fp.FeeID = fs.FeeID
where fs.FeeAmount > fp.PaidAmount

select s.StudentName,
fs.FeeAmount,
fp.PaidAmount
from students s 
join FeePayments fp
on s.StudentID = fp.StudentID
