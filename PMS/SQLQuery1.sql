CREATE DATABASE pharmacy;

USE pharmacy;

CREATE TABLE users (
    id INT IDENTITY(1,1) PRIMARY KEY,
    userRole VARCHAR(50) NOT NULL,
    name VARCHAR(250) NOT NULL,
    dob VARCHAR(250) NOT NULL,
    mobile BIGINT NOT NULL,
    email VARCHAR(250) NOT NULL,
    username VARCHAR(250) UNIQUE NOT NULL,
    pass VARCHAR(250) NOT NULL
);

CREATE TABLE medic (
    id INT IDENTITY(1,1) PRIMARY KEY,
    mid VARCHAR(250) NOT NULL,
    mname VARCHAR(250) NOT NULL,
    mnumber VARCHAR(250) NOT NULL,
    mDate VARCHAR(250) NOT NULL,
    eDate VARCHAR(250) NOT NULL,
    quantity BIGINT NOT NULL,
    perUnit BIGINT NOT NULL
);



CREATE TABLE ShopInfo (
    ShopID INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(150) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Email VARCHAR(100)
);

CREATE TABLE Bill (
    BillID INT IDENTITY(1,1) PRIMARY KEY,
    BillNo VARCHAR(30) UNIQUE NOT NULL,
    CustomerName VARCHAR(150),
    CustomerPhone VARCHAR(20),
    CustomerEmail VARCHAR(100),
    TotalAmount INT,
    BillDate DATETIME DEFAULT GETDATE()
);




SELECT * FROM users;
DROP TABLE users;

SELECT * FROM medic;
DROP TABLE medic;

SELECT * FROM ShopInfo;
DROP TABLE ShopInfo;

SELECT * FROM Bill;
DROP TABLE Bill;

select * from medic where edate >= getdate()
select mname from medic where eDate >= getdate() and quantity >'0'