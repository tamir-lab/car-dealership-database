CREATE DATABASE car_dealership;
USE car_dealership;

CREATE TABLE dealerships (
dealership_id int auto_increment not null primary key,
`name` varchar(50) not null,
address varchar(50) not null,
phone varchar(12) not null);


CREATE TABLE inventory (
dealership_id int not null ,
VIN varchar(17) not null primary key,
foreign key (dealership_id) references dealerships(dealership_id),
foreign key (vin) references vehicles(vin));

CREATE TABLE vehicles (
VIN varchar(17) not null primary key,
make varchar(50) not null,
model varchar(50) not null,
year int not null,
SOLD boolean not null,
color varchar(50) not null,
vehicleType varchar (50) not null,
odometer int not null,
price double not null);

CREATE TABLE sales_contracts (
contract_id int not null primary key auto_increment,
VIN varchar(17) not null,
sale_date date not null,
price decimal(10,2) not null,
foreign key (vin) references vehicles(vin));

CREATE TABLE lease_contracts (
contract_id int primary key not null auto_increment,
vin varchar(17) not null,
lease_start date not null,
lease_end date not null,
monthly_paymnet decimal(10,2) not null,
foreign key (vin) references vehicles(vin));

INSERT INTO dealerships (name, address, phone) VALUES
('AutoHub Motors', '101 Main St', '555-111-0001'),
('Premier Cars', '202 Oak Ave', '555-111-0002'),
('Cityline Autos', '303 Pine Rd', '555-111-0003'),
('Velocity Motors', '404 Maple Dr', '555-111-0004'),
('DreamRide Autos', '505 Elm St', '555-111-0005'),
('Nova Motors', '606 Cedar Ln', '555-111-0006'),
('Metro Auto Center', '707 Birch Ave', '555-111-0007'),
('Fusion Auto Mall', '808 Aspen Way', '555-111-0008'),
('Sunset Cars', '909 Grove St', '555-111-0009'),
('Highline Auto', '111 Valley Rd', '555-111-0010'),
('Epic Auto Sales', '222 Ridge Ave', '555-111-0011'),
('TriState Auto', '333 River Rd', '555-111-0012'),
('Platinum Motors', '444 Hill St', '555-111-0013'),
('NorthStar Autos', '555 Forest Dr', '555-111-0014'),
('DriveTime Center', '666 Park Rd', '555-111-0015'),
('Autowave', '777 Cherry St', '555-111-0016'),
('CarNation', '888 Willow Ave', '555-111-0017'),
('Peak Performance Auto', '999 Meadow Dr', '555-111-0018'),
('Silverline Motors', '121 Spring Rd', '555-111-0019'),
('OpenRoad Auto', '232 Sunset Blvd', '555-111-0020'),
('Signature Autos', '343 Sunrise Ave', '555-111-0021'),
('Urban Motors', '454 Green St', '555-111-0022'),
('AutoWorld', '565 Harbor Rd', '555-111-0023'),
('TopGear Motors', '676 Lakeside Dr', '555-111-0024'),
('RapidRide Autos', '787 Highland Ave', '555-111-0025');

INSERT INTO vehicles VALUES
('1A4A1A1A1A1A00001','Toyota','Camry',2019,1,'Silver','Sedan',42000,18500),
('1A4A1A1A1A1A00002','Honda','Civic',2020,0,'Black','Sedan',31000,20000),
('1A4A1A1A1A1A00003','Ford','F-150',2021,1,'Blue','Truck',15000,42000),
('1A4A1A1A1A1A00004','Chevrolet','Malibu',2018,0,'Red','Sedan',58000,15000),
('1A4A1A1A1A1A00005','Nissan','Altima',2022,1,'White','Sedan',8000,24000),
('1A4A1A1A1A1A00006','Jeep','Wrangler',2020,0,'Green','SUV',25000,38000),
('1A4A1A1A1A1A00007','BMW','X5',2019,1,'Black','SUV',46000,52000),
('1A4A1A1A1A1A00008','Mercedes','C300',2021,0,'Silver','Sedan',12000,45000),
('1A4A1A1A1A1A00009','Kia','Soul',2017,1,'Yellow','Hatchback',73000,12000),
('1A4A1A1A1A1A00010','Hyundai','Tucson',2020,0,'Blue','SUV',34000,26000),
('1A4A1A1A1A1A00011','Subaru','Outback',2021,1,'Gray','Wagon',16000,34000),
('1A4A1A1A1A1A00012','Tesla','Model 3',2022,0,'White','Sedan',5000,52000),
('1A4A1A1A1A1A00013','Toyota','RAV4',2018,1,'Silver','SUV',68000,22000),
('1A4A1A1A1A1A00014','Honda','Accord',2019,0,'Gray','Sedan',39000,21000),
('1A4A1A1A1A1A00015','Ford','Escape',2020,0,'Red','SUV',28000,25000),
('1A4A1A1A1A1A00016','Chevrolet','Tahoe',2021,1,'Black','SUV',22000,59000),
('1A4A1A1A1A1A00017','Nissan','Rogue',2019,0,'Blue','SUV',47000,20000),
('1A4A1A1A1A1A00018','Jeep','Cherokee',2018,1,'Red','SUV',65000,19000),
('1A4A1A1A1A1A00019','BMW','330i',2021,0,'White','Sedan',10000,48000),
('1A4A1A1A1A1A00020','Mercedes','GLA250',2020,0,'Silver','SUV',22000,41000),
('1A4A1A1A1A1A00021','Kia','Forte',2022,1,'Black','Sedan',7000,19500),
('1A4A1A1A1A1A00022','Hyundai','Elantra',2019,0,'Gray','Sedan',36000,17500),
('1A4A1A1A1A1A00023','Subaru','Forester',2020,0,'Green','SUV',29000,27000),
('1A4A1A1A1A1A00024','Tesla','Model Y',2022,1,'Blue','SUV',4000,62000),
('1A4A1A1A1A1A00025','Toyota','Corolla',2018,0,'White','Sedan',58000,15000);

