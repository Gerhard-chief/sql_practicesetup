-- ============================================================
-- 01_schema.sql
-- Practice DB for SQL Roadmap (T-SQL / SQL Server / SQLEXPRESS)
-- Run this first. Safe to re-run (drops and recreates).
-- ============================================================

USE master;
GO

IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'sql_practice')
    CREATE DATABASE sql_practice;
GO

USE sql_practice;
GO

-- Drop tables in FK-safe order
IF OBJECT_ID('sales.order_items',  'U') IS NOT NULL DROP TABLE sales.order_items;
IF OBJECT_ID('sales.orders',       'U') IS NOT NULL DROP TABLE sales.orders;
IF OBJECT_ID('hr.employees',       'U') IS NOT NULL DROP TABLE hr.employees;
IF OBJECT_ID('hr.departments',     'U') IS NOT NULL DROP TABLE hr.departments;
IF OBJECT_ID('catalog.products',   'U') IS NOT NULL DROP TABLE catalog.products;
IF OBJECT_ID('catalog.categories', 'U') IS NOT NULL DROP TABLE catalog.categories;
IF OBJECT_ID('crm.customers',      'U') IS NOT NULL DROP TABLE crm.customers;
IF OBJECT_ID('crm.regions',        'U') IS NOT NULL DROP TABLE crm.regions;
GO

-- Drop schemas
IF EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'sales')   DROP SCHEMA sales;
GO
IF EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'hr')      DROP SCHEMA hr;
GO
IF EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'catalog') DROP SCHEMA catalog;
GO
IF EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'crm')     DROP SCHEMA crm;
GO

-- CREATE SCHEMA must be alone in its batch (T-SQL requirement)
CREATE SCHEMA crm;
GO
CREATE SCHEMA hr;
GO
CREATE SCHEMA catalog;
GO
CREATE SCHEMA sales;
GO

CREATE TABLE crm.regions (
    region_id   INT           PRIMARY KEY,
    region_name NVARCHAR(50)  NOT NULL
);
GO

CREATE TABLE crm.customers (
    customer_id INT           PRIMARY KEY,
    full_name   NVARCHAR(100) NOT NULL,
    email       NVARCHAR(100) NULL,
    region_id   INT           NULL REFERENCES crm.regions(region_id),
    signup_date DATE          NOT NULL,
    is_active   BIT           NOT NULL DEFAULT 1
);
GO

CREATE TABLE catalog.categories (
    category_id   INT          PRIMARY KEY,
    category_name NVARCHAR(50) NOT NULL
);
GO

CREATE TABLE catalog.products (
    product_id   INT            PRIMARY KEY,
    product_name NVARCHAR(100)  NOT NULL,
    category_id  INT            NOT NULL REFERENCES catalog.categories(category_id),
    unit_price   DECIMAL(10,2)  NOT NULL,
    is_active    BIT            NOT NULL DEFAULT 1
);
GO

CREATE TABLE hr.departments (
    department_id   INT          PRIMARY KEY,
    department_name NVARCHAR(50) NOT NULL
);
GO

CREATE TABLE hr.employees (
    employee_id   INT            PRIMARY KEY,
    full_name     NVARCHAR(100)  NOT NULL,
    department_id INT            NOT NULL REFERENCES hr.departments(department_id),
    manager_id    INT            NULL     REFERENCES hr.employees(employee_id),
    hire_date     DATE           NOT NULL,
    salary        DECIMAL(10,2)  NOT NULL,
    is_active     BIT            NOT NULL DEFAULT 1
);
GO

CREATE TABLE sales.orders (
    order_id    INT          PRIMARY KEY,
    customer_id INT          NOT NULL REFERENCES crm.customers(customer_id),
    employee_id INT          NOT NULL REFERENCES hr.employees(employee_id),
    order_date  DATE         NOT NULL,
    status      NVARCHAR(20) NOT NULL
        CHECK (status IN ('completed','cancelled','pending'))
);
GO

CREATE TABLE sales.order_items (
    item_id    INT           PRIMARY KEY,
    order_id   INT           NOT NULL REFERENCES sales.orders(order_id),
    product_id INT           NOT NULL REFERENCES catalog.products(product_id),
    quantity   INT           NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL
);
GO

PRINT '✅ Schema created. Run 02_seed_data.sql next.';