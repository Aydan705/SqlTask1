CREATE DATABASE ECommerceDB;

GO

USE ECommerceDB;

GO



CREATE TABLE Categories
(
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE Products
(
    Id INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL CHECK (Price > 0),
    StockCount INT NOT NULL CHECK (StockCount >= 0),
    CategoryId INT FOREIGN KEY REFERENCES Categories(Id) on delete cascade on update cascade,
    CreatedAt DATETIME2 DEFAULT SYSDATETIME()
);
CREATE TABLE Customers
(
    Id INT PRIMARY KEY IDENTITY(1,1),
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Email NVARCHAR(150) NOT NULL UNIQUE,
    Phone NVARCHAR(20) NULL,
    CreatedAt DATETIME2 DEFAULT SYSDATETIME()
);
CREATE TABLE Orders
(
    Id INT PRIMARY KEY IDENTITY(1,1),
    CustomerId INT FOREIGN KEY REFERENCES Customers(Id) on delete cascade on update cascade,
    OrderDate DATETIME2 DEFAULT SYSDATETIME(),
    Status NVARCHAR(30) NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL CHECK (TotalAmount >= 0)
);
CREATE TABLE OrderItems
(
    Id INT PRIMARY KEY IDENTITY(1,1),
    OrderId INT FOREIGN KEY REFERENCES Orders(Id) on delete cascade on update cascade,
    ProductId INT FOREIGN KEY REFERENCES Products(Id) on delete cascade on update cascade,
    Quantity INT NOT NULL CHECK (Quantity > 0),
    UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice > 0)
);
CREATE TABLE Payments
(
    Id INT PRIMARY KEY IDENTITY(1,1),
    OrderId INT UNIQUE FOREIGN KEY REFERENCES Orders(Id) on delete cascade on update cascade,
    Amount DECIMAL(10,2) NOT NULL CHECK (Amount > 0),
    PaymentDate DATETIME2 DEFAULT SYSDATETIME(),
    PaymentMethod NVARCHAR(30) NOT NULL,
    PaymentStatus NVARCHAR(30) NOT NULL
);



INSERT INTO Categories (Name)
VALUES
('Electronics'),
('Clothing'),
('Books'),
('Accessories'),
('Home Appliances');


INSERT INTO Products (Name, Price, StockCount, CategoryId)
VALUES
('iPhone 16', 2200.00, 15, 1),
('Samsung S25', 1800.00, 20, 1),
('Asus Vivobook', 1500.00, 10, 1),
('AirPods Pro', 350.00, 25, 1),
('T-Shirt', 25.00, 100, 2),
('Jeans', 65.00, 50, 2),
('Jacket', 120.00, 30, 2),
('Clean Code', 45.00, 20, 3),
('C# in Depth', 60.00, 15, 3),
('Design Patterns', 55.00, 10, 3),
('Smart Watch', 250.00, 12, 4),
('Backpack', 80.00, 35, 4),
('Coffee Machine', 300.00, 8, 5),
('Microwave', 220.00, 0, 5),
('Vacuum Cleaner', 450.00, 5, 5);



INSERT INTO Customers (FirstName, LastName, Email, Phone)
VALUES
(N'Əli', N'Əliyev', 'ali@gmail.com', '0501234567'),
(N'Aysel', N'Məmmədova', 'aysel@mail.ru', '0552345678'),
(N'Murad', N'Həsənov', 'murad@outlook.com', '0703456789'),
(N'Nigar', N'Quliyeva', 'nigar@gmail.com', NULL),
(N'Elvin', N'Abbasov', 'elvin@yahoo.com', '0774567890'),
(N'Leyla', N'İsmayılova', 'leyla@mail.ru', NULL),
(N'Orxan', N'Rzayev', 'orxan@gmail.com', '0515678901'),
(N'Fidan', N'Əhmədova', 'fidan@outlook.com', '0996789012');


INSERT INTO Orders (CustomerId, OrderDate, Status, TotalAmount)
VALUES
(1, '2026-11-01', 'Completed', 2550.00),
(2, '2026-11-03', 'Completed', 115.00),
(3, '2026-11-05', 'Pending', 1500.00),
(1, '2026-11-07', 'Completed', 105.00),
(4, '2026-11-10', 'Cancelled', 250.00),
(5, '2026-11-12', 'Shipped', 380.00),
(2, '2026-11-15', 'Completed', 1800.00),
(6, '2026-11-18', 'Pending', 240.00),
(7, '2026-11-20', 'Completed', 450.00),
(3, '2026-12-01', 'Shipped', 700.00);



INSERT INTO OrderItems (OrderId, ProductId, Quantity, UnitPrice)
VALUES
(1, 1, 1, 2200.00),
(1, 4, 1, 350.00),

(2, 5, 2, 25.00),
(2, 6, 1, 65.00),

(3, 3, 1, 1500.00),

(4, 8, 1, 45.00),
(4, 9, 1, 60.00),

(5, 11, 1, 250.00),

(6, 13, 1, 300.00),
(6, 12, 1, 80.00),

(7, 2, 1, 1800.00),

(8, 7, 2, 120.00),

(9, 15, 1, 450.00),

(10, 4, 2, 350.00);



INSERT INTO Payments
    (OrderId, Amount, PaymentDate, PaymentMethod, PaymentStatus)
