
-- #1) Display all customers
SELECT *
FROM CUSTOMER;


-- #2. Display product name and category for products
--    with a price between 5000 and 10000
SELECT Product_Name, Category
FROM PRODUCT
WHERE Price BETWEEN 5000 AND 10000;


-- #3. Display all products sorted by descending price
SELECT *
FROM PRODUCT
ORDER BY Price DESC;


-- #4.a Display total orders, average, highest and lowest amount
SELECT COUNT(*) AS Total_Orders,
       AVG(Total_amount) AS Average_Amount,
       MAX(Total_amount) AS Highest_Amount,
       MIN(Total_amount) AS Lowest_Amount
FROM ORDERS;

-- #4.b Display the number of orders for each product
SELECT Product_id, COUNT(*) AS Number_Of_Orders
FROM ORDERS
GROUP BY Product_id;


-- #5) Display customers who have more than 2 orders
SELECT Customer_id, COUNT(*) AS Number_Of_Orders
FROM ORDERS
GROUP BY Customer_id
HAVING COUNT(*) > 2;


-- #6. Display the number of orders for each month of 2020
SELECT TO_CHAR(OrderDate, 'FMMonth') AS Month,
       COUNT(*) AS Number_Of_Orders
FROM ORDERS
WHERE OrderDate >= DATE '2020-01-01'
  AND OrderDate < DATE '2021-01-01'
GROUP BY TO_CHAR(OrderDate, 'FMMonth')
ORDER BY MIN(OrderDate);


-- #7. Display product name, customer name and order date
SELECT P.Product_Name,
       C.Customer_Name,
       O.OrderDate
FROM ORDERS O
JOIN PRODUCT P ON O.Product_id = P.Product_id
JOIN CUSTOMER C ON O.Customer_id = C.Customer_id;


-- #8. Display orders made within the last 3 months
SELECT *
FROM ORDERS
WHERE OrderDate >= ADD_MONTHS(SYSDATE, -3);


-- #9. Display customers who have never ordered a product
SELECT C.Customer_id
FROM CUSTOMER C
WHERE NOT EXISTS (
    SELECT 1
    FROM ORDERS O
    WHERE O.Customer_id = C.Customer_id
);

