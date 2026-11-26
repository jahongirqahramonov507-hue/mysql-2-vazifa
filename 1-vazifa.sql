
----------------- VAZIFA---------------------------------------------------

create database if not exists KOMPUTER;

use KOMPUTER;

create table if not exists komputerlar(brand VARCHAR(50), model VARCHAR(50),cpu VARCHAR(50),frequency REAL, ram INT,os VARCHAR(50), price INT);

show tables;

insert into komputerlar values
('Apple', 'MacBook Pro 14', 'Intel Core i7', 3.9, 16, 'Windows 10', 2500),
('ASUS', 'ZenBook 14', 'AMD Ryzen 5', 3.6, 8, 'Windows 11', 1200),
('Apple', 'MacBook Air M1', 'Intel Core i5', 3.2, 8, 'Ubuntu 20.04', 1800),
('ASUS', 'VivoBook 15', 'Intel Core i7', 3.8, 16, 'Windows 10', 900),
('HP', 'Pavilion 15', 'AMD Ryzen 5', 3.5, 8, 'Windows 11', 750),
('Lenovo', 'ThinkPad X1', 'Intel Core i5', 3.4, 16, 'Ubuntu 20.04', 1400),
('Dell', 'XPS 13', 'Intel Core i7', 3.9, 16, 'Windows 10', 2200),
('Acer', 'Aspire 5', 'AMD Ryzen 5', 3.7, 8, 'Windows 11', 650),
('HP', 'EliteBook 840', 'Intel Core i5', 3.3, 16, 'Windows 10', 1100),
('Lenovo', 'IdeaPad 3', 'AMD Ryzen 3', 2.5, 8, 'Ubuntu 20.04', 550),
('Dell', 'Inspiron 15', 'Intel Core i7', 3.8, 8, 'Windows 11', 950),
('Acer', 'Swift 3', 'AMD Ryzen 5', 3.6, 16, 'Windows 10', 850),
('MSI', 'Modern 14', 'Intel Core i5', 3.5, 8, 'Windows 11', 1000),
('MSI', 'GF63 Thin', 'Intel Core i7', 3.9, 16, 'Windows 10', 1600),
('Apple', 'MacBook Pro 16', 'Intel Core i9', 4.2, 16, 'Ubuntu 20.04', 3000),
('ASUS', 'ROG Strix', 'AMD Ryzen 7', 3.9, 16, 'Windows 11', 2800),
('HP', 'Victus 16', 'AMD Ryzen 7', 3.8, 16, 'Windows 10', 1700),
('Lenovo', 'Legion 5', 'Intel Core i7', 3.9, 16, 'Windows 11', 1900),
('Dell', 'Latitude 5420', 'Intel Core i5', 3.6, 8, 'Ubuntu 20.04', 800),
('Acer', 'Nitro 5', 'AMD Ryzen 7', 3.9, 16, 'Windows 10', 1500);

-- 1-shart
select * from komputerlar order by price desc LIMIT 1;

-- 2-shart
select * from komputerlar order by price limit 1;

-- 3-shart

select frequency from komputerlar where price between 400 and 1000 
AND cpu like "%intel%";

-- 4-shart

select COUNT(*) from komputerlar where brand = "Apple";

-- 5-shart 

select * from komputerlar
where os like "%Windows%"
AND ram = 8
AND brand ="ASUS"
order by price;















