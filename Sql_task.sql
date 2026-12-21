use sla;

CREATE TABLE data1 (

    orderid INT PRIMARY KEY,

    customer_name VARCHAR(100),

    location VARCHAR(100),

    category VARCHAR(50),

    unitprice INT,

    quantity INT,

    sales INT

);

INSERT INTO data1 (orderid, customer_name, location, category, unitprice, quantity, sales) VALUES

(1, 'Sarah Lee', 'Mexico City', 'Electronics', 150, 1, 150),

(2, 'Michael Wong', 'Toronto', 'Furniture', 300, 1, 300),

(3, 'Emily Davis', 'San Francisco', 'Furniture', 150, 3, 450),

(4, 'David Kim', 'Vancouver', 'Clothing', 50, 5, 250),

(5, 'Sophia Patel', 'Tokyo', 'Electronics', 250, 2, 500),

(6, 'Liam Nguyen', 'Mexico City', 'Furniture', 400, 1, 400),

(7, 'Isabella Rossi', 'Toronto', 'Clothing', 75, 3, 225),

(8, 'Ethan Müller', 'San Francisco', 'Electronics', 180, 2, 360),

(9, 'Olivia Sato', 'Vancouver', 'Furniture', 350, 1, 350),

(10, 'Noah Dupont', 'Tokyo', 'Clothing', 60, 4, 240),

(11, 'Emma Hernandez', 'Mexico City', 'Electronics', 220, 2, 440),

(12, 'Jacob Kowalski', 'Toronto', 'Furniture', 280, 2, 560),

(13, 'Ava Morales', 'San Francisco', 'Clothing', 55, 5, 275),

(14, 'William Tanaka', 'Vancouver', 'Electronics', 190, 3, 570),

(15, 'Mia Dupuis', 'Tokyo', 'Furniture', 320, 1, 320),

(16, 'Alexander Ivanov', 'Mexico City', 'Clothing', 65, 4, 260),

(17, 'Isabella Garcia', 'Toronto', 'Electronics', 230, 2, 460),

(18, 'Daniel Moreno', 'San Francisco', 'Furniture', 290, 2, 580),

(19, 'Sophia Nguyen', 'Vancouver', 'Clothing', 70, 3, 210),

(20, 'John Smith', 'Tokyo', 'Electronics', 200, 2, 400);

insert into data1 values (21,'gowtham','Australia','Laptop',98,1,105);

select * from data1;

select category, sum(sales) from data1 group by category;

select location, sum(quantity) from  data1 group by location;

select category, avg(sales)>300 from data1 group by category;

select location, count(*) as total_orders from data1 group by location having  count(*)>3;

select category, max(unitprice) from data1 group by category having max(unitprice)>250;

select location, sum(sales) from data1 group by location having sum(sales)<1500;

select category, sum(sales) from data1 group by category having sum(sales)>200;

select location, sum(sales), count(*) as total_orders from data1 group by location having sum(sales)>1000 and total_orders >3;

select category, avg(unitprice), sum(quantity) from data1 group by category having avg(unitprice)>150 and sum(quantity)>5;

select location, sum(sales), avg(sales) from data1 group by location having sum(sales)>1000 and avg(sales)>250;

select category, count(*) as total_order , sum(sales)>1000 from data1 group by category having total_orders>2 and sum(sales)>1000;

select location, max(sales), min(sales) from data1 group by location having  max(sales)>500 and min(sales)<200;

select category , sum(quantity),avg(sales),count(*) as total_orders from data1  group by category having sum(quantity)>5 and avg(sales)>300 and total_orders>3;

select category,max(sales) from data1 group by category;

select location, min(unitprice) from data1 group by location;