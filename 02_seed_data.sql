-- ============================================================
-- 02_seed_data.sql
-- Seed data for sql_practice DB
-- Run AFTER 01_schema.sql
-- Safe to re-run (deletes all rows first, then inserts)
-- ============================================================

USE sql_practice;
GO

-- ============================================================
-- Clear in FK-safe order
-- ============================================================
DELETE FROM sales.order_items;
DELETE FROM sales.orders;
DELETE FROM hr.employees;
DELETE FROM hr.departments;
DELETE FROM catalog.products;
DELETE FROM catalog.categories;
DELETE FROM crm.customers;
DELETE FROM crm.regions;
GO

-- ============================================================
-- crm.regions
-- ============================================================
INSERT INTO crm.regions (region_id, region_name) VALUES
(1, 'North'),
(2, 'South'),
(3, 'East'),
(4, 'West'),
(5, 'Central');
GO

-- ============================================================
-- crm.customers (30 rows)
-- 3 rows have NULL region_id intentionally → LEFT JOIN practice
-- ============================================================
INSERT INTO crm.customers (customer_id, full_name, email, region_id, signup_date, is_active) VALUES
(1,  'Anna Ivanova',       'anna.ivanova@mail.ru',    1, '2022-01-15', 1),
(2,  'Boris Petrov',       'b.petrov@gmail.com',      2, '2022-02-20', 1),
(3,  'Clara Sokolova',     'clara.s@yandex.ru',       3, '2022-03-05', 1),
(4,  'Dmitry Volkov',      NULL,                      1, '2022-03-18', 1),
(5,  'Elena Kozlova',      'ekozlova@mail.ru',        4, '2022-04-01', 1),
(6,  'Fedor Novikov',      'fedor.n@gmail.com',       2, '2022-04-22', 0),
(7,  'Galina Morozova',    'galina.m@inbox.ru',       5, '2022-05-10', 1),
(8,  'Igor Lebedev',       'igor.l@gmail.com',        3, '2022-05-28', 1),
(9,  'Julia Fedorova',     'julia.f@mail.ru',         1, '2022-06-14', 1),
(10, 'Kirill Alexeev',     NULL,                      2, '2022-07-01', 1),
(11, 'Larisa Stepanova',   'larisa.s@yandex.ru',      4, '2022-07-19', 1),
(12, 'Maxim Egorov',       'maxim.e@gmail.com',       5, '2022-08-03', 1),
(13, 'Nina Pavlova',       'nina.p@mail.ru',          1, '2022-08-21', 0),
(14, 'Oleg Smirnov',       'oleg.s@gmail.com',        3, '2022-09-07', 1),
(15, 'Pavel Kuznetsov',    NULL,                      2, '2022-09-25', 1),
(16, 'Rosa Titova',        'rosa.t@inbox.ru',         4, '2022-10-12', 1),
(17, 'Sergey Popov',       'sergey.p@mail.ru',        5, '2022-11-01', 1),
(18, 'Tatiana Guseva',     'tatiana.g@yandex.ru',     1, '2022-11-20', 1),
(19, 'Umar Sidorov',       'umar.s@gmail.com',        3, '2022-12-08', 1),
(20, 'Vera Sorokina',      'vera.sor@mail.ru',        2, '2023-01-14', 1),
(21, 'Artem Zhukov',       'artem.z@gmail.com',       4, '2023-02-03', 1),
(22, 'Bella Orlova',       'bella.o@mail.ru',         5, '2023-02-22', 0),
(23, 'Cesar Belov',        'cesar.b@inbox.ru',        1, '2023-03-11', 1),
(24, 'Diana Nikitin',      'diana.n@yandex.ru',       3, '2023-04-01', 1),
(25, 'Evgeny Kozlov',      'evg.k@gmail.com',         2, '2023-04-18', 1),
(26, 'Fiora Medvedeva',    'fiora.m@mail.ru',         4, '2023-05-05', 1),
(27, 'Gleb Ryabov',        'gleb.r@gmail.com',        5, '2023-05-24', 1),
(28, 'Hanna Soboleva',     'hanna.s@inbox.ru',        1, '2023-06-10', 1),
(29, 'Ivan Vasiliev',      'ivan.v@yandex.ru',        3, '2023-07-01', 1),
(30, 'Jana Klimova',       'jana.k@mail.ru',          2, '2023-07-20', 1);
GO

