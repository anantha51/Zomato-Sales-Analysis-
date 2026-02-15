CREATE DATABASE Zomato_Sales_Analysis;

select * from main2;
select * from country;
select * from currency;

select count('restaurant name') from main2;

  -- Q1 Create Salespeople table
CREATE TABLE Salespeople (
    snum INT PRIMARY KEY,
    sname VARCHAR(50),
    city VARCHAR(50),
    comm DECIMAL(4,2)
);

--  Insert data
INSERT INTO Salespeople (snum, sname, city, comm) VALUES
(1001, 'Peel', 'London', 0.12),
(1002, 'Serres', 'San Jose', 0.13),
(1003, 'Axelrod', 'New york', 0.10),
(1004, 'Motika', 'London', 0.11),
(1007, 'Rafkin', 'Barcelona', 0.15);
SELECT * FROM Salespeople;

-- Q2 Create Cust table
CREATE TABLE Cust (
    cnum INT PRIMARY KEY,
    cname VARCHAR(50),
    city VARCHAR(50),
    rating INT,
    snum INT,
    FOREIGN KEY (snum) REFERENCES Salespeople(snum)
);

--  Insert data
INSERT INTO Cust (cnum, cname, city, rating, snum) VALUES
(2001, 'Hoffman', 'London', 100, 1001),
(2002, 'Giovanne', 'Rome', 200, 1003),
(2003, 'Liu', 'San Jose', 300, 1002),
(2004, 'Grass', 'Berlin', 100, 1002),
(2006, 'Clemens', 'London', 300, 1007),
(2007, 'Pereira', 'Rome', 100, 1004),
(2008, 'James', 'London', 200, 1007);
SELECT * FROM Cust;


-- Q3 Create Orders table
CREATE TABLE Orders (
    onum INT PRIMARY KEY,
    amt DECIMAL(10,2),
    odate DATE,
    cnum INT,
    snum INT,
    FOREIGN KEY (cnum) REFERENCES Cust(cnum),
    FOREIGN KEY (snum) REFERENCES Salespeople(snum)
);

--  Insert data
INSERT INTO Orders (onum, amt, odate, cnum, snum) VALUES
(3001, 18.69, '1994-10-03', 2008, 1007),
(3002, 1900.10, '1994-10-03', 2007, 1004),
(3003, 767.19, '1994-10-03', 2001, 1001),
(3005, 5160.45, '1994-10-03', 2003, 1002),
(3006, 1098.16, '1994-10-04', 2008, 1007),
(3007, 75.75, '1994-10-05', 2004, 1002),
(3008, 4723.00, '1994-10-05', 2006, 1001),
(3009, 1713.23, '1994-10-04', 2002, 1003),
(3010, 1309.95, '1994-10-06', 2004, 1002),
(3011, 9891.88, '1994-10-06', 2006, 1001);
SELECT * FROM Orders;


  -- Q4 4.Write a query to match the salespeople to the customers according to the city they are living
SELECT 
    s.sname AS Salesperson,
    c.cname AS Customer,
    s.city
FROM Salespeople s
JOIN Cust c 
    ON TRIM(LOWER(s.city)) = TRIM(LOWER(c.city))
WHERE TRIM(LOWER(s.city)) <> 'san jose';
 
 
 
 
  -- Q5	Write a query to select the names of customers and the salespersons who are providing service to them. 
 
SELECT 
    c.Cname AS Customer_Name,
    s.Sname AS Salesperson_Name
FROM 
    Orders o
JOIN 
    Cust c ON o.Cnum = c.Cnum
JOIN 
    Salespeople s ON o.Snum = s.Snum;

 
 
 
   -- Q6 Write a query to find out all orders by customers not located in the same cities as that of their salespeople.

SELECT 
    Orders.Onum,
    Orders.Amt,
    Orders.Odate,
    Cust.Cname AS Customer_Name,
    Cust.City AS Customer_City,
    Salespeople.Sname AS Salesperson_Name,
    Salespeople.City AS Salesperson_City
