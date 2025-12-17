USE CineMofie

--1
SELECT 
    UPPER(ms.StaffName) AS Staffs,
    ph.PurchaseDate,
    COUNT(th.TransactionID) AS TotalFoodPurchase
FROM 
    MsStaff ms
JOIN 
    PurchaseHeader ph ON ms.StaffID = ph.StaffID
	JOIN TransactionHeader th on ms.StaffID = th.StaffID 
WHERE 
    ms.StaffGender = 'Male'
    AND YEAR(ph.PurchaseDate) = 2019
GROUP BY 
    ms.StaffName, ph.PurchaseDate;


	--2
SELECT 
    ph.PurchaseID,
    LOWER(ms.SupplierName) AS SupplierName,
    SUM(pd.DrinkQuantity) AS TotalDrinkPurchase
FROM 
    PurchaseHeader ph
JOIN 
    MsSupplier ms ON ph.SupplierID = ms.SupplierID
JOIN 
    PurchaseDetail pd ON ph.PurchaseID = pd.PurchaseID
WHERE 
    TRY_CAST(SUBSTRING(ph.PurchaseID, 3, LEN(ph.PurchaseID) - 2) AS INT) % 2 = 0
GROUP BY 
    ph.PurchaseID, ms.SupplierName
HAVING 
    SUM(pd.DrinkQuantity) < 5; 

   --3
SELECT 
    FORMAT(th.TransactionDate, 'MMM dd. yyyy') AS FormattedTransactionDate,
    MAX(f.FoodPrice) AS HighestFoodPriceSold,
    MIN(d.DrinkPrice) AS LowestDrinkPriceSold
FROM 
    TransactionHeader th
JOIN 
    TransactionDetail td ON th.TransactionID = td.TransactionID
LEFT JOIN 
    MsFood f ON td.FoodID = f.FoodID
LEFT JOIN 
    MsDrink d ON td.DrinkID = d.DrinkID
WHERE 
    th.TransactionDate < '2013-06-01'
GROUP BY 
    th.TransactionID, th.TransactionDate;

--4
SELECT LOWER(SUBSTRING(ms.StaffName, 1, CHARINDEX(' ', ms.StaffName + ' ')- 1)) AS StaffFirstName, mf.FoodCategory,
AVG(td.FoodQuantity) AS AverageTotalFoodPurchased,
SUM(td.FoodQuantity) AS TotalFoodPurchased
FROM MsStaff ms join TransactionHeader th on ms.StaffID = th.StaffID
join TransactionDetail td on th.TransactionID = td.TransactionID
join MsFood mf on td.FoodID = mf.FoodID
WHERE mf.FoodCategory ='Fried'
GROUP BY ms.StaffName, mf.FoodCategory
HAVING
AVG(td.FoodQuantity) > 2;

--5
SELECT dc.TransactionID, DATEADD(YEAR, 1, dc.TransactionDate) AS [DrinkTransactionForeCast], CONCAT(dc.DrinkQuantity, ' Cup') AS [DrinkQuantity]
FROM 
(SELECT th.TransactionID, th.TransactionDate, td.DrinkQuantity, md.DrinkCategory
FROM TransactionHeader th join TransactionDetail td on th.TransactionID = td.TransactionID 
join MsDrink md on td.DrinkID = md.DrinkID
WHERE md.DrinkCategory IN ('Soft Drink', 'Herbal') AND td.DrinkQuantity > 1
) AS dc

--6
SELECT 
    sub.StaffID, 
    FORMAT(sub.TransactionDate, 'dd MMM yyyy') AS [Transaction Date], 
    CONCAT('Movie ', SUBSTRING(mm.MovieID, 3, LEN(mm.MovieID) - 2)) AS MovieIdentification, 
    CONCAT('Film ', mm.MovieName) AS MovieName, 
    mm.MovieCategory
FROM 
    (
        SELECT 
            th.StaffID, 
            th.TransactionDate, 
            td.MovieID 
        FROM 
            TransactionHeader th 
        JOIN 
            TransactionDetail td ON th.TransactionID = td.TransactionID 
        JOIN 
            MsMovie mm ON td.MovieID = mm.MovieID 
        WHERE 
            td.MovieID = 'MO003'
    ) AS sub
JOIN 
    MsMovie mm ON sub.MovieID = mm.MovieID
WHERE 
    mm.MovieDuration > (SELECT AVG(mm.MovieDuration) FROM MsMovie mm)
ORDER BY 
    sub.TransactionDate;

-- 7

SELECT 
    SUBSTRING(LastName, CHARINDEX(' ', LastName) + 1, LEN(LastName)) AS LastName,
    TotalMovieSold