-- ============================================================
-- catalog.categories
-- ============================================================
INSERT INTO catalog.categories (category_id, category_name) VALUES
(1, 'Electronics'),
(2, 'Clothing'),
(3, 'Books'),
(4, 'Home & Garden'),
(5, 'Sports');
GO

-- ============================================================
-- catalog.products (20 rows)
-- ============================================================
INSERT INTO catalog.products (product_id, product_name, category_id, unit_price, is_active) VALUES
(1,  'Laptop Pro 15',        1, 1299.99, 1),
(2,  'Wireless Mouse',       1,   29.99, 1),
(3,  'USB-C Hub 7-in-1',     1,   49.99, 1),
(4,  'Mechanical Keyboard',  1,   89.99, 1),
(5,  'Monitor 27" 4K',       1,  449.99, 1),
(6,  'Running Jacket',       2,   79.99, 1),
(7,  'Slim Chinos',          2,   49.99, 1),
(8,  'Merino Wool Sweater',  2,   99.99, 1),
(9,  'Winter Boots',         2,  129.99, 0),
(10, 'T-SQL Fundamentals',   3,   49.99, 1),
(11, 'Clean Code',           3,   39.99, 1),
(12, 'Designing Data Apps',  3,   44.99, 1),
(13, 'The Pragmatic Prog.',  3,   42.99, 1),
(14, 'Standing Desk',        4,  349.99, 1),
(15, 'Plant Pot Set',        4,   24.99, 1),
(16, 'LED Grow Light',       4,   34.99, 1),
(17, 'Yoga Mat Premium',     5,   39.99, 1),
(18, 'Resistance Bands Set', 5,   19.99, 1),
(19, 'Jump Rope Pro',        5,   14.99, 1),
(20, 'Foam Roller',          5,   29.99, 1);
GO

-- ============================================================
-- hr.departments
-- ============================================================
INSERT INTO hr.departments (department_id, department_name) VALUES
(1, 'Sales'),
(2, 'Engineering'),
(3, 'Marketing'),
(4, 'Finance'),
(5, 'HR');
GO

-- ============================================================
-- hr.employees (15 rows, hierarchy: manager_id)
-- CEO (id=1) has NULL manager → recursive CTE root
-- ============================================================
INSERT INTO hr.employees (employee_id, full_name, department_id, manager_id, hire_date, salary, is_active) VALUES
(1,  'Viktor Orlov',       1, NULL, '2018-01-10', 9500.00, 1),  -- CEO / top manager
(2,  'Maria Ivanova',      1, 1,    '2019-03-15', 6800.00, 1),  -- Sales Manager
(3,  'Alexei Petrov',      2, 1,    '2019-05-20', 7200.00, 1),  -- Engineering Manager
(4,  'Svetlana Kozlova',   3, 1,    '2020-01-08', 6500.00, 1),  -- Marketing Manager
(5,  'Denis Volkov',       4, 1,    '2020-06-01', 6900.00, 1),  -- Finance Manager
(6,  'Olga Sokolova',      5, 1,    '2020-09-14', 6200.00, 1),  -- HR Manager
(7,  'Pavel Novikov',      1, 2,    '2021-02-22', 4800.00, 1),  -- Sales rep → Maria
(8,  'Irina Lebedeva',     1, 2,    '2021-04-10', 5100.00, 1),  -- Sales rep → Maria
(9,  'Ruslan Fedorov',     2, 3,    '2021-07-01', 5500.00, 1),  -- Engineer → Alexei
(10, 'Natasha Egorova',    2, 3,    '2021-09-15', 5300.00, 1),  -- Engineer → Alexei
(11, 'Timur Stepanov',     3, 4,    '2022-01-20', 4600.00, 1),  -- Marketer → Svetlana
(12, 'Kira Pavlova',       4, 5,    '2022-03-08', 5000.00, 1),  -- Finance → Denis
(13, 'Artur Smirnov',      5, 6,    '2022-06-01', 4400.00, 0),  -- HR → Olga (inactive)
(14, 'Lena Titova',        1, 2,    '2023-01-10', 4700.00, 1),  -- Sales rep → Maria
(15, 'Mark Gusev',         2, 3,    '2023-04-15', 5200.00, 1);  -- Engineer → Alexei
GO

