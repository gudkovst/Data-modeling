-- Учебная база данных к лабораторной работе «Язык SQL»
-- Создание и заполнение таблиц SAL, CUST, ORD (PostgreSQL)
-- Запуск:  psql -U postgres -d lab -f create_lab_tables.sql

BEGIN;

-- пересоздаём таблицы (сначала зависимые)
DROP TABLE IF EXISTS ord;
DROP TABLE IF EXISTS cust;
DROP TABLE IF EXISTS sal;

-- продавцы
CREATE TABLE sal (
    snum integer      PRIMARY KEY,
    sname varchar(20) NOT NULL,
    city  varchar(20),
    comm  numeric(4,2)
);

-- покупатели
CREATE TABLE cust (
    cnum   integer      PRIMARY KEY,
    cname  varchar(20)  NOT NULL,
    city   varchar(20),
    rating integer,
    snum   integer      REFERENCES sal (snum)
);

-- заказы
CREATE TABLE ord (
    onum  integer       PRIMARY KEY,
    amt   numeric(10,2),
    odate date,
    cnum  integer       REFERENCES cust (cnum),
    snum  integer       REFERENCES sal (snum)
);

-- продавцы
INSERT INTO sal (snum, sname, city, comm) VALUES
    (1001, 'Peel',     'London',   0.12),
    (1002, 'Serres',   'San Jose', 0.13),
    (1004, 'Motica',   'London',   0.11),
    (1007, 'Rifkin',   'Barcelona', 0.15),
    (1003, 'Axelrod',  'New York', 0.10);

-- покупатели
INSERT INTO cust (cnum, cname, city, rating, snum) VALUES
    (2001, 'Hoffman',  'London',   100, 1001),
    (2002, 'Giovanni', 'Rome',     200, 1003),
    (2003, 'Liu',      'San Jose', 200, 1002),
    (2004, 'Grass',    'Berlin',   300, 1002),
    (2006, 'Clemens',  'London',   100, 1001),
    (2008, 'Cisneros', 'San Jose', 300, 1007),
    (2007, 'Pereira',  'Rome',     100, 1004);

-- заказы
INSERT INTO ord (onum, amt, odate, cnum, snum) VALUES
    (3001,   18.69, DATE '1990-10-03', 2008, 1007),
    (3003,  767.19, DATE '1990-10-03', 2001, 1001),
    (3002, 1900.10, DATE '1990-10-03', 2007, 1004),
    (3005, 5160.45, DATE '1990-10-03', 2003, 1002),
    (3006, 1098.16, DATE '1990-10-03', 2008, 1007),
    (3009, 1713.23, DATE '1990-10-04', 2002, 1003),
    (3007,   75.75, DATE '1990-10-04', 2004, 1002),
    (3008, 4723.00, DATE '1990-10-05', 2006, 1001),
    (3010, 1309.95, DATE '1990-10-06', 2004, 1002),
    (3011, 9891.88, DATE '1990-10-06', 2006, 1001);

COMMIT;

-- проверка
SELECT count(*) AS sal  FROM sal;
SELECT count(*) AS cust FROM cust;
SELECT count(*) AS ord  FROM ord;
