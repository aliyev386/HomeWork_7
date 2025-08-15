CREATE DATABASE Teachers7;
GO
USE Teachers7;
GO

CREATE TABLE POSTS (
    Id INT PRIMARY KEY,
    Name NVARCHAR(20)
);

CREATE TABLE TEACHERS (
    Id INT PRIMARY KEY,
    Name NVARCHAR(15),
    Code CHAR(10),
    IdPost INT,
    Tel CHAR(7),
    Salary INT,
    Rise NUMERIC(6,2),
    HireDate DATETIME,
    FOREIGN KEY (IdPost) REFERENCES POSTS(Id)
);

ALTER TABLE TEACHERS DROP CONSTRAINT FK__TEACHERS__IdPost__398D8EEE;
ALTER TABLE TEACHERS DROP COLUMN IdPost;
DROP TABLE POSTS;

ALTER TABLE TEACHERS
ADD CONSTRAINT CHK_HireDate CHECK (HireDate >= '1990-01-01');

ALTER TABLE TEACHERS
ADD CONSTRAINT UQ_Teachers_Code UNIQUE (Code);

ALTER TABLE TEACHERS
ALTER COLUMN Salary NUMERIC(6,2);

ALTER TABLE TEACHERS
ADD CONSTRAINT CHK_Salary CHECK (Salary BETWEEN 1000 AND 5000);

EXEC sp_rename 'TEACHERS.Tel', 'Phone', 'COLUMN';

ALTER TABLE TEACHERS
ALTER COLUMN Phone CHAR(11);

CREATE TABLE POSTS (
    Id INT PRIMARY KEY,
    Name NVARCHAR(20) CHECK (Name IN (N'Professor', N'Docent', N'Teacher', N'Assistant'))
);

ALTER TABLE TEACHERS
ADD CONSTRAINT CHK_Name_NoDigits CHECK (Name NOT LIKE '%[0-9]%');

ALTER TABLE TEACHERS ADD IdPost INT;

ALTER TABLE TEACHERS
ADD CONSTRAINT FK_Teachers_Posts FOREIGN KEY (IdPost) REFERENCES POSTS(Id);

INSERT INTO POSTS (Id, Name) VALUES
(1, N'Professor'),
(2, N'Docent'),
(3, N'Teacher'),
(4, N'Assistant');

INSERT INTO TEACHERS (Id, Name, Code, IdPost, Phone, Salary, Rise, HireDate) VALUES
(1, N'Sidorov',    '0123456789', 1, NULL,       1070, 470, '1992-09-01'),
(2, N'Ramishevsky','4567890123', 2, '4567890',  1110, 370, '1998-09-09'),
(3, N'Horenko',    '1234567890', 3, NULL,       2000, 230, '2001-10-10'),
(4, N'Vibrovsky',  '2345678901', 4, NULL,       4000, 170, '2003-09-01'),
(5, N'Voropaev',   NULL,         4, NULL,       1500, 150, '2002-09-02'),
(6, N'Kuzintsev',  '5678901234', 3, '4567890',  3000, 270, '1991-01-01');

CREATE VIEW View_PostTitles AS
SELECT Name AS PostTitle FROM POSTS;

CREATE VIEW View_TeacherSalary AS
SELECT TOP 100 PERCENT t.Id, t.Name, p.Name AS PostName,
       (t.Salary + t.Rise) AS TotalSalary
FROM TEACHERS t
JOIN POSTS p ON t.IdPost = p.Id
ORDER BY TotalSalary;

CREATE VIEW View_TeachersWithPhone AS
SELECT Id, Name, Phone
FROM TEACHERS
WHERE Phone IS NOT NULL;

CREATE VIEW View_TeacherDateShort AS
SELECT t.Name, p.Name AS PostName,
       FORMAT(t.HireDate, 'dd/MM/yy') AS HireDateShort
FROM TEACHERS t
JOIN POSTS p ON t.IdPost = p.Id;

CREATE VIEW View_TeacherDateLong AS
SELECT t.Name, p.Name AS PostName,
       FORMAT(t.HireDate, 'dd MMMM yyyy') AS HireDateLong
FROM TEACHERS t
JOIN POSTS p ON t.IdPost = p.Id;
