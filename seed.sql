-- Paper Lantern Books: a fictional online bookshop used throughout the course
CREATE TABLE authors (
    author_id  int PRIMARY KEY,
    name       text NOT NULL,
    country    text NOT NULL,
    born_year  int
);
CREATE TABLE books (
    book_id        int PRIMARY KEY,
    title          text NOT NULL,
    author_id      int NOT NULL REFERENCES authors,
    genre          text,
    price          numeric(6,2) NOT NULL CHECK (price > 0),
    published_year int NOT NULL,
    stock          int NOT NULL CHECK (stock >= 0)
);
CREATE TABLE customers (
    customer_id int PRIMARY KEY,
    full_name   text NOT NULL,
    email       text NOT NULL UNIQUE,
    city        text,
    country     text NOT NULL,
    joined_on   date NOT NULL,
    referred_by int REFERENCES customers
);
CREATE TABLE orders (
    order_id    int PRIMARY KEY,
    customer_id int NOT NULL REFERENCES customers,
    ordered_at  timestamptz NOT NULL,
    status      text NOT NULL
);
CREATE TABLE order_items (
    order_id   int REFERENCES orders ON DELETE CASCADE,
    book_id    int REFERENCES books,
    quantity   int NOT NULL CHECK (quantity > 0),
    unit_price numeric(6,2) NOT NULL,
    PRIMARY KEY (order_id, book_id)
);
CREATE TABLE employees (
    employee_id int PRIMARY KEY,
    name        text NOT NULL,
    role        text NOT NULL,
    manager_id  int REFERENCES employees,
    salary      int NOT NULL,
    hired_on    date NOT NULL
);
CREATE TABLE reviews (
    book_id     int REFERENCES books,
    customer_id int REFERENCES customers,
    rating      int NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment     text,
    PRIMARY KEY (book_id, customer_id)
);

INSERT INTO authors VALUES
 (1,'Nora Vale','Ireland',1974), (2,'Kenji Arata','Japan',1981), (3,'Lucia Ferrer','Spain',1969),
 (4,'Tom Okafor','Nigeria',1990), (5,'Ingrid Solberg','Norway',1958), (6,'Ravi Menon','India',1986),
 (7,'Clara Novak','Czechia',NULL);

INSERT INTO books VALUES
 (1,'The Glass Harbor',1,'Fiction',14.99,2019,12),
 (2,'Winter Orchard',1,'Fiction',12.50,2022,0),
 (3,'Signals in the Rain',2,'Sci-Fi',18.00,2021,7),
 (4,'The Ninth Orbit',2,'Sci-Fi',21.50,2024,15),
 (5,'Salt and Saffron',3,'Cooking',29.90,2018,4),
 (6,'A Table for Twelve',3,'Cooking',34.00,2023,9),
 (7,'Lagos Nights',4,'Mystery',11.99,2020,22),
 (8,'The Quiet Ledger',4,'Mystery',13.99,2025,18),
 (9,'North of Silence',5,'Poetry',9.50,2015,3),
 (10,'Fjord Letters',5,NULL,16.00,2017,6),
 (11,'Data for Humans',6,'Technology',39.00,2024,11),
 (12,'The Patient Machine',6,'Technology',27.50,2026,25);

INSERT INTO customers VALUES
 (1,'Maya Chen','maya@example.com','Toronto','Canada','2024-01-15',NULL),
 (2,'Liam Novak','liam@example.com','Prague','Czechia','2024-03-02',1),
 (3,'Sofia Rossi','sofia@example.com','Milan','Italy','2024-06-21',1),
 (4,'Noah Becker','noah@example.com','Berlin','Germany','2024-11-09',NULL),
 (5,'Aisha Bello','aisha@example.com','Lagos','Nigeria','2025-02-17',3),
 (6,'Diego Ruiz','diego@example.com',NULL,'Spain','2025-05-30',NULL),
 (7,'Emma Larsen','emma@example.com','Oslo','Norway','2025-09-12',2),
 (8,'Arjun Rao','arjun@example.com','Pune','India','2026-01-08',5),
 (9,'Hana Sato','hana@example.com','Osaka','Japan','2026-04-25',NULL),
 (10,'Omar Haddad','omar@example.com',NULL,'Jordan','2026-10-03',1);

INSERT INTO orders VALUES
 (101,1,'2026-01-05 10:15+00','shipped'),  (102,2,'2026-01-19 18:40+00','shipped'),
 (103,3,'2026-02-02 09:05+00','shipped'),  (104,1,'2026-02-23 21:30+00','shipped'),
 (105,4,'2026-03-11 14:00+00','cancelled'),(106,5,'2026-03-28 08:45+00','shipped'),
 (107,2,'2026-04-14 12:20+00','shipped'),  (108,6,'2026-05-06 16:55+00','shipped'),
 (109,3,'2026-06-17 11:10+00','shipped'),  (110,7,'2026-07-01 19:25+00','shipped'),
 (111,1,'2026-08-09 13:35+00','shipped'),  (112,8,'2026-09-15 07:50+00','shipped'),
 (113,5,'2026-10-04 22:05+00','shipped'),  (114,9,'2026-11-12 15:45+00','paid'),
 (115,2,'2026-11-27 10:00+00','paid'),     (116,4,'2026-12-03 17:30+00','shipped'),
 (117,1,'2026-12-20 09:40+00','paid'),     (118,8,'2026-12-29 20:15+00','pending');

INSERT INTO order_items VALUES
 (101,1,1,14.99),(101,3,2,18.00), (102,7,1,11.99), (103,5,1,29.90),(103,6,1,34.00),
 (104,4,1,21.50), (105,11,1,39.00), (106,7,2,11.99),(106,8,1,13.99), (107,3,1,18.00),
 (107,4,1,21.50), (108,9,3,9.50), (109,6,1,34.00), (110,10,1,16.00),(110,9,1,9.50),
 (111,11,1,39.00),(111,12,1,27.50), (112,12,2,27.50), (113,8,1,13.99),(113,1,1,14.99),
 (114,3,1,18.00),(114,4,1,21.50), (115,11,2,39.00), (116,5,1,29.90), (117,12,1,27.50),
 (117,4,1,21.50), (118,7,1,11.99);

INSERT INTO employees VALUES
 (1,'Grace Kim','Director',NULL,128000,'2019-04-01'),
 (2,'Marco Silva','Engineering Lead',1,112000,'2020-02-10'),
 (3,'Priya Nair','Sales Lead',1,98000,'2020-07-20'),
 (4,'Jonas Weber','Developer',2,94000,'2021-11-03'),
 (5,'Fatima Zahra','Developer',2,99000,'2022-05-16'),
 (6,'Ben Carter','Sales Agent',3,61000,'2023-01-09'),
 (7,'Yuki Mori','Sales Agent',3,64000,'2024-08-26'),
 (8,'Elena Petrova','Data Analyst',2,88000,'2025-03-17');

INSERT INTO reviews VALUES
 (1,1,5,'Beautiful and calm'), (3,1,4,NULL), (7,2,4,'Great pace'), (5,3,5,'Cooked everything'),
 (6,3,3,'Lovely photos'), (7,5,5,'Could not stop'), (8,5,4,NULL), (4,2,5,'A new favorite'),
 (11,1,5,'Very clear'), (12,8,4,'Thoughtful'), (9,6,2,'Not for me'), (3,9,5,NULL);
