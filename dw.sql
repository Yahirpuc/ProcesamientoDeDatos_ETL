-- Crear la base de datos para el Data Warehouse
CREATE DATABASE IF NOT EXISTS DW_Northwind;

USE DW_Northwind;

-- Tabla para guardar productos y sus categorías
CREATE TABLE Products (
    ProductID INT NOT NULL,
    ProductName VARCHAR(50) NOT NULL,
    Category VARCHAR(50) NOT NULL,
    PRIMARY KEY (ProductID)
);

-- Tabla para guardar los datos básicos de clientes
CREATE TABLE Customers (
    CustomerID VARCHAR(10) NOT NULL,
    CompanyName VARCHAR(100) NOT NULL,
    City VARCHAR(50) NOT NULL,
    Country VARCHAR(50) NOT NULL,
    PRIMARY KEY (CustomerID)
);

-- Tabla para guardar la información de empleados
CREATE TABLE Employees (
    EmployeeID INT NOT NULL,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Reports INT,
    PRIMARY KEY (EmployeeID)
);

-- Tabla para guardar la información de proveedores
CREATE TABLE Suppliers (
    SupplierID INT NOT NULL,
    CompanyName VARCHAR(100) NOT NULL,
    Country VARCHAR(50) NOT NULL,
    PRIMARY KEY (SupplierID)
);

-- Tabla analítica para desglosar fechas de las órdenes
CREATE TABLE Time(
    ID INT NOT NULL AUTO_INCREMENT,
    Date DATE NOT NULL,
    Year INT NOT NULL,
    Month VARCHAR(20) NOT NULL,
    Day INT NOT NULL,
    PRIMARY KEY (ID)
);

-- Tabla central que conecta todas las dimensiones anteriores
CREATE TABLE Orders (
    ProductID INT NOT NULL,
    CustomerID VARCHAR(10) NOT NULL,
    EmployeeID INT NOT NULL,
    SupplierID INT NOT NULL,
    TimeID INT NOT NULL,
    Price DECIMAL(10, 2) NOT NULL,
    Amount INT NOT NULL,
    FOREIGN KEY (ProductID) REFERENCES Products (ProductID),
    FOREIGN KEY (CustomerID) REFERENCES Customers (CustomerID),
    FOREIGN KEY (EmployeeID) REFERENCES Employees (EmployeeID),
    FOREIGN KEY (SupplierID) REFERENCES Suppliers (SupplierID),
    FOREIGN KEY (TimeID) REFERENCES Time(ID)
);