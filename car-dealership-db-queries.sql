-- 1
SELECT *
FROM dealerships;

-- 2
SELECT *
FROM vehicles v
JOIN inventory i ON v.vin = i.vin
WHERE i.dealership_id = 2;

-- 3 
SELECT *
FROM vehicles 
WHERE vin = "1A4A1A1A1A1A00002";

-- 4
SELECT d.dealership_id, d.`name`, d.address, d.phone
FROM dealerships d
JOIN inventory i ON d.dealership_id = i.dealership_id 
JOIN vehicles v ON i.vin = v.vin
WHERE v.vin = "1A4A1A1A1A1A00002";

-- 5
SELECT d.dealership_id,d.`name`,d.address, d.phone
FROM dealerships d
JOIN inventory i ON d.dealership_id = i.dealership_id
JOIN vehicles v ON v.vin = i.vin
WHERE v.vehicleType = "sedan"  
;

-- 6
SELECT sc.contract_id, sc.VIN, sc.sale_date, sc.price
FROM sales_contracts sc
JOIN inventory i ON sc.vin = i.vin
JOIN dealerships d ON i.dealership_id = d.dealership_id
WHERE sc.sale_date >= "2024-03-05" and sc.sale_date <= "2024-06-12";