FROM 
    Orders
JOIN 
    Cust ON Orders.Cnum = Cust.Cnum
JOIN 
    Salespeople ON Orders.Snum = Salespeople.Snum
WHERE 
    Cust.City <> Salespeople.City;

 
 
  --  Q7  Write a query that lists each order number followed by name of customer who made that order.
 
SELECT 
    Orders.Onum,
    Cust.Cname AS Customer_Name
FROM 
    Orders
JOIN 
    Cust ON Orders.Cnum = Cust.Cnum;
 
 
 
   -- Q8	Write a query that finds all pairs of customers having the same rating
 
 SELECT 
    c1.Cname AS Customer1,
    c2.Cname AS Customer2,
    c1.Rating
FROM 
    Cust c1
JOIN 
    Cust c2 
    ON c1.Rating = c2.Rating
   AND c1.Cnum < c2.Cnum;



  -- Q9	Write a query to find out all pairs of customers served by a single salesperson

SELECT 
    c1.Cname AS Customer1,
    c2.Cname AS Customer2,
    c1.Snum AS Salesperson_Number
FROM 
    Cust c1
JOIN 
    Cust c2 
    ON c1.Snum = c2.Snum
   AND c1.Cnum < c2.Cnum;


  -- Q10	Write a query that produces all pairs of salespeople who are living in same city.

SELECT 
    s1.Sname AS Salesperson1,
    s2.Sname AS Salesperson2,
    s1.City
FROM 
    Salespeople s1
JOIN 
    Salespeople s2 
    ON s1.City = s2.City
   AND s1.Snum < s2.Snum;
   
   
  -- Q 11 Write a Query to find all orders credited to the same salesperson who services Customer 2008

 SELECT 
    o.Onum,
    o.Amt,
    o.Odate,
    o.Snum AS Salesperson_Number
FROM 
    Orders o
WHERE 
    o.Snum = (
        SELECT Snum
        FROM Cust
        WHERE Cnum = 2008
    );


  -- Q 12  Write a Query to find out all orders that are greater than the average for Oct 4th

SELECT DISTINCT Odate
FROM Orders
ORDER BY Odate;

SELECT AVG(Amt) AS Avg_Oct4
FROM Orders
WHERE DAY(Odate) = 4 
  AND MONTH(Odate) = 10;



  -- Q13	Write a Query to find all orders attributed to salespeople in London

SELECT 
    o.Onum,
    o.Amt,
    o.Odate,
    c.Cname AS Customer_Name,
    s.Sname AS Salesperson_Name,
    s.City AS Salesperson_City
FROM 
    Orders o
JOIN 
    Salespeople s ON o.Snum = s.Snum
JOIN 
    Cust c ON o.Cnum = c.Cnum
WHERE 
    s.City = 'London';


  -- Q14	Write a query to find all the customers whose cnum is 1000 above the snum of Serres. 

SELECT 
    Cname,
    Cnum,
    Snum
FROM 
    Cust
WHERE 
    Cnum = (
        SELECT Snum + 1000
        FROM Salespeople
        WHERE Sname = 'Serres'
    );


  -- Q 15	Write a query to count customers with ratings above San Jose’s average rating.

SELECT AVG(Rating) AS SanJose_Avg
FROM Cust
WHERE City = 'San Jose';

SELECT COUNT(*) AS Customers_Above_Avg
FROM Cust
WHERE Rating > (
    SELECT AVG(Rating)
    FROM Cust
    WHERE City = 'San Jose'
);


  -- Q16	Write a query to show each salesperson with multiple customers.

SELECT 
    s.Sname AS Salesperson_Name,
    s.Snum AS Salesperson_Number,
    COUNT(c.Cnum) AS Customer_Count
FROM 
    Salespeople s
JOIN 
    Cust c ON s.Snum = c.Snum
GROUP BY 
    s.Sname, s.Snum
HAVING 
    COUNT(c.Cnum) > 1;
    
    
  -- END

