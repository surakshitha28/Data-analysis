create database uber_data_analysis;
use uber_data_analysis;
CREATE TABLE ncr_ride_bookings (
    date DATE,
    time TIME,
    booking_id VARCHAR(50),
    booking_status VARCHAR(30),
    customer_id VARCHAR(50),
    vehicle_type VARCHAR(30),
    pickup_location VARCHAR(100),
    drop_location VARCHAR(100),
    avg_vtat FLOAT,
    avg_ctat FLOAT,
    cancelled_rides_by_customer INT,
    reason_for_cancelling_by_customer varchar(50),
    cancelled_rides_by_driver INT,
    driver_cancellation_reason varchar(50),
    incomplete_rides int,
    incomplete_rides_reason varchar(50),
    booking_value FLOAT,
    ride_distance FLOAT,
    driver_ratings FLOAT,
    customer_rating FLOAT,
    payment_method VARCHAR(30)
);
 
#total bookings

select count(*) as ncr_total_bookings

from ncr_ride_bookings ;

#completed vs cancelled

select booking_status, count(*) as count
from ncr_ride_bookings
group by booking_status;

#Cancellation %

SELECT 
  booking_status,
  ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM ncr_ride_bookings),2) AS percentage
FROM ncr_ride_bookings
GROUP BY booking_status;

#Customer vs Driver Cancellations
SELECT
  SUM(cancelled_rides_by_customer) AS customer_cancel,
  SUM(cancelled_rides_by_driver) AS driver_cancel
FROM ncr_ride_bookings;

#Total Revenue
SELECT SUM(booking_value) AS total_revenue
FROM ncr_ride_bookings;

#Revenue by Vehicle Type
select sum(booking_value) as revenue, vehicle_type
from ncr_ride_bookings
group by vehicle_type
order by revenue desc;

#Peak Booking Hours

SELECT HOUR(time) AS hour, COUNT(*) AS bookings
FROM ncr_ride_bookings
GROUP BY HOUR(time)
ORDER BY bookings DESC;

#Bookings by Day
SELECT DAYNAME(date) AS day, COUNT(*) AS bookings
FROM ncr_ride_bookings
GROUP BY day;

#rating analysis
SELECT 
  AVG(driver_ratings) AS avg_driver_rating,
  AVG(customer_rating) AS avg_customer_rating
FROM ncr_ride_bookings
WHERE booking_status = 'Completed';







