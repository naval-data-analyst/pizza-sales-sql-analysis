-- PIZZA SALES DATASET PROJECT

CREATE DATABASE  PIZZAHUT;
USE PIZZAHUT;


CREATE TABLE ORDERS(
ORDER_ID INT NOT NULL,
ORDER_DATE DATE NOT NULL,
ORDER_TIME TIME NOT NULL,
PRIMARY KEY(ORDER_ID));

CREATE TABLE ORDER_DETAILS(
ORDER_DETAILS_ID INT NOT NULL,
ORDER_ID  INT NULL,
PIZZA_ID TEXT NOT NULL,
QUANTITY INT NOT NULL,
PRIMARY KEY(ORDER_DETAILS_ID));

SELECT*FROM pizzas;

select database();
SHOW TABLES;

SELECT COUNT(*) AS total_records FROM order_details ;



SELECT COUNT(*) AS total_orders FROM orders ;

select COUNT(*) as total_pizza_types from pizza_types;


select COUNT(*) as total_pizzas from pizzas;

describe order_details;
describe pizzas;
describe pizza_types;
select round(sum(od.quantity * p.price), 2) as total_revenue
from order_details od join pizzas p on od.pizza_id = p.pizza_id;

select sum(quantity) as total_pizzas_sold from order_details;

select pt.name, sum(od.quantity) as total_sold
from order_details od join pizzas p on od.pizza_id = p.pizza_id
join pizza_types pt on p.pizza_type_id = pt.pizza_type_id
group by pt.name
order by total_sold desc limit 5;

select pt.category, round( sum(od.quantity *p.price),2) as revenue
from order_details od join pizzas p on od.pizza_id = p.pizza_id
join pizza_types pt on p.pizza_type_id = pt.pizza_type_id
group by pt.category
order by revenue desc;

select hour(order_time)as oredr_hour,
count(order_id) as total_orders
from orders
group by hour(order_time)
order by total_orders desc;