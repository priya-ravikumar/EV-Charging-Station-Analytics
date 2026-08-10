USE EVChargingDB;
GO
CREATE TABLE ChargingStations
(
    StationID INT PRIMARY KEY,
    StationName VARCHAR(100),
    City VARCHAR(50),
    StateName VARCHAR(50),
    TotalPorts INT
);
CREATE TABLE Customers
(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Gender VARCHAR(20),
    Age INT,
    City VARCHAR(50)
);
CREATE TABLE Vehicles
(
    VehicleID INT PRIMARY KEY,
    CustomerID INT,
    VehicleBrand VARCHAR(50),
    VehicleModel VARCHAR(50),
    VehicleType VARCHAR(30),
    FOREIGN KEY(CustomerID)
    REFERENCES Customers(CustomerID)
);
CREATE TABLE ChargingSessions
(
    SessionID INT PRIMARY KEY,
    VehicleID INT,
    StationID INT,
    ChargeDate DATE,
    EnergyConsumed DECIMAL(8,2),
    ChargingDuration INT,
    AmountPaid DECIMAL(10,2),

    FOREIGN KEY(VehicleID)
    REFERENCES Vehicles(VehicleID),

    FOREIGN KEY(StationID)
    REFERENCES ChargingStations(StationID)
);
CREATE TABLE Payments
(
    PaymentID INT PRIMARY KEY,
    SessionID INT,
    PaymentMethod VARCHAR(30),
    PaymentStatus VARCHAR(20),

    FOREIGN KEY(SessionID)
    REFERENCES ChargingSessions(SessionID)
);
INSERT INTO ChargingStations VALUES
(1,'Tata Power Chennai','Chennai','Tamil Nadu',10),
(2,'Ather Hub Bangalore','Bangalore','Karnataka',8),
(3,'ChargeZone Hyderabad','Hyderabad','Telangana',12),
(4,'Zeon Coimbatore','Coimbatore','Tamil Nadu',6),
(5,'Statiq Pune','Pune','Maharashtra',9);
INSERT INTO Customers VALUES
(101,'Priya','Female',22,'Chennai'),
(102,'Arun','Male',28,'Bangalore'),
(103,'Karthik','Male',30,'Coimbatore'),
(104,'Divya','Female',26,'Hyderabad'),
(105,'Rahul','Male',35,'Pune');
INSERT INTO Vehicles VALUES
(201,101,'Tata','Nexon EV','Car'),
(202,102,'Ather','450X','Scooter'),
(203,103,'MG','ZS EV','Car'),
(204,104,'BYD','Atto 3','Car'),
(205,105,'Ola','S1 Pro','Scooter');
INSERT INTO ChargingSessions VALUES
(301,201,1,'2026-07-01',28.5,45,560),
(302,202,2,'2026-07-02',12.3,30,245),
(303,203,3,'2026-07-03',35.8,60,720),
(304,204,4,'2026-07-04',26.7,42,535),
(305,205,5,'2026-07-05',10.4,25,208);
INSERT INTO Payments VALUES
(401,301,'UPI','Success'),
(402,302,'Credit Card','Success'),
(403,303,'UPI','Success'),
(404,304,'Debit Card','Success'),
(405,305,'Cash','Success');
SELECT * FROM ChargingStations;

SELECT * FROM Customers;

SELECT * FROM Vehicles;

SELECT * FROM ChargingSessions;

SELECT * FROM Payments;
 