FROM 
    (
        SELECT 
            SUBSTRING(mc.CustomerName,  CHARINDEX(' ', mc.CustomerName) + 1, LEN(mc.CustomerName)) AS LastName,
            SUM(td.TicketQuantity * mm.MoviePrice) AS TotalMovieSold
        FROM 
            MsCustomer mc
        JOIN 
            TransactionHeader th ON mc.CustomerID = th.CustomerID
        JOIN 
            TransactionDetail td ON th.TransactionID = td.TransactionID
        JOIN 
            MsMovie mm ON td.MovieID = mm.MovieID
        WHERE 
            MONTH(th.TransactionDate) IN (1, 2, 3) 
        GROUP BY 
            SUBSTRING(mc.CustomerName, CHARINDEX(' ', mc.CustomerName) + 1, LEN(mc.CustomerName))
    ) AS FirstQuarterSales
JOIN 
    (
        SELECT 
            AVG(TotalSales) AS AvgTotalSales
        FROM 
            (
                SELECT 
                    SUM(td.TicketQuantity * mm.MoviePrice) AS TotalSales
                FROM 
                    TransactionDetail td
					JOIN TransactionHeader th on td.TransactionID = th.TransactionID
                JOIN 
                    MsMovie mm ON td.MovieID = mm.MovieID
                GROUP BY 
                    YEAR(th.TransactionDate), MONTH(th.TransactionDate)
            ) AS AvgSales
    ) AS AvgMovieSales ON FirstQuarterSales.TotalMovieSold > AvgMovieSales.AvgTotalSales
ORDER BY 
    LastName;

--8
WITH TotalTransactions AS (
    SELECT 
        th.TransactionID, 
        SUM(td.TicketQuantity * mm.MoviePrice + td.FoodQuantity * mf.FoodPrice + td.DrinkQuantity * md.DrinkPrice) AS TotalTransaction
    FROM 
        TransactionHeader th
        JOIN TransactionDetail td ON th.TransactionID = td.TransactionID
        LEFT JOIN MsMovie mm ON td.MovieID = mm.MovieID
        LEFT JOIN MsFood mf ON td.FoodID = mf.FoodID
        LEFT JOIN MsDrink md ON td.DrinkID = md.DrinkID
    GROUP BY th.TransactionID
),
AverageTotalTransaction AS (
    SELECT AVG(TotalTransaction) AS AvgTotalTransaction
    FROM TotalTransactions
)
SELECT 
    'TRANSACTION ' + UPPER(SUBSTRING(th.TransactionID, 3, LEN(th.TransactionID) - 2)) AS [Transaction],
    s.StaffName,
    'Ms/Mrs. ' + c.CustomerName AS CustomerName,
    YEAR(th.TransactionDate) AS TransactionYear,
    tt.TotalTransaction
FROM 
    TransactionHeader th
    JOIN MsStaff s ON th.StaffID = s.StaffID
    JOIN MsCustomer c ON th.CustomerID = c.CustomerID
    JOIN TotalTransactions tt ON th.TransactionID = tt.TransactionID
    CROSS JOIN AverageTotalTransaction att
WHERE 
    c.CustomerGender = 'Female' 
    AND tt.TotalTransaction > att.AvgTotalTransaction;



	--9 
CREATE VIEW TotalPurchase AS
SELECT 
    CONCAT('Staff', SUBSTRING(ms.StaffName, CHARINDEX(' ', ms.StaffName) + 1, LEN(ms.StaffName))) AS Staff,
    mm.MovieName,
    mm.MovieRating,
    AVG(td.TicketQuantity) AS AverageTicketBought,
    SUM(td.TicketQuantity) AS TotalTicketBought
FROM 
    MsStaff ms join TransactionHeader th on ms.StaffID = th.StaffID join TransactionDetail td on th.TransactionID = td.TransactionID join MsMovie mm on td.MovieID = mm.MovieID
WHERE 
    mm.MovieRating = 5
GROUP BY 
    CONCAT('Staff', SUBSTRING(ms.StaffName, CHARINDEX(' ', ms.StaffName) + 1, LEN(ms.StaffName))),
    mm.MovieName,
    mm.MovieRating
HAVING 
    SUM(td.TicketQuantity) > AVG(td.TicketQuantity);


	--10
CREATE VIEW FOODSALES AS
SELECT
mf.FoodName, SUM(td.FoodQuantity) AS [Total Quantity Sold], AVG(mf.FoodPrice) AS [Average Food Price]
FROM MsFood mf join TransactionDetail td on mf.FoodID = td.FoodID join TransactionHeader th on td.TransactionID = th.TransactionID
WHERE
mf.FoodCategory = 'Sandwich' AND YEAR(CONVERT(datetime, th.TransactionDate, 101)) = YEAR(GETDATE())
GROUP BY mf.FoodName