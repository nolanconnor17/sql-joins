-- 1. Join owners and vehicles so all records appear
SELECT *
FROM owners
FULL OUTER JOIN vehicles
  ON owners.id = vehicles.owner_id;


-- 2. Count the number of vehicles for each owner
SELECT
  owners.first_name,
  owners.last_name,
  COUNT(vehicles.id) AS count
FROM owners
JOIN vehicles
  ON owners.id = vehicles.owner_id
GROUP BY owners.first_name, owners.last_name
ORDER BY owners.first_name ASC;


-- 3. Count vehicles and show average price (as an integer)
--    Only owners with more than one vehicle and avg price > 10000
SELECT
  owners.first_name,
  owners.last_name,
  ROUND(AVG(vehicles.price)) AS average_price,
  COUNT(vehicles.id) AS count
FROM owners
JOIN vehicles
  ON owners.id = vehicles.owner_id
GROUP BY owners.first_name, owners.last_name
HAVING COUNT(vehicles.id) > 1
   AND AVG(vehicles.price) > 10000
ORDER BY owners.first_name DESC;
