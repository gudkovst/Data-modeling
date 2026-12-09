CREATE TABLE regions (
    region_id   int PRIMARY KEY,
    region_name varchar(25)
);

CREATE TABLE countries (
    country_id  char(2) PRIMARY KEY,
    region_id   int NOT NULL REFERENCES regions (region_id)
);

CREATE TABLE locations (
    location_id int PRIMARY KEY,
    country_id  char(2) REFERENCES countries (country_id)
);

CREATE TABLE departments (
    department_id   int PRIMARY KEY,
    department_name varchar(30) NOT NULL,
    location_id     int REFERENCES locations (location_id)
);

CREATE TABLE employees (
    employee_id   int PRIMARY KEY,
    first_name    varchar(20),
    last_name     varchar(25) NOT NULL,
    salary        numeric(8,2),
    hire_date     date NOT NULL,
    manager_id    int REFERENCES employees (employee_id),
    department_id int REFERENCES departments (department_id)
);


INSERT INTO regions (region_id, region_name) VALUES
    (1, 'Europe'),
    (2, 'Americas'),
    (3, 'Asia'),
    (4, 'Africa');

INSERT INTO countries (country_id, region_id) VALUES
    ('IT', 1), ('DE', 1), ('UK', 1),
    ('US', 2), ('CA', 2), ('BR', 2),
    ('JP', 3),
    ('ZA', 4);

INSERT INTO locations (location_id, country_id) VALUES
    (1000, 'US'), (1050, 'US'),
    (1100, 'CA'), (1150, 'BR'),
    (2000, 'UK'), (2500, 'DE'), (2700, 'IT'),
    (3000, 'JP'),
    (3500, 'ZA');

INSERT INTO departments (department_id, department_name, location_id) VALUES
    (10,  'Executive', 1000),
    (20,  'Sales',     1050),
    (30,  'IT',        1000),
    (40,  'Support',   1100),
    (50,  'Marketing', 1100),
    (60,  'Finance',   1100),
    (70,  'Ops',       2000),
    (80,  'EU-Sales',  2500),
    (90,  'R&D',       2700),
    (100, 'APAC',      3000),
    (110, 'Ops-ZA',    3500);


INSERT INTO employees
    (employee_id, first_name, last_name, salary, hire_date, manager_id, department_id) VALUES

    (100, 'Alex',  'Burns',  15000, DATE '2015-02-01', NULL, 10),
    (101, 'Maria', 'Core',   11000, DATE '2016-05-01', 100,  10),
    (102, 'Peter', 'Grant',   8000, DATE '2019-03-01', 101,  10),
    (103, 'Ann',   'Grant',   7000, DATE '2021-01-15', 102,  10),

    (110, 'Alex',  'Devon',  12000, DATE '2018-07-01', NULL, 20),
    (111, 'Sue',   'Lee',     9500, DATE '2020-02-01', 110,  20),
    (112, 'John',  'Smith',   4000, DATE '2020-06-01', 110,  20),
    (113, 'John',  'Adams',   3000, DATE '2020-06-01', 112,  20),

    (120, 'Sue',   'Blake',   8500, DATE '2017-04-01', NULL, 30),
    (121, 'Kim',   'Lee',     5000, DATE '2020-09-01', 120,  30),
    (122, 'John',  'Smith',   5000, DATE '2022-01-10', 120,  30),

    (130, 'Rita',  'Poe',     6000, DATE '2019-11-01', NULL, 40),
    (131, 'John',  'Smith',   4500, DATE '2021-05-01', 130,  40),
    (132, 'Zara',  'Iqbal',   2900, DATE '2025-08-01', 130,  40),
    (133, 'Rita',  'Knox',    5500, DATE '2023-03-01', NULL, 40),
    (134, 'Tom',   'Odell',   3300, DATE '2024-02-01', 132,  40),

    (140, 'Alex',  'Rivera',  7000, DATE '2018-10-01', NULL, 50),
    (141, 'Omar',  'Farid',   3500, DATE '2020-08-01', 140,  50),

    (150, 'Grace', 'Lim',     9000, DATE '2016-01-01', NULL, 60),
    (151, 'Grace', 'Tan',     7500, DATE '2020-04-01', 150,  60),
    (152, 'Ivan',  'Petrov',  8000, DATE '2020-04-01', 150,  60),

    (160, 'Hans',  'Muller',  9000, DATE '2017-06-01', NULL, 70),
    (161, 'Eva',   'Sho',     6000, DATE '2019-02-01', 160,  70),
    (162, 'Eva',   'Lind',    5500, DATE '2021-07-01', 160,  70),
    (163, 'Ben',   'Croc',    5000, DATE '2022-11-01', 160,  70),
    (164, 'Ben',   'Nes',     4800, DATE '2023-05-01', 160,  70),
    (165, 'Lea',   'Fond',    4600, DATE '2025-09-01', 160,  70),
    (166, 'Lea',   'Son',     4000, DATE '2025-09-01', 165,  70),

    (170, 'Karl',  'Weg',    10000, DATE '2015-01-01', NULL, 80),
    (171, 'Mia',   'Foe',     7000, DATE '2020-03-01', 170,  80),
    (172, 'Leo',   'Mar',     6000, DATE '2024-01-01', 170,  80),

    (180, 'Nora',  'Rici',   12000, DATE '2013-09-01', NULL, 90),
    (181, 'Pia',   'Rici',    9000, DATE '2021-06-01', 180,  90),

    (210, 'Yuki',  'Sato',    8000, DATE '2018-05-01', NULL, 100),
    (211, 'Ken',   'Ito',     5000, DATE '2025-09-01', 210,  100),
    (212, 'Amy',   'Ueda',    4000, DATE '2024-06-01', 211,  100),

    (190, 'Sam',   'None',    6500, DATE '2019-08-01', NULL, NULL),
    (191, 'Sam',   'Noone',   6000, DATE '2019-08-01', 190,  NULL);