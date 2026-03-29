/*

SQL File for DB questions

Created the table, added constraints and query to fetch the details for reliable drivers.

Problem Statement:
You have a database table deliveries tracking package drop-offs.
Schema:
• id (int, PK)
• driver_id (int)
• delivery_status (varchar: 'COMPLETED', 'FAILED', 'LATE')
• attempt_timestamp (datetime)
Write a SQL query to identify "Reliable Drivers".
A "Reliable Driver" is defined as a driver who has:
1. Completed at least 5 deliveries in the month of September 2024.
2. Maintained a 'COMPLETED' rate of 90% or higher for that month.
Output Columns: driver_id, total_deliveries, success_rate (percentage).
Ordering: Order by success_rate descending.
*/

--Creation of Drivers table with constraints
create table Drivers( id int Identity Primary key,driver_id int,delivery_status varchar(20),
attempt_timestamp datetime)

--Adding check constraint for delivery_status column to allow only values of 'Completed','Failed','LAte'

alter table Drivers add constraint CheckConstraint check (delivery_status In ('COMPLETED','FAILED','LATE') )

--Inserting sample values

Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-05-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-28-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-11-2024 09:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-29-2024 12:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(102,'FAILED','09-21-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(103,'LATE','09-11-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(102,'COMPLETED','09-06-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(103,'COMPLETED','09-01-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(103,'COMPLETED','09-27-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(103,'COMPLETED','10-27-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')
Insert into Drivers(driver_id,delivery_status,attempt_timestamp) values(101,'COMPLETED','09-12-2024 10:00:00')


--Actual Query to find reliable drivers
--
DECLARE @totalCount int
SET @totalCount= (select Count(*) from Drivers);


WITH Driverdata as(
select driver_id,count(*) as totaldeliveries, (count(*)*100)/@totalCount as SuccessRate from Drivers  
where MONTH(attempt_timestamp)=9 and delivery_status='COMPLETED'
group by driver_id 
having count(*)>5)

select * from Driverdata where SuccessRate>=90 order by SuccessRate desc;



select * from Drivers