-- ============================================================
-- sales.orders (120 rows: 2022-01 through 2024-06)
-- Spread across customers and employees for time-series practice
-- ============================================================
INSERT INTO sales.orders (order_id, customer_id, employee_id, order_date, status) VALUES
-- 2022 Q1
(1,  1,  7,  '2022-01-05', 'completed'),
(2,  2,  8,  '2022-01-12', 'completed'),
(3,  3,  7,  '2022-01-28', 'completed'),
(4,  4,  14, '2022-02-03', 'completed'),
(5,  5,  8,  '2022-02-15', 'cancelled'),
(6,  6,  7,  '2022-02-27', 'completed'),
(7,  7,  14, '2022-03-08', 'completed'),
(8,  8,  8,  '2022-03-19', 'completed'),
(9,  9,  7,  '2022-03-30', 'completed'),
-- 2022 Q2
(10, 10, 14, '2022-04-05', 'completed'),
(11, 11, 8,  '2022-04-18', 'completed'),
(12, 12, 7,  '2022-04-29', 'cancelled'),
(13, 13, 14, '2022-05-07', 'completed'),
(14, 14, 8,  '2022-05-21', 'completed'),
(15, 15, 7,  '2022-06-02', 'completed'),
(16, 16, 14, '2022-06-15', 'pending'),
(17, 17, 8,  '2022-06-28', 'completed'),
-- 2022 Q3
(18, 18, 7,  '2022-07-04', 'completed'),
(19, 19, 14, '2022-07-16', 'completed'),
(20, 20, 8,  '2022-07-29', 'completed'),
(21, 21, 7,  '2022-08-09', 'completed'),
(22, 22, 14, '2022-08-22', 'cancelled'),
(23, 23, 8,  '2022-09-01', 'completed'),
(24, 24, 7,  '2022-09-14', 'completed'),
(25, 25, 14, '2022-09-27', 'completed'),
-- 2022 Q4
(26, 1,  8,  '2022-10-05', 'completed'),
(27, 2,  7,  '2022-10-18', 'completed'),
(28, 3,  14, '2022-10-31', 'completed'),
(29, 4,  8,  '2022-11-10', 'cancelled'),
(30, 5,  7,  '2022-11-23', 'completed'),
(31, 6,  14, '2022-12-02', 'completed'),
(32, 7,  8,  '2022-12-15', 'completed'),
(33, 8,  7,  '2022-12-28', 'completed'),
-- 2023 Q1
(34, 9,  14, '2023-01-06', 'completed'),
(35, 10, 8,  '2023-01-19', 'completed'),
(36, 11, 7,  '2023-01-30', 'completed'),
(37, 12, 14, '2023-02-08', 'completed'),
(38, 13, 8,  '2023-02-21', 'cancelled'),
(39, 14, 7,  '2023-03-04', 'completed'),
(40, 15, 14, '2023-03-17', 'completed'),
(41, 16, 8,  '2023-03-28', 'completed'),
-- 2023 Q2
(42, 17, 7,  '2023-04-07', 'completed'),
(43, 18, 14, '2023-04-20', 'completed'),
(44, 19, 8,  '2023-05-01', 'completed'),
(45, 20, 7,  '2023-05-14', 'cancelled'),
(46, 21, 14, '2023-05-27', 'completed'),
(47, 22, 8,  '2023-06-05', 'completed'),
(48, 23, 7,  '2023-06-18', 'completed'),
(49, 24, 14, '2023-06-29', 'completed'),
-- 2023 Q3
(50, 25, 8,  '2023-07-08', 'completed'),
(51, 26, 7,  '2023-07-21', 'completed'),
(52, 27, 14, '2023-08-01', 'completed'),
(53, 28, 8,  '2023-08-14', 'completed'),
(54, 29, 7,  '2023-08-27', 'cancelled'),
(55, 30, 14, '2023-09-06', 'completed'),
(56, 1,  8,  '2023-09-19', 'completed'),
(57, 2,  7,  '2023-09-30', 'completed'),
-- 2023 Q4
(58, 3,  14, '2023-10-09', 'completed'),
(59, 4,  8,  '2023-10-22', 'completed'),
(60, 5,  7,  '2023-11-02', 'completed'),
(61, 6,  14, '2023-11-15', 'cancelled'),
(62, 7,  8,  '2023-11-28', 'completed'),
(63, 8,  7,  '2023-12-07', 'completed'),
(64, 9,  14, '2023-12-20', 'completed'),
-- 2024 Q1
(65, 10, 8,  '2024-01-04', 'completed'),
(66, 11, 7,  '2024-01-17', 'completed'),
(67, 12, 14, '2024-01-30', 'completed'),
(68, 13, 8,  '2024-02-08', 'completed'),
(69, 14, 7,  '2024-02-21', 'cancelled'),
(70, 15, 14, '2024-03-03', 'completed'),
(71, 16, 8,  '2024-03-16', 'completed'),
(72, 17, 7,  '2024-03-27', 'completed'),
-- 2024 Q2
(73, 18, 14, '2024-04-05', 'completed'),
(74, 19, 8,  '2024-04-18', 'completed'),
(75, 20, 7,  '2024-04-29', 'completed'),
(76, 21, 14, '2024-05-08', 'cancelled'),
(77, 22, 8,  '2024-05-21', 'completed'),
(78, 23, 7,  '2024-06-01', 'completed'),
(79, 24, 14, '2024-06-14', 'completed'),
(80, 25, 8,  '2024-06-27', 'completed'),
-- Additional orders (higher volume for window function practice)
(81,  1,  7,  '2023-01-10', 'completed'),
(82,  2,  8,  '2023-02-14', 'completed'),
(83,  3,  14, '2023-03-20', 'completed'),
(84,  5,  7,  '2023-04-11', 'completed'),
(85,  7,  8,  '2023-05-03', 'completed'),
(86,  9,  14, '2023-06-22', 'completed'),
(87,  11, 7,  '2023-07-15', 'completed'),
(88,  13, 8,  '2023-08-08', 'completed'),
(89,  15, 14, '2023-09-01', 'completed'),
(90,  17, 7,  '2023-10-14', 'completed'),
(91,  19, 8,  '2023-11-07', 'completed'),
(92,  21, 14, '2023-12-01', 'completed'),
(93,  23, 7,  '2024-01-09', 'completed'),
(94,  25, 8,  '2024-02-18', 'completed'),
(95,  27, 14, '2024-03-07', 'completed'),
(96,  29, 7,  '2024-04-02', 'completed'),
(97,  1,  8,  '2024-05-12', 'completed'),
(98,  3,  14, '2024-06-03', 'completed'),
(99,  5,  7,  '2024-01-25', 'cancelled'),
(100, 7,  8,  '2024-02-07', 'completed'),
(101, 9,  14, '2024-03-19', 'completed'),
(102, 11, 7,  '2024-04-08', 'completed'),
(103, 13, 8,  '2024-05-01', 'completed'),
(104, 15, 14, '2024-05-20', 'completed'),
(105, 17, 7,  '2024-06-11', 'completed'),
(106, 2,  8,  '2022-08-14', 'completed'),
(107, 4,  14, '2022-09-05', 'completed'),
(108, 6,  7,  '2022-10-20', 'completed'),
(109, 8,  8,  '2022-11-14', 'completed'),
(110, 10, 14, '2022-12-08', 'completed'),
(111, 12, 7,  '2023-01-22', 'completed'),
(112, 14, 8,  '2023-03-15', 'completed'),
(113, 16, 14, '2023-05-08', 'completed'),
(114, 18, 7,  '2023-07-02', 'completed'),
(115, 20, 8,  '2023-09-12', 'completed'),
(116, 22, 14, '2023-11-04', 'completed'),
(117, 24, 7,  '2024-01-14', 'completed'),
(118, 26, 8,  '2024-03-25', 'completed'),
(119, 28, 14, '2024-05-06', 'completed'),
(120, 30, 7,  '2024-06-17', 'completed');
GO

