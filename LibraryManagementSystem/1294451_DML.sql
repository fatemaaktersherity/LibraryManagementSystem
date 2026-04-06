--
						 --- \* SQL Project: Library Management System */ ---
-- --------------------------------------------------------------------------------------------------

-- Contents In Order: DML
--	  => Part 01: INSERT DATA into all tables using INSERT INTO keyword
--    => Part 02: INSERT DATA INTO TABLE THROUGH STORED PROCEDURE
--                INSERT, UPDATE & DELETE DATA 				   					 
--	  => Part 03: QUERY (
--             1. INNER JOIN With Order By Clause, 
--             2. OUTER JOIN With Where Clause, 
--             3. CROSS JOIN, 
--             4. OFFSET FETCH, 
--             5. DISTINCT WITH CORRELATED Subquery, 
--             6. LIKE operator & LIKE with (^),
--             7. IN, NOT IN with AND & COMPARISON OPERATOR, 
--             8. IS NULL clause, 
--             9. TOP clasue WITH TIES & ORDER BY
--             10. UNION, 
--             11. AGGREGATE FUNCTION with GROUP BY, Aggregate Function With Group By & Having Clause,
--             12. CUBE, ROLLUP, GROUPING SETS operator 
--             13. Subqueries with EXISTS operator, 
--             14. CTE, 
--             15. MERGE, 
--             16. CASE, 
--             17. IIF,
--             18. ISNULL)  	
--	  => Part 04: RANKING FUNCTIONS, ANALYTICAL FUNCTIONS 
--	  => Part 05: System Stored Procedure(Sp_Helptext) To Get Unencrypted Stored Procedure Script 
--	----------------------------------------------------------------------------------------------------
-----------------------------------  => Part 01  ----------------------------------------------------------
--					Insert Data into all tables using INSERT INTO keyword
--------------------------------------------------------------------------------------------------------

USE LibraryDB 
GO 

--- Insert data into Table 01: Category --
INSERT INTO Category (CategoryID, Categoryname) 
VALUES (1, 'Poetry'), 
       (2, 'Fiction'), 
	   (3, 'Dystopian'),
	   (4, 'Mistery'),
	   (5, 'Romance'), 
	   (6, 'Science Fiction'); 
GO 

SELECT * FROM Category 
GO 

--- Insert data into Table 02: Language -- 
INSERT INTO Language (LanguageID, Language)
VALUES (1, 'Bengali'),
       (2, 'English');
GO 

SELECT * FROM Language 
GO 

--- Insert Data into Table 03: publishers ---
INSERT INTO Publishers (PublisherName) 
VALUES ('Penguin Classics'),
       ('Signet Classic'), 
	   ('Penguin India'),
	   ('Ananada Publishers'),
	   ('Ananya'),
	   ('Seagull Books'),
	   ('Bengali Publishers'),
	   ('Scribner'); 
GO 

SELECT * FROM Publishers 
GO

--- Insert data into Table 04: Books --- 
INSERT INTO Books (BookID, Book_Title, ISBN, AuthorID, Publication_Year, PublisherID, Edition, CategoryID, LanguageID)
VALUES (1, 'Pride and Prejudice', '978-0-141439-51-8', 1, 1813, 1, '1st edition', 5, 2),
       (2, '1984','978-0-451524-93-5', 3, 1949, 2, '2nd edition', 3, 2),
       (3, 'The Great Gatsby', '978-0-743273-56-5', 4, 1925, 8, '4th edition', 2, 2),
       (4, 'Gitanjali','978-0-143419-56-3', 2, 1910, 1, '3rd edition', 1, 2),
       (5, 'Devdas', '978-0-143029-26-7', 10, 1917, 3, '7th edition', 5, 2),
       (6, 'Sultan"s Dream', '978-0-143137-05-4', 7, 1905, 3, '5th edition', 2, 2),
       (7, 'Misir Ali Series', '978-9-844121-78-2', 5, 1985, 5, '8th edition', 4, 1),
       (8, 'Pratham Alo', '978-8-177568-29-5', 6, 1997, 4, '9th edition', 2, 1),
       (9, 'hajar churashir maa', '978-0-445673-21-3', 9, 1974, 6, '11th edition', 2, 2),
       (10, 'Agnibina', '978-9-844100-42-8', 8, 1922, 7, '10th edition', 1, 1); 
