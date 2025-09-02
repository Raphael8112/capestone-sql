DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Customer;
DROP TABLE IF EXISTS Salesman;

CREATE TABLE IF NOT EXISTS Salesman(
    Salesman_id TEXT PRIMARY KEY,
    name TEXT,
    city TEXT,
    commision REAL
);

INSERT INTO Salesman(Salesman_id, name, city, commision) VALUES
("5001","John Peters","New York",0.15),
("5002","Paterson David","London",0.20),
("5003","Stephan Curry","California",0.25),
("5004","Billy Branham","Paris",0.30),
("5005","Nadia Siama","New York",0.35);

CREATE TABLE IF NOT EXISTS Customer(
    customer_id TEXT PRIMARY KEY,
    customer_name TEXT,
    city TEXT,
    grade TEXT,
    Salesman_id TEXT
);

INSERT INTO Customer(customer_id, customer_name, city, grade, Salesman_id) VALUES
("3001","Trevor Phillips","New York","100","5005"),
("3002","Drake Arthur","Iowa","101","5003"),
("3003","Nick Sanders","New York","102","5002"),
("3004","Joshua Cole","Los Angeles","103","5004"),
("3005","Melissa Sanchez","Mexico","104","5005"),
("3006","Anna Elisha","New York","105","5005"),
("3007","Jerry","New York","106","5003"),
("3008","Nick","Munich","107","5005"),
("3009","Leah","Beijing","108","5001"),
("3010","Rebecca","Chelsea","109","5002");

CREATE TABLE IF NOT EXISTS Orders(
    ord_num TEXT PRIMARY KEY,
    purchase_amount REAL,
    ord_date TEXT,
    customer_id TEXT,
    Salesman_id TEXT
);

INSERT INTO Orders(ord_num, purchase_amount, ord_date, customer_id, Salesman_Id) VALUES
("7001",1500,"2025-08-01","3001","5005"),
("7002",2500,"2025-08-02","3003","5003"),
("7003",1800,"2025-08-05","3002","5001"),
("7004",3000,"2025-08-06","3006","5002"),
("7005",1200,"2025-08-07","3005","5004"),
("7006",2200,"2025-08-09","3007","5005"),
("7007",2750,"2025-08-11","3009","5003"),
("7008",1450,"2025-08-12","3004","5001"),
("7009",3300,"2025-08-15","3008","5001"),
("7010",2000,"2025-08-17","3010","5003");

SELECT * FROM Salesman;
SELECT * FROM Customer;
SELECT * FROM Orders;

SELECT s.Salesman_id, s.name AS Salesman, c.customer_name, c.city
FROM Salesman s
JOIN Customer c ON s.Salesman_id = c.Salesman_id;
SELECT o.ord_num, o.purchase_amount,o.ord_date, c.customer_name, s.name AS Salesman
FROM Orders o 
JOIN CUSTOMER c ON o.customer_id = c.customer_id
JOIN SALESMAN s ON O.Salesman_id = s.Salesman_id;SELECT o.ord_num, o.purchase_amount, o.ord_date, c.customer_name, s.name AS Salesman
FROM Orders o
JOIN Customer c ON o.customer_id = c.customer_id
JOIN Salesman s ON o.Salesman_Id = s.Salesman_id;
SELECT s.name AS Salesman, SUM(o.purchase_amount) AS Total_Sales
FROM Orders o
JOIN Salesman s ON o.Salesman_Id = s.Salesman_id
GROUP BY s.name;