INSERT INTO inventory VALUES
(1,'1A4A1A1A1A1A00001'),
(2,'1A4A1A1A1A1A00002'),
(3,'1A4A1A1A1A1A00003'),
(4,'1A4A1A1A1A1A00004'),
(5,'1A4A1A1A1A1A00005'),
(6,'1A4A1A1A1A1A00006'),
(7,'1A4A1A1A1A1A00007'),
(8,'1A4A1A1A1A1A00008'),
(9,'1A4A1A1A1A1A00009'),
(10,'1A4A1A1A1A1A00010'),
(11,'1A4A1A1A1A1A00011'),
(12,'1A4A1A1A1A1A00012'),
(13,'1A4A1A1A1A1A00013'),
(14,'1A4A1A1A1A1A00014'),
(15,'1A4A1A1A1A1A00015'),
(16,'1A4A1A1A1A1A00016'),
(17,'1A4A1A1A1A1A00017'),
(18,'1A4A1A1A1A1A00018'),
(19,'1A4A1A1A1A1A00019'),
(20,'1A4A1A1A1A1A00020'),
(21,'1A4A1A1A1A1A00021'),
(22,'1A4A1A1A1A1A00022'),
(23,'1A4A1A1A1A1A00023'),
(24,'1A4A1A1A1A1A00024'),
(25,'1A4A1A1A1A1A00025');

INSERT INTO sales_contracts (VIN, sale_date, price) VALUES
('1A4A1A1A1A1A00001','2024-01-15',18000),
('1A4A1A1A1A1A00003','2024-02-20',41000),
('1A4A1A1A1A1A00005','2024-03-05',23500),
('1A4A1A1A1A1A00007','2024-04-09',50000),
('1A4A1A1A1A1A00009','2024-01-30',11500),
('1A4A1A1A1A1A00011','2024-05-02',33000),
('1A4A1A1A1A1A00013','2024-03-17',21500),
('1A4A1A1A1A1A00016','2024-04-25',58000),
('1A4A1A1A1A1A00018','2024-02-11',18500),
('1A4A1A1A1A1A00021','2024-06-12',19000),
('1A4A1A1A1A1A00024','2024-07-01',61500),
('1A4A1A1A1A1A00003','2024-07-15',42000);  

INSERT INTO lease_contracts (vin, lease_start, lease_end, monthly_paymnet) VALUES
('1A4A1A1A1A1A00002','2024-01-01','2027-01-01',320.00),
('1A4A1A1A1A1A00004','2024-03-01','2027-03-01',280.00),
('1A4A1A1A1A1A00006','2024-02-10','2027-02-10',410.00),
('1A4A1A1A1A1A00008','2024-04-20','2027-04-20',520.00),
('1A4A1A1A1A1A00010','2024-05-15','2027-05-15',360.00),
('1A4A1A1A1A1A00012','2024-06-01','2027-06-01',650.00),
('1A4A1A1A1A1A00014','2024-01-20','2027-01-20',300.00),
('1A4A1A1A1A1A00015','2024-07-10','2027-07-10',375.00),
('1A4A1A1A1A1A00017','2024-02-28','2027-02-28',310.00),
('1A4A1A1A1A1A00019','2024-03-05','2027-03-05',590.00),
('1A4A1A1A1A1A00020','2024-03-09','2027-03-09',560.00),
('1A4A1A1A1A1A00022','2024-04-13','2027-04-13',290.00),
('1A4A1A1A1A1A00023','2024-05-11','2027-05-11',340.00);
