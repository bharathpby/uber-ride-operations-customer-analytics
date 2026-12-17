SELECT * FROM uber.uber_data;

with completed_1 as
(
select `Booking Status`,
		count(*) as rides,
        round(count(*) *100.0 / sum(count(*)) over(),1) as percentage,
        sum(`Booking Value`) as total_booking_value,
        round(avg(`Booking Value`),2) as Avg_booking_value
from uber_data
group by `Booking Status`
order by count(*) desc
)
select *
from completed_1
where `booking status` = 'completed';

with checks as
(
select `Vehicle Type`,
		`Booking Status`,
		count(*) as rides,
        sum(`booking value`) as total_booking_value ,
        round(avg(`Booking Value`),2) as avg_booking_value
from uber_data
group by `vehicle type`,`Booking Status`
)
select *,
		round(total_booking_value *100.00 / sum(total_booking_value) over(),2) as Booking_Value_percentage,
        round(rides *100.00 / sum(rides) over(),2) as rides_percentage
from checks
where `booking status` = 'completed';

#the top 10 pickup locations
select `Pickup Location`,
		count(*) as bookings
from uber_data
group by `pickup location`
order by count(*)  desc
limit 10;

#2
#customer cancellation percentage is 7%
select `Booking Status`,
		count(*) as total_rides,
        round(count(*)*100 / sum(count(*)) over(),2) as cancellation_percentage
from uber_data
group by `booking status`;

#the most common customer cancellation reasons is wrong address
with checks as
(
select `Booking Status`,
		`Reason for cancelling by Customer`,
		count(*) as total_rides
from uber_data
group by `booking status`,`Reason for cancelling by Customer`
)
select * ,
		round(total_rides *100 / sum(total_rides) over(),1) as percent
from checks
where `booking status` = 'cancelled by customer'
order by total_rides desc;

#driver cancellation percentage is 18%
select `Booking Status`,
		count(*) as total_rides,
        round(count(*)*100 / sum(count(*)) over(),2) as cancellation_percentage
from uber_data
group by `booking status`;

#most common driver cancellation reasons is customer related issue
with checks as
(
select `Booking Status`,
		`Driver Cancellation Reason`,
		count(*) as total_rides
from uber_data
group by `booking status`,`Driver Cancellation Reason`
)
select *,
		round(total_rides *100 / sum(total_rides) over(),1) as percent
from checks
where `booking status` = 'cancelled by driver'
order by total_rides desc;

#total incomplete rides
select `booking status`,
		count(*) as rides
from uber_data
where `booking status`= 'incomplete'
group by `booking status`;

#most common reasons for incomplete rides is customer demand
select `Incomplete Rides Reason`,
		count(*) as rides
from uber_data
where  `Incomplete Rides Reason` is not null
group by  `Incomplete Rides Reason`
order by rides desc;

#top 10 hours of the day
with checks as
(
select `time`,
		count(*) as bookings
from uber_data
group by `time`
),
checks_2 as
(
select * ,dense_rank() over(order by bookings desc) as ranking
from checks
)
select * 
from checks_2
where ranking between 1 and 10 ;

select * from uber_data;

#Which vehicle type has the highest demand ! is auto
select `vehicle type`,
		count(*) bookings
from  uber_data
group by `vehicle type`
order by bookings desc;

#For each vehicle type, calculate Avg,max,total
select `Vehicle Type`,
		round(avg(`Ride Distance`),2) as avg_ride_distance,
        round(max(`Ride Distance`),2) as max_ride_distance,
        round(sum(`Ride Distance`),2) as total_ride_distance
from uber_data
group by `Vehicle Type`;

#Rating Analysis
select `vehicle type`,
		round(avg(`driver ratings`),2) as avg_driver_rating,
        round(avg(`customer rating`),2) as avg_customer_rating
from uber_data
group by `vehicle type`;


#For each vehicle type, the most common customer cancellation reason.
with checks as
(
select `Vehicle Type`,
		`Reason for cancelling by Customer`,
		count(*) as reasons
from uber_data
where `Reason for cancelling by Customer` is not null
group by `vehicle type`,`Reason for cancelling by Customer`
),
checks_1 as 
(
select *,
		rank() over(partition by `vehicle type`  order by reasons desc) as ranking
from checks
)
select 
* from checks_1
where ranking = 1;


#the pickup locations with the highest customer cancellation rate is [ seelampur]
with checks as
(
select `Pickup Location`,
		`booking status`,
        count(*) as rides
from uber_data 
group by `Pickup Location`,`booking status`
),
checks_1 as 
(
select *,
		dense_rank() over(partition by `booking status`   order by rides desc) as ranking
from checks
)
select * 
from checks_1
where `booking status` = 'cancelled by customer' and ranking = 1;

# the pickup locations with the highest driver cancellation rate is [nehru place]
with checks as
(
select `Pickup Location`,
		`booking status`,
        count(*) as rides
from uber_data 
group by `Pickup Location`,`booking status`
),
checks_1 as 
(
select *,
		dense_rank() over(partition by `booking status`   order by rides desc) as ranking
from checks
)
select * 
from checks_1
where `booking status` = 'cancelled by driver' and ranking = 1;

# top 10 dates with the highest total Booking Value from completed rides.
select `date`,
		`booking status`,
		sum(`Booking Value`) book_value
from uber_data
where `Booking Status` = 'completed'
group by `date`,`booking status`
order by book_value desc
limit 10 ;

# the top 10 completed rides with the highest Booking Value
select 	`booking status`,
        `Booking ID`,
		`Customer ID`,
		`Vehicle Type`,
		`Pickup Location`,
		`Drop Location`,
		`Ride Distance`,
        sum(`booking value`) as book_value
from uber_data
where `Booking Status` = 'completed'
group by `booking status`,
		`Booking ID`,
		`Customer ID`,
		`Vehicle Type`,
		`Pickup Location`,
		`Drop Location`,
		`Ride Distance`
order by book_value desc
limit 10 ;

select * from uber_data;

# Distance vs Revenue
with checks as 
(
select `booking status`,
		`ride distance`,
        sum(`booking value`	) as booking_value
from uber_data
where `booking status` = 'completed'
group by `booking status`,
		`ride distance`
order by `ride distance`
)
select * ,lag(booking_value) over(order by `ride distance`) as compare ,
		lag(booking_value) over(order by `ride distance` )  - booking_value as changes
from checks;





 





