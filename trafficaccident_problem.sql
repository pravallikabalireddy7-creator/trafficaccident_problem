use trafficaccident_problem;
create table accidents(
accident_id int primary key,
city varchar(50),
accident_date date,
accident_time time,
weather varchar(20),
severity varchar(20)
);

insert into accidents values
(1,'vizag','2026-03-14','3:30:00','sunny','minor'),
(2,'hyderabad','2026-03-15','3:50:00','foggy','major'),
(3,'chittoor','2026-03-16','4:30:00','rainy','minor'),
(4,'nellore','2026-03-17','5:30:00','sunny','major'),
(5,'banglore','2026-03-18','6:30:00','foggy','minor'),
(6,'chennai','2026-03-19','8:30:00','rainy','major');

select (accident_time),count(*) as total_accidents
from accidents
group by (accident_time)
order by total_accidents desc;

select weather,count(*) as total_accidents
from accidents
group by weather
order by total_accidents desc;

select city ,count(*) as total_accidents
from accidents
group by city
order by total_accidents desc;

select dayname(accident_date)as day,count(*) as total_accidents
from accidents
group by dayname(accident_date);
