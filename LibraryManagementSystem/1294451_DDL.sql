--								  \* SQL Project: Library Management System */
-- ------------------------------------------------------------------------------------------------------

-- Contents In Order: DDL
--	=> Part 01: Create A Database & Create Database with Attributes
--	=> Part 02: Create Tables with Column Definition Related to The Project
--	=> Part 03: Alter, Modify and Drop Tables & Columns
--	=> Part 04: Create Clustered & NonClustered Index 
--	=> Part 05: Create View With Encryption & SchemaBinding 
--	=> Part 06: Creating Stored Procedure (with join) and use stored procedure to insert, update & delete data) 
--	=> Part 07: Create User Defined Functions (1. Scalar, 
--                                             2. Simple Table Valued, 
--                                             3. Multi-statement Table Valued)             
--	=> Part 08: Create Trigger [For Trigger (on update), After Trigger (on delete) with RAISE ERROR, 
--              Instead of Trigger (on update & delete) with RAISE ERROR]                         --

------------------------------------------------------------------------------------------------------ 
------------------------------------------------ => Part 01 -------------------------------------------
--						Check Database Existence & Create Database with Attributes
---------------------------------------------------------------------------------------------------

USE master
GO

IF exists (SELECT name FROM sys.databases WHERE name = 'LibraryDB') 
BEGIN 
DROP DATABASE LibraryDB 
END 
GO

CREATE DATABASE LibraryDB 
ON PRIMARY 
(
    name = 'LibraryDB_Data_File', 
    filename = 'C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\DATA\LibraryDB_Data_File.mdf', 
    size = 50mb, 
    maxsize = 600mb, 
    filegrowth = 10%
)
LOG ON 
(
    name = 'LibraryDB_Log_File',
    filename = 'C:\Program Files\Microsoft SQL Server\MSSQL16.MSSQLSERVER\MSSQL\DATA\LibraryDB_Log_File.ldf', 
    size = 5mb, 
    maxsize = 100mb, 
    filegrowth = 3mb
	); 
GO

USE LibraryDB 
GO

------------------------------ => Part 02 -----------------------------------------------------------
                 ---- Create Tables with Column Definition -----                             
-------------------------------------------------------------------------------------------------
---------- Table with IDENTITY, PRIMARY KEY, nullability And FOREIGN KEY CONSTRAINT -------------


--- Book Publishers Table 
CREATE TABLE Publishers 
(
   PublisherID INT IDENTITY PRIMARY KEY, 
   PublisherName NVARCHAR(100), 
);  
GO

--- Book Categories/Genres Table 
CREATE TABLE Category  
( 
   CategoryID INT PRIMARY KEY,
   CategoryName VARCHAR(40) NOT NULL UNIQUE, 
);
GO

---- Book Language Table 
CREATE TABLE Language 
( 
   LanguageID INT PRIMARY KEY, 
   Language NVARCHAR (40) NOT NULL
); 
GO

--- Book Authors' Table
CREATE TABLE Authors 
(
   Authorid INT PRIMARY KEY NOT NULL, 
   FirstName NVARCHAR(60), 
   LastName NVARCHAR(60), 
   BirthYear INT, 
   Nationality NVARCHAR(50)
); 
GO

--- Library Members Information's Table
CREATE TABLE Members 
(
   MemberID INT PRIMARY KEY NOT NULL, 
   Member_Name NVARCHAR(60), 
   Age INT,
   Email NVARCHAR(MAX), 
   Phone NVARCHAR(60), 
   Address NVARCHAR(60),
   Registration_date DATE, 
   Member_Type NVARCHAR(10), 
   Membership_status NVARCHAR(50) NOT NULL
); 
GO

--- Libray Staff and Employee Information's Table 
CREATE TABLE Staff
(
   StaffID INT PRIMARY KEY NOT NULL, 
   Staff_Name NVARCHAR(60), 
   Email NVARCHAR(MAX), 
   Address NVARCHAR(60), 
   Phone INT, 
   Position VARCHAR (20), 
   Salary MONEY
); 
GO

