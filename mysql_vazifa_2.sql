
create database transport_routes_db;
use transport_routes_db;

create table routes(id INT PRIMARY key AUTO_INCREMENT,
route_number VARCHAR(10),
start_point VARCHAR(50),
end_point VARCHAR(50),
duration_min INT,
distance_km DECIMAL(5,1),
ticket_price DECIMAL(5,2),
bus_type VARCHAR(20));


INSERT INTO routes
(route_number, start_point, end_point, duration_min, distance_km, ticket_price, bus_type)
VALUES
("12", "Toshkent", "Chilonzor", 25, 8.5, 18.00, "Shahar"),
("21A", "Toshkent", "Yunusobod", 35, 12.5, 20.00, "Shahar"),
("75", "Toshkent", "Sergeli", 45, 18.2, 25.00, "Shahar"),
("18", "Toshkent", "Olmazor", 30, 10.5, 18.00, "Elektr"),
("45", "Toshkent", "Qibray", 55, 22.5, 35.00, "Tezyurar"),
("30", "Toshkent", "Parkent", 90, 45.0, 70.00, "Tezyurar"),
("67", "Samarqand", "Registon", 20, 6.5, 15.00, "Shahar"),
("15", "Buxoro", "Kogon", 30, 12.0, 20.00, "Elektr"),
("90", "Toshkent", "Bekobod", 120, 90.5, 100.00, "Tezyurar"),
("24", "Andijon", "Asaka", 40, 15.5, 25.00, "Shahar"),
("33", "Namangan", "Chortoq", 50, 25.0, 40.00, "Tezyurar"),
("56", "Farg'ona", "Marg'ilon", 35, 14.5, 20.00, "Elektr");

+----+--------------+-------------+-----------+--------------+-------------+--------------+----------+
| id | route_number | start_point | end_point | duration_min | distance_km | ticket_price | bus_type |
+----+--------------+-------------+-----------+--------------+-------------+--------------+----------+
|  1 | 12           | Toshkent    | Chilonzor |           25 |         8.5 |        18.00 | Shahar   |
|  2 | 21A          | Toshkent    | Yunusobod |           35 |        12.5 |        20.00 | Shahar   |
|  3 | 75           | Toshkent    | Sergeli   |           45 |        18.2 |        25.00 | Shahar   |
|  4 | 18           | Toshkent    | Olmazor   |           30 |        10.5 |        18.00 | Elektr   |
|  5 | 45           | Toshkent    | Qibray    |           55 |        22.5 |        35.00 | Tezyurar |
|  6 | 30           | Toshkent    | Parkent   |           90 |        45.0 |        70.00 | Tezyurar |
|  7 | 67           | Samarqand   | Registon  |           20 |         6.5 |        15.00 | Shahar   |
|  8 | 15           | Buxoro      | Kogon     |           30 |        12.0 |        20.00 | Elektr   |
|  9 | 90           | Toshkent    | Bekobod   |          120 |        90.5 |       100.00 | Tezyurar |
| 10 | 24           | Andijon     | Asaka     |           40 |        15.5 |        25.00 | Shahar   |
| 11 | 33           | Namangan    | Chortoq   |           50 |        25.0 |        40.00 | Tezyurar |
| 12 | 56           | Farg'ona    | Marg'ilon |           35 |        14.5 |        20.00 | Elektr   |
+----+--------------+-------------+-----------+--------------+-------------+--------------+----------+


-- 1-shart

select route_number, ticket_price from routes 
order by ticket_price;

+--------------+--------------+
| route_number | ticket_price |
+--------------+--------------+
| 67           |        15.00 |
| 12           |        18.00 |
| 18           |        18.00 |
| 21A          |        20.00 |
| 15           |        20.00 |
| 56           |        20.00 |
| 75           |        25.00 |
| 24           |        25.00 |
| 45           |        35.00 |
| 33           |        40.00 |
| 30           |        70.00 |
| 90           |       100.00 |
+--------------+--------------+
12 rows in set (0.00 sec)

--2-shart

select route_number, distance_km 
from routes
order by distance_km desc 
limit 3;

+--------------+-------------+
| route_number | distance_km |
+--------------+-------------+
| 90           |        90.5 |
| 30           |        45.0 |
| 33           |        25.0 |
+--------------+-------------+

-- 3-shart

select route_number, duration_min 
from routes
where duration_min >30
and bus_type=="shahar";


+--------------+--------------+
| route_number | duration_min |
+--------------+--------------+
| 21A          |           35 |
| 75           |           45 |
| 24           |           40 |
+--------------+--------------+

-- 4-shart

select bus_type, avg(ticket_price) as ortacha_narx
from routes 
group by bus_type;

+----------+--------------+
| bus_type | ortacha_narx |
+----------+--------------+
| Shahar   |    20.600000 |
| Elektr   |    19.333333 |
| Tezyurar |    61.250000 |
+----------+--------------+
