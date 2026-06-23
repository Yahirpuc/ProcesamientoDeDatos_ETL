USE DW_Northwind;

-- Ver cuántos registros se cargaron en cada tabla
SELECT 'Products' AS Tabla, COUNT(*) AS Total_Registros
FROM Products
UNION ALL
SELECT 'Customers', COUNT(*)
FROM Customers
UNION ALL
SELECT 'Employees', COUNT(*)
FROM Employees
UNION ALL
SELECT 'Suppliers', COUNT(*)
FROM Suppliers
UNION ALL
SELECT 'Time', COUNT(*)
FROM Time
UNION ALL
SELECT 'Orders (Hechos)', COUNT(*)
FROM Orders;