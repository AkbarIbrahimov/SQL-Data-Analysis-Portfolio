--Practice
-- Create database Task1
CREATE DATABASE Task1;
USE Task1;
-- Crate table Employees
CREATE TABLE Employees(
	EmployeeID INT PRIMARY KEY IDENTITY(1,1),
	FullName NVARCHAR(100) NOT NULL,
	DepartmentID INT,
	Salary DECIMAL(10,2),
	Status NVARCHAR(20) DEFAULT('Aktiv')
	);
-- SELECT TABLE Employees
SELECT * FROM Employees;
-- INSERT INTO Employees
INSERT INTO Employees(FullName,DepartmentID,Salary,Status)
VALUES (N'Əli Məmmədov',1,1200,'Aktiv'),
	   (N'Leyla Həsənova',2,1500,'Aktiv'),
	   (N'Rəşad Quliyev',3,2200,'Aktiv'),
	   (N'Nigar Əliyeva',1,1100,'Passiv'),
	   (N'Tural Rəhimov',3,2000,'Aktiv'),
	   (N'Aysel Cəfərova',2,1400,'Passiv')
--1:Students adlı cədvəl yaradın. Sütunlar: StudentID (tam ədəd, primary key), FullName (mətn, 100 simvola qədər, boş ola bilməz), BirthDate (tarix).
CREATE TABLE Students(
	StudentID INT PRIMARY KEY IDENTITY(1,1),
	FullName  NVARCHAR(100) NOT NULL,
	BirtDate Date 
);
--SELECT table Students
SELECT * FROM Students;
--2.Students cədvəlinə 20 simvola qədər mətn saxlayan Phone sütunu əlavə edin.
ALTER TABLE Students ADD Phone VARCHAR(20);
--3.Students cədvəlinə bir tələbə yazın: 1, Aysel Cəfərova, doğum tarixi 2005-04-12.
INSERT INTO Students(FullName,BirtDate)
VALUES (N'Aysel Cəfərova','2005-04-12')
--4.Bir əmrlə Students cədvəlinə iki tələbə əlavə edin: 2, Murad İsmayılov, 2004-11-03 və 3, Günel Abbasova, 2005-01-28.
INSERT INTO Students(FullName,BirtDate)
VALUES (N'Murad İsmayılov','2004-11-03'),(N'Günel Abbasova','2005-01-28');

--5.Employees cədvəlində Rəşad Quliyevin (EmployeeID = 3) maaşını 2400 edin.
UPDATE Employees
SET Salary=2400
WHERE EmployeeID=3;
--6. 1 nömrəli şöbənin bütün işçilərinin maaşını 100 artırın.
UPDATE Employees
SET Salary=Salary+100
WHERE DepartmentID=1;
--7.Statusu Passiv olan işçiləri silmək istəyirik. Silməzdən əvvəl hansı sətirlərin silinəcəyini görmək üçün sorğu yazın.
SELECT * FROM Employees WHERE Status=N'Passiv';
--8.İndi statusu Passiv olan işçiləri silin.
DELETE FROM Employees WHERE Status=N'Passiv';
--9.Students cədvəlini strukturu ilə birlikdə tamamilə silin.
DROP TABLE Students;
--10.Ramin adlı istifadəçiyə Employees cədvəlindən yalnız məlumatı oxumaq icazəsi verin.
GRANT SELECT ON Employees TO Ramin;
--Homeworks
--1.Products adlı cədvəl yaradın. Sütunlar: ProductID (tam ədəd, primary key), ProductName (mətn, 50 simvola qədər, boş ola bilməz), Price (onluq ədəd, cəmi 10 rəqəm, onlardan 2-si vergüldən sonra), Stock (tam ədəd, boş buraxılsa 0 yazılsın).
CREATE TABLE Products(
ProductID INT PRIMARY KEY IDENTITY(1,1),
ProductName NVARCHAR(50) NOT NULL,
Price DECIMAL(10,2),
Stock INT DEFAULT(0)
);
--2.Products cədvəlinə üç məhsul əlavə edin: 1, Noutbuk, 1500, 25. 2, Mouse, 30, 200. 3, Monitor, 450, 40.
INSERT INTO Products(ProductName,Price,Stock)
VALUES (N'Noutbuk',1500,25),(N'Mouse',30,200),(N'Monitor',450,40);
--3.Products cədvəlinə 30 simvola qədər mətn saxlayan Category sütunu əlavə edin.
ALTER TABLE Products ADD Category NVARCHAR(30);
--4.Noutbuk və Monitor məhsullarının kateqoriyasını Kompüter edin (ProductID 1 və 3).
UPDATE Products
SET Category=N'Kompüter'
WHERE ProductID=1 OR ProductID=3;
--5.Products cədvəlinə yeni məhsul əlavə edin: 4, Klaviatura, qiyməti 60. Stock göstərməyin.
INSERT INTO Products(ProductName,Price)
VALUES (N'Klaviatura',60)
--6.Employees cədvəlində maaşı 1500-dən az olan işçilərin statusunu Yoxlanılır edin.
UPDATE Employees
SET Status=N'Yoxlanılır'
WHERE Salary<1500;
--7.Employees cədvəlində 3 nömrəli şöbənin işçilərini silin.
DELETE FROM Employees
WHERE DepartmentID=3;
--8.Products cədvəlindən Category sütununu silin.
ALTER TABLE Products DROP COLUMN Category;
--9.Employees cədvəlində bütün işçilərin maaşını 10 faiz artıran əmri tranzaksiya içində yazın. Nəticəyə baxmaq üçün sorğu əlavə edin, sonra dəyişikliyi geri qaytarın.
BEGIN TRAN
UPDATE Employees
SET Salary=Salary*1.1
SELECT * FROM Employees
ROLLBACK;
--10.Ramin adlı istifadəçidən Employees cədvəlindən oxumaq icazəsini geri alın. Aynur adlı istifadəçiyə isə eyni cədvəldən oxumağı qadağan edin.
REVOKE SELECT ON Employees TO Ramin;
DENY SELECT ON Employees TO Aynur;