--- Books Table    ----- Table in 3NF
CREATE TABLE Books 
(
   BookID INT PRIMARY KEY NONCLUSTERED NOT NULL, 
   Book_Title NVARCHAR(40), 
   ISBN VARCHAR(20),
   AuthorID INT REFERENCES Authors (AuthorID),
   Publication_Year INT,
   PublisherID INT REFERENCES Publishers (PublisherID), 
   Edition NVARCHAR(20),
   CategoryID INT REFERENCES Category(CategoryID), 
   LanguageID INT REFERENCES Language(LanguageID) 
); 
GO

--- Book & Authors Relational Table (Foreign key references) 
CREATE TABLE Book_Authors 
(
   Book_Authors_ID INT IDENTITY PRIMARY KEY, 
   BookID INT REFERENCES Books(BookID), 
   AuthorID INT REFERENCES Authors(AuthorID)
); 
GO

--- Book Copies' relational Table (Foreign Key References)
CREATE TABLE Book_Copies 
( 
    CopyID INT PRIMARY KEY, 
	BookID INT REFERENCES Books (BookID), 
	Copies_Amount INT
);
GO

-- Book Checkouts Table (when a member borrows a book)        ---- Table In 3NF 
CREATE TABLE Checkouts 
(
   CheckoutID INT PRIMARY KEY IDENTITY (1,1) NOT NULL, 
   BookID INT REFERENCES Books (BookID), 
   CopyID INT REFERENCES Book_Copies (CopyID), 
   MemberID INT REFERENCES Members (MemberID),
   StaffID INT REFERENCES Staff(StaffID), 
   Checkout_Date DATE,
   Due_Date DATE,
   Return_Date DATE 
); 
GO


------------------------------ => Part03 ------------------------------------------------------
--		          Alter, Drop And Modify Tables & Columns                               ----
--------------------------------------------------------------------------------------------
---------------- Alter Table --------------
ALTER TABLE Members 
ADD NID_Card CHAR(13); 
GO 

---------------- Modify Column Definition ------------- 
ALTER TABLE Checkouts
ALTER COLUMN Checkout_Date DATE NOT NULL; 
GO 

---------------- Drop column -----------------
ALTER TABLE Book_Authors  
DROP COLUMN BookID        
GO 

---------------- Drop Table ------------------------ 
IF OBJECT_ID ('Book_Authors') IS NOT NULL 
DROP TABLE Book_Authors 
GO


------------------------------ => Part04  ------------------------------
		      --    Create Clustered And Nonclustered Index   ----
--------------------------------------------------------------------------

-- Clustered Index  
CREATE CLUSTERED INDEX IX_Books
ON Books (ISBN) 
GO 

-- Non-Clustered Index
CREATE NONCLUSTERED INDEX NIX_Member
ON Members (Phone) 
GO


------------------------------ => Part 05  ------------------------------
						   -- Create A View --
--------------------------------------------------------------------------
------------ Create a view for students from members table --------------
CREATE VIEW vwStudents
AS
SELECT MemberID, Member_Name, Age, Email, Phone, Address, Registration_Date, Member_Type, Membership_status, NID_Card 
FROM Members 
WHERE Age > 18
GO 
--- Test 
SELECT * FROM vwStudents 
GO

-------------Create view with Encryption using 3 tables where i find books by category ----
CREATE VIEW vwPoetryBooks
WITH ENCRYPTION
AS 
SELECT b.BookID, 
       b.Book_title, 
       b.ISBN, 
       c.CategoryName 
FROM dbo.Books AS b 
    JOIN dbo.Checkouts AS ck 
ON b.BookID = ck.BookID 
	JOIN dbo.Category AS c 
ON c.CategoryID = b.categoryID 
WHERE Categoryname = 'Poetry' 
GO 
--- Test 
SELECT * FROM dbo.vwPoetryBooks 
GO 

------------------- Create view with schemabinding using staff table ------------------------
CREATE VIEW vwStaff 
WITH SCHEMABINDING 
AS 
SELECT StaffID, 
       Staff_Name, 
	   Email, 
	   Address, 
	   Phone, 
	   Position, 
	   Salary 