VALUES
(1, 2550.00, '2026-11-01', 'Card', 'Paid'),
(2, 115.00, '2026-11-03', 'Cash', 'Paid'),
(4, 105.00, '2026-11-07', 'Card', 'Paid'),
(5, 250.00, '2026-11-10', 'Card', 'Refunded'),
(6, 380.00, '2026-11-12', 'Card', 'Paid'),
(7, 1800.00, '2026-11-15', 'Bank Transfer', 'Paid'),
(9, 450.00, '2026-11-20', 'Cash', 'Paid'),
(10, 700.00, '2026-12-01', 'Card', 'Paid');



SELECT * FROM Categories;
SELECT * FROM Products;
SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM OrderItems;
SELECT * FROM Payments;













--7. Seçdiyin bir məhsulun qiymətini dəyiş.
update Products
set Price = 20
where Id = 3
--8. Seçdiyin bir müştərinin telefon nömrəsini yenilə.
update Customers
set Phone = '8276421'
where Id = 2
--9. Seçdiyin bir məhsulun stok sayını artır.
update Products
set StockCount = StockCount+10
where Id = 3
--10. Seçdiyin bir sifarişin statusunu dəyiş.
update Orders 
set Status = 'Completed'
where Id = 3
--11. Bir məhsulu silməyə çalış. Əgər əlaqəli OrderItems qeydləri varsa, yaranan məhdudiyyəti araşdır və məlumatların bütövlüyünü pozmadan düzgün həll et.
delete from Products
where Id = 1


--1. Bütün məhsulları göstər.
select * from Products
--2. Yalnız məhsulun adını və qiymətini göstər.
select Name , Price from Products
--3. Qiyməti 100-dən böyük olan məhsulları göstər.
select * from Products 
where Price>100
--4. Stok sayı 10-dan az olan məhsulları göstər.
select * from Products
where StockCount <10
--5. Məhsulları qiymətinə görə bahadan ucuza sırala.
select * from Products
Order by Price desc
--6. Adında 'a' hərfi olan məhsulları tap.
select *from Products 
where name like '%a%'
--7. Hər məhsulun adını, qiymətini və kateqoriya adını göstər.
select p.Id,p.Name, c.Name from Products p
inner join Categories c
on p.CategoryId = c.Id
--8. Hər kateqoriyada neçə məhsul olduğunu göstər.
select c.Name, count(p.Name) CountOfProducts from Products p
inner join Categories c
on p.CategoryId = c.Id
group by c.Name
--9. Hər müştərinin adını, soyadını və sifariş sayını göstər.
select c.FirstName, c.LastName, Count(c.FirstName) OrderCount  from Customers c
inner join Orders o
on c.Id = o.CustomerId
group by c.FirstName, c.LastName
--10. Hər sifarişin ID-sini, müştərinin adını və sifariş tarixini göstər.
select o.Id, c.FirstName, o.OrderDate
from Orders o
left join Customers c
on o.CustomerId = c.Id

--11. Hər sifarişdəki məhsulun adını, sayını və sifariş zamanı tətbiq olunan vahid qiymətini göstər.
select oi.OrderId, p.Name, oi.Quantity, oi.UnitPrice
from OrderItems oi
inner join Products p
on oi.ProductId = p.Id

--12. Ən çox sifariş verən müştərini tap.
select top (1) with ties c.FirstName, c.LastName, count(o.Id) OrderCount
from Customers c
inner join Orders o
on c.Id = o.CustomerId
group by c.Id, c.FirstName, c.LastName
order by count(o.Id) desc

--13. Ən çox satılan məhsulu tap. Satış sayını Quantity cəmi əsasında hesabla.
select top (1) with ties p.Name, sum(oi.Quantity) TotalQuantity
from Products p
inner join OrderItems oi
on p.Id = oi.ProductId
group by p.Id, p.Name
order by sum(oi.Quantity) desc

--14. Ödənişi tamamlanmış sifarişləri göstər.
select o.*
from Orders o
inner join Payments p
on o.Id = p.OrderId
where p.PaymentStatus = 'Paid'

--15. Heç bir sifariş verməmiş müştəriləri tap.
select c.*
from Customers c
left join Orders o
on c.Id = o.CustomerId
where o.Id is null

--16. Heç bir sifarişdə istifadə edilməyən məhsulları tap.
select p.*
from Products p
left join OrderItems oi
on p.Id = oi.ProductId
where oi.Id is null

--17. Hər sifarişin ümumi məbləğini OrderItems məlumatlarından (Quantity × UnitPrice) hesabla.
select o.Id, coalesce(sum(oi.Quantity * oi.UnitPrice), 0) TotalAmount
from Orders o
left join OrderItems oi
on o.Id = oi.OrderId
group by o.Id

--18. Orta məhsul qiymətindən baha olan məhsulları subquery istifadə edərək tap.
select *
from Products
where Price > (
    select avg(Price)
    from Products
)

--19. Son 30 gün ərzində verilmiş sifarişləri göstər.
select *
from Orders
where OrderDate >= dateadd(day, -30, sysdatetime())
and OrderDate <= sysdatetime()

--20. Ən çox gəlir gətirən kateqoriyanı tap. Gəliri sifariş sətirlərindəki Quantity × UnitPrice əsasında hesabla.
select top (1) with ties c.Name, sum(oi.Quantity * oi.UnitPrice) TotalRevenue
from Categories c
inner join Products p
on c.Id = p.CategoryId
inner join OrderItems oi
on p.Id = oi.ProductId
group by c.Id, c.Name
order by sum(oi.Quantity * oi.UnitPrice) desc


