USE carDealerrship;

SELECT * FROM customerData;

SELECT * FROM dealershipdata;
SELECT DealershipName, SUM(OrderID) AS Total_Orders FROM dealershipdata
WHERE DealershipName = 'Luxury Wheels';

SELECT DealershipName, DaysToDeliver,Product  FROM dealershipdata
WHERE DealershipName = 'Luxury Wheels' 
AND DaysToDeliver>3;

SELECT Product,DealershipName, Category   FROM dealershipdata
WHERE DealershipName = 'Asian Dealership' AND Category = 'Sedan';

SELECT Category, SUM(OrderID) AS Total_Orders FROM dealershipdata
GROUP BY Category
ORDER BY SUM(OrderID) DESC;

SELECT Category, Product, SUM(OrderID) AS Total_Orders FROM dealershipdata
WHERE Category = 'Sedan'
GROUP BY Product,Category
ORDER BY SUM(OrderID) DESC;

SELECT Category, DealershipName,Product, SUM(OrderID) AS Total_Orders FROM dealershipdata
WHERE Category = 'Sedan' AND DealershipName='Asian Dealership'
GROUP BY Product,Category,DealershipName
ORDER BY SUM(OrderID) ASC;

SELECT DealershipName , SUM(Quantity) AS Total_Profits ,
CASE 
WHEN SUM(Quantity)>2 THEN 'High Profit'
WHEN SUM(Quantity) BETWEEN 1 AND 3 THEN 'Moderate Profit'
ELSE 'Low Profit'
END AS Profit_category
FROM dealershipdata
GROUP BY DealershipName;

SELECT DealershipName, Product FROM dealershipdata
WHERE Product LIKE "%X5%";

SELECT DISTINCT(DealershipName), Product FROM dealershipdata
WHERE Product LIKE "%X5%";

SELECT DealershipName, Product, COUNT(Product)  AS Total_Counts FROM dealershipdata
WHERE Product  LIKE "%X5%"
GROUP BY DealershipName, Product
ORDER BY COUNT(Product) DESC;

SELECT DealershipName, Product, COUNT(Product)  AS Total_Counts FROM dealershipdata
WHERE Product NOT LIKE "%X5%"
GROUP BY DealershipName, Product
ORDER BY COUNT(Product) DESC;

SELECT customerData.CustomerName, dealershipdata.Product, dealershipdata.OrderID FROM dealershipdata
JOIN customerData ON customerData.OrderID = dealershipdata.OrderID
WHERE Product LIKE "%X5%";


