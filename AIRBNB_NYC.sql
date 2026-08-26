--Id - A unique identifier for each Airbnb listing.
--Name - The name of the Airbnb listing.
--Host_id - A unique identifier for the Airbnb host.
--Host_name - The name of the Airbnb host.
--Neighbourhood_group - The borough of the Airbnb listing.
--Neighbourhood - The neighbourhood of the Airbnb listing.
--Latitude - The latitude of the Airbnb listing.
--Longitude - The longitude of the Airbnb listing.
--Room_type - The type of room available for rent (e.g. private room, entire home/apt, shared room).
--Price - The nightly price to rent the Airbnb listing.


--Basic Query: Select all columns for all records
SELECT * FROM airbnb_data;

--Filtering: Select records in a specific neighborhood group
SELECT * FROM airbnb_data
WHERE neighbourhood_group = 'Manhattan';

--Sorting: Find the top 10 hosts with the highest number of listings
SELECT Top 10 host_id, host_name, COUNT(id) AS num_listings
FROM airbnb_data
GROUP BY host_id, host_name
ORDER BY num_listings DESC

--Aggregation: Calculate the average price for each room type
SELECT room_type, AVG(price) AS avg_price
FROM airbnb_data
GROUP BY room_type;

--Conditional Aggregation: Find the average price for private rooms with a minimum nights requirement of less than 3
SELECT AVG(price) AS avg_price
FROM airbnb_data
WHERE room_type = 'Private room' AND minimum_nights < 3;


--Find neighborhoods with more than 100 listings
SELECT neighbourhood, COUNT(id) AS num_listings
FROM airbnb_data
GROUP BY neighbourhood
HAVING COUNT(id) > 100;

--private room with maximum and minimm fare
SELECT room_type, MIN(price) AS min_price,MAX(price) AS max_price
FROM airbnb_data
WHERE room_type = 'Private room'
GROUP BY room_type;

--Distribution of Room Types:
SELECT room_type, COUNT(*) AS num_listings
FROM airbnb_data
GROUP BY room_type;


--Neighbourhood with the Most Listings:
SELECT Top 1 neighbourhood, COUNT(*) AS num_listings
FROM airbnb_data
GROUP BY neighbourhood
ORDER BY num_listings DESC

--Find hosts with the highest number of listings:
SELECT host_id, host_name, COUNT(id) AS num_listings
FROM airbnb_data
GROUP BY host_id, host_name
HAVING COUNT(id) = (SELECT MAX(listing_count) 
FROM (SELECT host_id, COUNT(id) AS listing_count 
FROM airbnb_data 
GROUP BY host_id) AS host_listings);

--List hosts with more than 10 reviews and a listing count greater than the average listing count:
SELECT host_id, host_name, COUNT(id) AS listing_count
FROM airbnb_data
GROUP BY host_id, host_name
HAVING COUNT(id) > (SELECT AVG(listing_count) 
FROM (SELECT host_id, COUNT(id) AS listing_count 
FROM airbnb_data 
GROUP BY host_id) AS host_listings)
         AND COUNT(id) > 10;