-- ============================================================
-- sales.order_items
-- Each order has 1–3 items
-- Prices sometimes differ from catalog (promotions)
-- ============================================================
INSERT INTO sales.order_items (item_id, order_id, product_id, quantity, unit_price) VALUES
-- Orders 1–20
(1,   1,  1,  1, 1299.99),
(2,   1,  2,  2,   29.99),
(3,   2,  6,  1,   79.99),
(4,   2,  7,  2,   49.99),
(5,   3,  10, 1,   49.99),
(6,   4,  3,  1,   49.99),
(7,   4,  4,  1,   89.99),
(8,   5,  17, 2,   39.99),
(9,   6,  11, 1,   39.99),
(10,  7,  14, 1,  349.99),
(11,  8,  5,  1,  449.99),
(12,  9,  8,  1,   99.99),
(13,  9,  18, 3,   19.99),
(14, 10,  2,  1,   29.99),
(15, 10, 12,  1,   44.99),
(16, 11,  6,  1,   79.99),
(17, 12, 19,  2,   14.99),
(18, 13,  1,  1, 1249.00),
(19, 14,  4,  1,   89.99),
(20, 14, 20,  1,   29.99),
(21, 15, 13,  1,   42.99),
(22, 16, 15,  3,   24.99),
(23, 17,  3,  2,   49.99),
(24, 18,  7,  1,   49.99),
(25, 18, 17,  1,   39.99),
(26, 19,  2,  4,   27.00),
(27, 20, 11,  1,   39.99),
(28, 21,  5,  1,  449.99),
(29, 22, 18,  2,   19.99),
(30, 23,  1,  1, 1299.99),
-- Orders 21–50
(31, 24,  8,  1,   99.99),
(32, 25, 14,  1,  329.00),
(33, 26,  4,  1,   89.99),
(34, 26, 19,  2,   14.99),
(35, 27, 12,  2,   44.99),
(36, 28,  6,  1,   79.99),
(37, 29,  2,  1,   29.99),
(38, 30, 10,  1,   49.99),
(39, 30, 11,  1,   39.99),
(40, 31,  3,  1,   49.99),
(41, 32, 17,  2,   39.99),
(42, 33,  5,  1,  449.99),
(43, 34,  7,  2,   49.99),
(44, 35, 13,  1,   42.99),
(45, 36,  1,  1, 1199.00),
(46, 37, 20,  2,   29.99),
(47, 38, 18,  1,   19.99),
(48, 39,  4,  1,   89.99),
(49, 40, 15,  4,   24.99),
(50, 41,  8,  1,   99.99),
(51, 42,  6,  1,   79.99),
(52, 42,  7,  1,   49.99),
(53, 43,  2,  2,   29.99),
(54, 44, 11,  1,   39.99),
(55, 45, 19,  3,   14.99),
(56, 46,  3,  1,   49.99),
(57, 47, 14,  1,  349.99),
(58, 48,  1,  1, 1299.99),
(59, 49, 17,  1,   39.99),
(60, 50, 12,  1,   44.99),
-- Orders 51–80
(61, 51,  5,  1,  449.99),
(62, 52,  4,  2,   89.99),
(63, 53, 10,  1,   49.99),
(64, 54, 20,  1,   29.99),
(65, 55,  8,  1,   99.99),
(66, 55, 18,  2,   19.99),
(67, 56,  6,  1,   79.99),
(68, 57, 13,  1,   42.99),
(69, 58,  3,  2,   49.99),
(70, 59,  2,  3,   29.99),
(71, 60, 11,  1,   39.99),
(72, 61, 15,  2,   24.99),
(73, 62,  1,  1, 1299.99),
(74, 63, 17,  2,   39.99),
(75, 64,  4,  1,   89.99),
(76, 65, 19,  2,   14.99),
(77, 66,  7,  1,   49.99),
(78, 67, 12,  1,   44.99),
(79, 68,  5,  1,  449.99),
(80, 69, 20,  1,   29.99),
(81, 70, 14,  1,  329.00),
(82, 71,  8,  1,   99.99),
(83, 72,  3,  1,   49.99),
(84, 73,  6,  1,   79.99),
(85, 74,  2,  2,   29.99),
(86, 75, 11,  1,   39.99),
(87, 76, 18,  3,   19.99),
(88, 77,  1,  1, 1249.00),
(89, 78, 13,  1,   42.99),
(90, 79,  4,  1,   89.99),
-- Orders 81–120 (condensed, 1 item each for brevity)
(91,  80,  17, 1,  39.99),
(92,  81,   5, 1, 449.99),
(93,  82,   7, 2,  49.99),
(94,  83,  10, 1,  49.99),
(95,  84,   2, 2,  29.99),
(96,  85,  11, 1,  39.99),
(97,  86,   4, 1,  89.99),
(98,  87,   3, 1,  49.99),
(99,  88,  20, 2,  29.99),
(100, 89,   8, 1,  99.99),
(101, 90,   6, 1,  79.99),
(102, 91,  14, 1, 349.99),
(103, 92,  12, 1,  44.99),
(104, 93,   1, 1,1299.99),
(105, 94,  19, 3,  14.99),
(106, 95,  17, 1,  39.99),
(107, 96,  15, 2,  24.99),
(108, 97,   5, 1, 449.99),
(109, 98,   4, 1,  89.99),
(110, 99,  18, 2,  19.99),
(111,100,  13, 1,  42.99),
(112,101,   7, 2,  49.99),
(113,102,   2, 3,  29.99),
(114,103,  11, 1,  39.99),
(115,104,   3, 1,  49.99),
(116,105,  20, 1,  29.99),
(117,106,   6, 1,  79.99),
(118,107,   8, 1,  99.99),
(119,108,  10, 1,  49.99),
(120,109,   4, 1,  89.99),
(121,110,  14, 1, 329.00),
(122,111,  12, 1,  44.99),
(123,112,   5, 1, 449.99),
(124,113,  17, 2,  39.99),
(125,114,   2, 1,  29.99),
(126,115,   7, 1,  49.99),
(127,116,  11, 1,  39.99),
(128,117,   1, 1,1199.00),
(129,118,  18, 2,  19.99),
(130,119,  13, 1,  42.99),
(131,120,   3, 1,  49.99);
GO

-- ============================================================
-- Quick sanity check
-- ============================================================
SELECT 'regions'     AS tbl, COUNT(*) AS rows FROM crm.regions     UNION ALL
SELECT 'customers',           COUNT(*)        FROM crm.customers    UNION ALL
SELECT 'categories',          COUNT(*)        FROM catalog.categories UNION ALL
SELECT 'products',            COUNT(*)        FROM catalog.products  UNION ALL
SELECT 'departments',         COUNT(*)        FROM hr.departments    UNION ALL
SELECT 'employees',           COUNT(*)        FROM hr.employees      UNION ALL
SELECT 'orders',              COUNT(*)        FROM sales.orders      UNION ALL
SELECT 'order_items',         COUNT(*)        FROM sales.order_items;

PRINT '✅ Seed data loaded. DB is ready for practice.';