FROM dbo.Staff 

--- Test 
SELECT * FROM dbo.Staff 
GO 


------------------------------ => Part 06 ----------------------------------------------
						--	 Stored Procedure  --
--------------------------------------------------------------------------------------
----------------------- Stored Procedure with join -----------------------------------
CREATE PROC spBook_authors
AS
SELECT B.Book_Title, 
       A.Firstname, 
	   A.Lastname, 
	   B.Publication_Year
FROM Books AS B JOIN Authors AS a
ON B.bookID = A.AuthorID 
GO 

---- Execute Stored procedure 
EXEC spBook_authors 
GO 

------------------------------------- Add New Library Members using stored procedure (insert data)--------------------- 
CREATE PROC spNewMembers 
                        @Memberid INT,
                        @Member_Name NVARCHAR(60),
						@Age INT,
                        @Email NVARCHAR(MAX),
                        @Phone INT, 
                        @Address NVARCHAR(60), 
                        @Registration_date DATE,
						@Member_Type NVARCHAR(10),
                        @Membership_status NVARCHAR(50), 
						@NID_Card CHAR(13)
AS
INSERT INTO members (memberid, Member_Name, Age, email, phone, address, registration_date, Member_Type, Membership_status, NID_Card) 
VALUES (@memberid, @Member_Name, @Age, @email, @phone, @address, @registration_date, @Member_Type, @membership_status, @NID_Card); 
GO

----- Execute Stored Procedure 
EXEC spNewMembers @memberid = 9, @Member_name = 'Mili Rahman', @Age = 21, @email = 'mili@email.com', @phone = '01988765490', @address = 'Sylhet',
@registration_date = '2025-12-31', @Member_Type = 'Student', @membership_status = 'Active', @NID_Card = '2344198876'
GO

--- Test 
SELECT * FROM members
GO

---------------- Stored Procedure For Update Data -----------------------------------------
CREATE PROC spUpdateAuthors @AuthorID INT, 
                            @Firstname NVARCHAR (60), 
							@LastName NVARCHAR (60),
							@BirthYear INT, 
							@Nationality NVARCHAR (50)
AS 
UPDATE Authors 
SET FirstName = @Firstname, Lastname = @LastName, BirthYear = @BirthYear, Nationality = @Nationality 
WHERE AuthorID = @AuthorID; 
GO 

EXEC spUpdateAuthors 11, 'John', 'Sharp', 1967, 'British'; 
GO

--- Check 
SELECT * FROM Authors 
GO 


---------------- Stored Procedure For Delete Data -----------------------------------
CREATE PROC spDeleteCategory @CategoryID INT, 
                             @CategoryName VARCHAR (40)
AS 
DELETE FROM Category WHERE @CategoryID = CategoryID 
GO 

EXEC spDeletecategory 7, 'Science Fiction'
GO 

--- Check
SELECT * FROM Category 
GO

------------------------------ => Part 07  ------------------------------
					--- User defined Functions --
--------------------------------------------------------------------------
-------- Part 07: User defined Functions (1. Scalar Function where i count total copies of a single book)--------------

CREATE FUNCTION fnTotalcopies (@bookID INT)
RETURNS INT 
AS
BEGIN 
DECLARE @total INT
SELECT @total = count(*)*50 FROM books  
WHERE BookID = 10
RETURN @total 
END 
GO

SELECT dbo.fnTotalcopies(10) AS TotalCopies 
GO

----- Part 07: User Defined Functions (2. Inline Table-Valued Function: Orders Between Dates) ---------

CREATE FUNCTION fncheckoutdate (@fromdate DATE, @todate DATE)
RETURNS TABLE 
AS 
RETURN
(
   SELECT C.checkoutID, 
          B.bookID, 
	      M.memberID
FROM Checkouts AS C JOIN Books AS B 
ON B.BookID = C.BookID JOIN Members M 
ON M.MemberID = C.MemberID 
WHERE C.Checkout_Date BETWEEN @fromdate and @todate 
GROUP BY C.CheckoutID, M.MemberID, B.BookID 
); 
GO 

