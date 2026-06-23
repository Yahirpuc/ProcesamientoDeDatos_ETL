USE DW_Northwind;

-- Limpiar datos previos del almacén por seguridad
SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE Orders;

TRUNCATE TABLE Products;

TRUNCATE TABLE Customers;

TRUNCATE TABLE Employees;

TRUNCATE TABLE Suppliers;

TRUNCATE TABLE Time;

SET FOREIGN_KEY_CHECKS = 1;

-- Extraer productos uniendo su categoría con INNER JOIN
INSERT INTO
    DW_Northwind.Products (
        ProductID,
        ProductName,
        Category
    )
SELECT id, product_name, category
FROM northwind.products;

-- Extraer y cargar clientes directos
INSERT INTO
    DW_Northwind.Customers (
        CustomerID,
        CompanyName,
        City,
        Country
    )
SELECT id, company, city, country_region
FROM northwind.customers;

-- Extraer y cargar empleados directos
INSERT INTO
    DW_Northwind.Employees (
        EmployeeID,
        FirstName,
        LastName,
        Reports
    )
SELECT id, first_name, last_name, NULL
FROM northwind.employees;

-- Extraer y cargar proveedores directos

-- Extraer y cargar proveedores directos manejando nulos
INSERT INTO
    DW_Northwind.Suppliers (
        SupplierID,
        CompanyName,
        Country
    )
SELECT id, company, IFNULL(country_region, 'Desconocido')
FROM northwind.suppliers;

-- Extraer fechas únicas de las órdenes y desglosarlas
INSERT INTO
    DW_Northwind.Time (Date, Year, Month, Day)
SELECT DISTINCT
    DATE(order_date),
    YEAR(order_date),
    MONTHNAME(order_date),
    DAY(order_date)
FROM northwind.orders
WHERE
    order_date IS NOT NULL;

-- Carga final cruzando las transacciones originales con las dimensiones
INSERT INTO
    DW_Northwind.Orders (
        ProductID,
        CustomerID,
        EmployeeID,
        SupplierID,
        TimeID,
        Price,
        Amount
    )
SELECT od.product_id, o.customer_id, o.employee_id, 1, t.ID, od.unit_price, od.quantity
FROM northwind.orders o
    INNER JOIN northwind.order_details od ON o.id = od.order_id
    INNER JOIN DW_Northwind.Time t ON DATE(o.order_date) = t.Date;