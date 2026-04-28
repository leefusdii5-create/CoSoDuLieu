CREATE DATABASE SalesManagements;
USE SalesManagements;

CREATE TABLE Product (
  ProductID INT PRIMARY KEY,
  TenSanPham VARCHAR(100) not null,
  NhaSanXuat VARCHAR(50) NOT NULL ,
  DonGia DECIMAL(18,2),
  SoLuongTon INT DEFAULT 0
);

INSERT INTO `salesmanagements`.`Product` (`ProductID`, `TenSanPham`, `NhaSanXuat`, `DonGia`, `SoLuongTon`)
VALUES
('1', 'MacBook Air M2','Apple',20000000,10),
('2','iPhone 17 Pro MAX','Apple',35000000,15),
('3','ThinkPad','Lenovo',18000000,8),
('4','ROG Laptop','Asus',22000000,12),
('5','Dell XPS','Dell',19000000,7);

CREATE TABLE Customer (
  CustomerID INT primary key,
  HoTen VARCHAR(100) NOT NULL,
  Email VARCHAR(100) NOT NULL UNIQUE,
  SoDienThoai CHAR(10),
  DiaChi VARCHAR(200)
);

CREATE TABLE Orrder (
  OrderID INT,
  FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
  NgayDatHang DATE default (current_date),
  TongTien DECIMAL(10,2)
);

CREATE TABLE Order_Detail (
  OrderID INT AUTO_INCREMENT REFERENCES Orrder(OrderID),
  ProductID VARCHAR(10) REFERENCES Product(ProductID),
  SoLuongMua INT,
  GiaBan DECIMAL(18,2),
  PRIMARY KEY (OrderID, ProductID)
);

ALTER TABLE Orrder ADD GhiChu TEXT;
DROP TABLE Order_Detail;
DROP TABLE Orrder;


INSERT INTO Customer VALUES
('1','Nguyen Van A','a@gmail.com','0901234567','HCM'),
('2','Tran Thi B','b@gmail.com',NULL,'HN'),
('3','Le Van C','c@gmail.com','0912345678','HN'),
('4','Pham Thi D','d@gmail.com','0923456789','HCM'),
('5','Hoang Van E','e@gmail.com','0934567890','Hue');

INSERT INTO Orrder VALUES
('OD1','1','2026-03-15',40000000),
('OD2','2','2026-03-20',25000000),
('OD3','3','2026-04-01',18000000),
('OD4','4','2026-03-25',22000000),
('OD5','5','2026-04-10',20000000);

INSERT INTO Order_Detail VALUES
('01','NULL',2,20000000),
('02','NULL',1,25000000),
('03','NULL',3,18000000),
('04','NULL',6,22000000),
('05','NULL',4,19000000);

UPDATE Product SET DonGia = DonGia*0.9 WHERE NhaSanXuat='Apple';

DELETE FROM Customer WHERE SoDienThoai IS NULL;


SELECT * FROM Product WHERE DonGia BETWEEN 10000000 AND 20000000;

SELECT c.HoTen, o.OrderID
FROM Customer c JOIN Orrder o ON c.CustomerID=o.CustomerID
WHERE MONTH(o.NgayDatHang)=3 AND YEAR(o.NgayDatHang)=2026;

SELECT HoTen, OrderID
From Customer
where month=3 and year=2026;

SELECT p.TenSanPham
FROM 

SELECT DISTINCT c.*
FROM Customer c
WHERE p.TenSanPham='MacBook Air M2';