GO

SELECT * FROM Books 
GO 

--- Insert data into Table 05: Authors --- 
INSERT INTO Authors (AuthorID, FirstName, LastName, BirthYear, Nationality)
VALUES (1, 'Jane', 'Austin', 1775, 'British'), 
       (2, 'Rabindranath', 'Tagore', 1861, 'Indian'), 
       (3, 'George', 'Orwell', 1903, 'British'), 
       (4, 'F. Scott', 'Fitzgerald', 1896, 'American'), 
       (5, 'Humayun', 'Ahmed', 1948, 'Bangladeshi'), 
       (6, 'Sunil', 'Gangopadhyay', 1934, 'Indian'), 
       (7, 'Begum', 'Rokeya', 1880, 'Bangladeshi'), 
       (8, 'Kazi Nazrul', 'Islam', 1899, 'Bangladeshi'), 
       (9, 'Mahasweta', 'Devi', 1926, 'Indian'), 
       (10, 'Sarat Chandra', 'Chattopadhyay', 1876, 'Indian'); 
GO 

SELECT * FROM Authors 
GO 
 
---- Insert data into Table 06: Book_Copies --- 
INSERT INTO Book_Copies (CopyID, BookID, Copies_Amount) 
VALUES (1, 1, 20), 
       (2, 2, 8),
	   (3, 3, 10),
	   (4, 4, 18),
	   (5, 5, 29),
	   (6, 6, 24),
	   (7, 7, 55),
	   (8, 8, 46),
	   (9, 9, 13),
	   (10, 10, 22);
GO 
SELECT * FROM book_Copies 
GO 
       
---- Insert data into Table 07: Staff --- 
INSERT INTO STAFF (StaffID, Staff_Name, Email, Address, Phone, Position, Salary)
VALUES (111, 'Abdul Karim', 'abkarim@email.com', 'Chattogram', 99876567, 'Librarian', 12000),
       (112, 'rofiqul Islam', 'rfk02@email.com', 'Dhaka', 02377655, 'Asst librarian', 18000),
	   (113, 'Kamal Hossain', 'khossain98@email.com', 'Mirpur', 98065607, 'Clerk', 9000),
	   (114, 'NasirUddin', 'nasir@email.com', 'Kalyanpur', 01265739, 'Office Asst', 10000),
	   (115, 'Salma Parvin', 'salma@email.com', 'Barisal', 08896342, 'Manager', 12000);
GO 

SELECT * FROM Staff 
GO 

----- Insert data into Table: 08 Checkouts table through Stored Procedure ---
EXEC spNewMembers @memberid = 10, @Member_name = 'Emily johnson', @Age = 23, @email = 'emily@email.com', @phone = '019987987', @address = '123 main street',
@registration_date = '2022-01-09', @Member_Type = 'Student', @membership_status = 'Active', @NID_Card = '555-0101';
GO

EXEC spNewMembers @memberid = 11, @Member_name = 'Sarah Williams', @Age = 15, @email = 'swilliams@email.com', @phone = '01889765', @address = '789 oak avenue',
@registration_date = '2024-01-12', @Member_Type = 'Student', @membership_status = 'Inactive', @NID_Card = '555-0108';
GO

EXEC spNewMembers @memberid = 12, @Member_name = 'Ahmad Faizal', @Age = 24, @email = 'ahmadfaizal@email.com', @phone = '01877234', @address = '23 manikmia avenue',
@registration_date = '2021-01-12', @Member_Type = 'Student', @membership_status = 'Active', @NID_Card = '880-2345';
GO

SELECT * FROM members 
GO 

