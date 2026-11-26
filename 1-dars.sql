-- \! cls
-- show database;
-- create database firstsql;
-- create database if not exists firstsql;
-- use firstsql;
-- drop database firstsql;
-- drop database if exists firstsql;
-- create database if not exists firstsql;
-- create table firstclass(id INT,name VARCHAR(50), 
--                         second TEXT,
--                         birth DATE,
--                         kurs INT,
--                         salary REAL
-- );

-- show tables;
-- insert into firstclass values(49836,"Jahongir","Qahramonov","2007-02-16",2,600000);
-- insert into firstclass values(49833,"VAli","Qahramonov","2005-9-16",3,200000),
--     (498312,"Javohir","Qahramonov","2003-10-16",1,600030),
--     (49834,"Amir","Qahramonov","2009-03-16",2,600000),
--     (49839,"OYbek","Qahramon","2008-04-16",4,200000),
--     (49831,"Asil","Qahramv","2002-12-16",2,129000);


-- insert into firstclass (name, birth , salary) values("Jasur","2005-03-12",200000);

-- select 2+2;
-- select now();

-- select YEAR(now());

-- select concat("Jasur"," ","Valiyaev") as FIO;

-- select * from firstclass;

-- select concat(name, " ", second) as FIO, YEAR(birth) as yil from firstclass;

-- -- where

-- select * from firstclass where salary>800000;


-- select * from firstclass where salary>800000 and kurs>3;

-- select birth , name , salary from firstclass where YEAR(birth)  between 2004 and 2009;

-- select * from firstclass where MONTH(birth) IN (3,4,5);

-- select * from firstclass where kurs is NULL;

-- select * from firstclass where name LIKE "j%";

-- select * from firstclass where name like "%i";

-- select * from firstclass where name LIKE "_a%";

-- --ORDER BY

-- select * from firstclass order by name;

-- select * from firstclass order by salary desc;

-- select * from firstclass where kurs is not NULL order by YEAR(birth);

-- select * from firstclass where kurs is not NULL order by YEAR(birth) LIMIT 3;