SELECT * FROM dbo.fncheckoutdate ('2026-01-01','2026-01-31'); 
GO
SELECT * FROM dbo.fncheckoutdate ('2025-01-01','2025-01-31'); 
GO

----- Part 07: User defined Functions (3. Multi statement table valued function: find copies of books by genre) ---------

CREATE FUNCTION fnCopiesofbooksbygenre 
(
  @genre NVARCHAR(60), 
  @quantity INT
) 
RETURNS @table TABLE 
(
     BookID INT, 
     Book_Title NVARCHAR(60), 
	 ISBN VARCHAR(20),
     Publication_Year int, 
     PublisherName NVARCHAR(100),
     Edition NVARCHAR(20),
     CategoryName VARCHAR(40), 
     Language NVARCHAR(40),
     Copies_amount int
)
AS 
  BEGIN
    INSERT INTO @table 
       SELECT B.BookID, B.Book_Title, B.ISBN, B.Publication_Year, P.PublisherName, B.Edition, 
        C.CategoryName, L.Language, BC.Copies_Amount
FROM dbo.Books AS B JOIN dbo.Publishers AS P
ON B.PublisherID = P.PublisherID 
JOIN dbo.Category AS C 
ON B.CategoryID = C.CategoryID 
JOIN dbo.Language as L 
ON B.LanguageID = L.LanguageID 
JOIN Book_Copies AS bc ON bc.BookID = b.BookID 
WHERE CategoryName = @genre and Copies_amount = @quantity
RETURN 
END 
GO 

---- Test 
SELECT * FROM dbo.fnCopiesofbooksbygenre ('poetry', 22)  
GO 

--- Test  
SELECT * FROM Books 
GO 


------------------------------ => Part 08  ------------------------------------------
						---	For/After/Instead Of Trigger -----
------------------------------------------------------------------------------------
--------- Create a FOR trigger for update a single row in books table --------------- 
CREATE TRIGGER trgBooks 
ON dbo.Books 
FOR UPDATE 
AS 
  BEGIN 
     DECLARE @updatecount INT 
     SELECT @updatecount = COUNT(*) FROM inserted 
   IF @updatecount > 1 
       BEGIN
         RAISERROR ('Cannot update more than 1 row at a time', 16, 1)
         ROLLBACK TRANSACTION 
         RETURN 
       END 
   ELSE 
    BEGIN 
      PRINT 'Single row update successful.'
    END 
  END 
GO 

----------- Creating AFTER Delete Trigger on book_copies table with raise error --------------------------

CREATE TRIGGER dbo.trgBookCopies 
ON dbo.Book_Copies 
AFTER DELETE 
AS 
BEGIN 
     IF EXISTS (SELECT * FROM deleted)
	 BEGIN 
	 RAISERROR ('Book Copies deletion not allowed', 16, 1)
	 ROLLBACK TRANSACTION
	 END 
END
GO 

----------- Creating INSTEAD OF update, delete Trigger on books table with raise error----------------------

CREATE TRIGGER dbo.trgCheckouts 
ON dbo.Checkouts 
INSTEAD OF UPDATE, DELETE
AS 
BEGIN 
  DECLARE @updatecount INT 
  DECLARE @deletecount INT 

  SELECT @updatecount = COUNT(*) FROM inserted; 
  SELECT @deletecount = COUNT(*) FROM deleted; 

  IF @updateCount>1
   BEGIN 
     RAISERROR ('Cannot update more than 1 row at a time.', 16, 1)
	 RETURN
   END
  IF @deletecount>0
   BEGIN
	 RAISERROR('Cannot delete any rows.', 16, 1)
	 RETURN
   END
END 
GO 

--- test (update)
UPDATE dbo.Checkouts SET Checkout_Date = '2026-02-08' WHERE MemberID = 10
GO -- (this works)

UPDATE dbo.Checkouts SET Checkout_Date = '2026-02-08'  
GO -- (this doesn't work because of trgger)

-- test 
DELETE FROM dbo.Checkouts WHERE MemberID = 10
GO --- (trigger fired.) 