---- Insert data into Table 09: Checkouts --- 
INSERT INTO Checkouts (BookID, CopyID, MemberID, StaffID, Checkout_Date, Due_Date, Return_Date)
VALUES (6, 6, 11, 111, '2025-11-27', '2025-01-13', '2026-01-2'),
       (4, 4, 12, 111, '2026-02-03', '2026-02-23', '2026-02-10'),
       (2, 2, 11, 111, '2026-04-07', '2026-04-30', Null),
	   (10, 10, 10, 111, '2026-06-01', '2026-06-30', Null), 
	   (1, 1, 9, 111, '2026-07-13', '2026-07-31', Null);	   
GO 

SELECT * FROM Checkouts 
GO 

------------------------------  => Part 02  ------------------------------
				      -- Insert/Update/Delete Data --
--------------------------------------------------------------------------
---------------- Insert data through stored procedure --------------------
INSERT INTO vwStudents (MemberID, Member_Name, Age, Email, Phone, Address, Registration_Date, Member_Type, Membership_status, NID_Card)
Values (13, 'Zarin Khan', 19, 'Zarink@email.com', '882-0987', 'lalmatia', '2023-05-16', 'Student', 'Active', '222-5876');
GO

SELECT * FROM vwStudents
GO 

----------------- Update Data-------------- 
UPDATE Checkouts 
SET Return_Date = '2026-06-14' 
WHERE CheckoutID = 4 
GO 

SELECT * FROM Checkouts 
GO 

--------------- Delete Data ----------------- 
DELETE FROM Checkouts 
WHERE CheckoutID = 5
GO

SELECT * FROM Checkouts 
GO

-----------------------------------------------------------------------------------------------------
                            --  => Part 03:  QUERY  --
-----------------------------------------------------------------------------------------------------
-------------------=> Part 03: QUERY (1. INNER JOIN With Order By Clause) ---------------------------
SELECT b.book_title, l.language 
FROM Books AS b INNER JOIN Language AS L 
ON B.LanguageID = L.LanguageID 
ORDER BY B.Edition 
GO 

------------- Part 03: QUERY (2. Outer Join with where Clause) -----------------
SELECT b.book_title, b.isbn, a.firstName, a.lastname, b.publication_year
FROM Books AS b LEFT JOIN authors AS a 
ON b.authorID = a.authorid
WHERE publication_year > 1950
GO 

---------------- Part 03: QUERY (3. CROSS JOIN) --------------
SELECT * FROM Books CROSS JOIN Book_Copies
GO

---------------- Part 03: QUERY (4. OFFSET FETCH) --------------
SELECT StaffID, Staff_Name, Position, Salary 
FROM Staff 
ORDER BY Salary DESC 
OFFSET 0 rows 
FETCH FIRST 5 ROWS ONLY
GO 

---------------- Part 03: QUERY (5. Distinct with correlated subquery) --------------
SELECT DISTINCT Member_Name, 
(   SELECT MAX(Checkout_Date) FROM Checkouts 
    WHERE Checkouts.MemberID = Members.MemberID
) AS 'Latest Checkout'
FROM Members 
GO 

---------------- Part 03: QUERY (6. LIKE operator & LIKE with (^))
---------------- Like Operator --------------
SELECT * 
FROM Members 
WHERE Member_Name LIKE '[A-T]%'
GO

--------------- Like with ^ -------------------------------------
SELECT * 
FROM Members 
WHERE Member_Name LIKE '[^A-T]%'
GO

------------------ Part 03: QUERY (7. IN, NOT IN with AND & COMPARISON OPERATOR) ------------
--------------IN ---------------------------------
SELECT * FROM Members 
WHERE Address IN ('sylhet')
GO 

------------------- NOT IN with AND & comparison operator ------
SELECT * FROM Staff 
WHERE Address NOT IN ('Dhaka') AND Salary > 10000
GO 

---------------------- Part 03: QUERY (8. IS NULL clause)  ------------------------
SELECT * 
FROM Checkouts 
WHERE return_date IS NULL 
GO 

---------------- Part 03: QUERY (9. Top Clause With Ties and ORDER BY)  --------------
SELECT TOP 3 WITH TIES *
FROM Members 
ORDER BY Registration_date ASC
GO 

----------------  Part 03: QUERY (10. Union) --------------
SELECT Book_Title FROM Books 
WHERE LanguageID = 1
UNION 
SELECT CategoryName FROM Category 
GO

----------------  Part 03: QUERY (11. Aggregate Function with group by & Having clause) --------------
------------ group by ------------------
SELECT SUM (Salary) 'Total Staff Salary', 
MAX(Salary) 'Highest staff salary', MIN (Salary) 'lowest staff salary'
FROM Staff
GROUP BY Position 
GO

--------- Having Clause --------------
SELECT StaffID, AVG(Salary) AS 'AVG Staff Salary' 
FROM Staff 
GROUP BY StaffID 
HAVING AVG(Salary) > 5000
GO

------------------ Part 03: QUERY (12. CUBE, ROLLUP, GROUPING SETS operator) ------------------------------
---------------- Cube Operator --------------
SELECT FirstName, LastName 
FROM Authors 
WHERE Nationality = 'Indian'
GROUP BY Firstname, Lastname WITH CUBE
GO

----------------- Rollup operator ------------------
SELECT FirstName, LastName 
FROM Authors 
WHERE Nationality = 'Indian'
GROUP BY Firstname, Lastname WITH ROLLUP
GO

---------------- Grouping Sets --------------
SELECT MemberID, Member_Name
FROM Members 
GROUP BY GROUPING SETS (MemberID, Membership_status, Member_Name) 
GO 

---------------- Part 03: QUERY (13. Subqueries with EXISTS operator) --------------
SELECT ISBN 
FROM Books 
WHERE EXISTS 
(
SELECT * FROM Publishers 
WHERE Books.PublisherID = Publishers.PublisherID
)
GO

---------------- Part 03: QUERY (14. CTE) --------------
WITH Members_CTE 
AS 
(
   SELECT * 
   FROM members 
   WHERE Age > 18 
) 
SELECT * FROM Members_CTE 
GO 

---------------- Part 03: QUERY (15. Merge) --------------
MERGE category AS target
USING (SELECT DISTINCT CategoryID FROM books) AS source 
ON target.categoryID = source.categoryID
WHEN MATCHED THEN 
     UPDATE SET 
       target.categoryID = source.categoryID;
GO  

---------------- Part 03: QUERY (16. Case) --------------
SELECT StaffID, Staff_Name, 
CASE 
    WHEN salary > 15000 THEN 'High'
    WHEN salary > 10000 THEN 'Medium'
    ELSE 'Low'
END 
FROM Staff 
GO 

---------------- Part 03: QUERY (17. IIF) --------------
SELECT StaffID, 
IIF (Address = 'Dhaka', 'Mirpur', 'Chattogram') AS 'City' 
FROM Staff 
GO 

---------------- Part 03: QUERY (18. ISNULL) --------------
SELECT checkoutID, 
ISNULL (return_date, '2026-04-19') AS 'return_date'
FROM Checkouts 
GO 
-------------------------------------------------------------------------------------------------------------
----			=> Part 04: RANKING FUNCTIONS, ANALYTICAL FUNCTIONS      ----------------------------------
--------------------------   Ranking Function    -----------------------------
SELECT 
ROW_NUMBER () OVER(ORDER BY BookID) AS 'Row_number',
RANK() OVER(ORDER BY memberID) AS 'Ranking members',
DENSE_RANK() OVER(ORDER BY checkoutID) AS 'Dense_Rank by checkout',
NTILE(5) OVER(ORDER BY staffid) AS 'NTILE by staff',
BookId,
memberid,
checkoutid, 
staffid
FROM checkouts
ORDER BY memberID
GO

---------------------------- analytic function ---------------------------------------------------------
SELECT staffid, salary, 
    FIRST_VALUE(Salary) OVER(ORDER BY staffid) AS 'first salary', 
    LAST_VALUE(salary) OVER (ORDER BY staffid ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS 'Last salary'
FROM staff 
GO 

---------------------------------------------------------------------------------------------------------------
--			=> Part 05: System Stored Procedure(Sp_Helptext) To Get Unencrypted Stored Procedure Script -
--------------------------------------------------------------------------------------------------------------
EXEC sp_helptext spNewmembers 
GO