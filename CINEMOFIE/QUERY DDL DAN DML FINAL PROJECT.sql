CREATE DATABASE CineMofie
go
USE CineMofie
go

DROP DATABASE CineMofie

CREATE TABLE MsCustomer (
CustomerID CHAR(5) PRIMARY KEY CHECK(CustomerID LIKE 'CU[0-9][0-9][0-9]'),
CustomerName VARCHAR(50) NOT NULL,
CustomerGender VARCHAR(10) NOT NULL,
CustomerDOB DATE NOT NULL
)


CREATE TABLE MsStaff (
StaffID CHAR(5) PRIMARY KEY,
StaffName VARCHAR(100) NOT NULL,
StaffAddress VARCHAR(255) NOT NULL,
StaffGender VARCHAR(50) CHECK (StaffGender IN ('Male', 'Female')),
StaffDOB DATE CHECK (YEAR(StaffDOB) < 2007) NOT NULL
)
	

CREATE TABLE MsFood(
FoodID CHAR(5) PRIMARY KEY CHECK(FoodID LIKE 'FO[0-9][0-9][0-9]'),
FoodName VARCHAR(255),
FoodCategory VARCHAR(255) NOT NULL CHECK (FoodCategory IN ('Pasta', 'Salad', 'Sandwich', 'Snack', 'Fried')),
FoodPrice INT NOT NULL
)

CREATE TABLE MsDrink(
DrinkID CHAR(5) PRIMARY KEY CHECK(DrinkID LIKE 'DR[0-9][0-9][0-9]'),
DrinkName VARCHAR(255) NOT NULL,
DrinkCategory VARCHAR(255) NOT NULL CHECK (DrinkCategory IN ('Soft Drink', 'Tea', 'Coffee', 'Milk', 'Herbal')),
DrinkPrice INT NOT NULL
)

CREATE TABLE MsMovie(
MovieID CHAR(5) PRIMARY KEY CHECK (MovieID LIKE 'MO[0-9][0-9][0-9]'),
MovieName VARCHAR(255) NOT NULL,
MovieCategory varchar(255) NOT NULL CHECK (MovieCategory IN('U', 'PG', 'PG-13', 'R',  'NC-17')),
MovieDuration INT NOT NULL,
MovieRating INT CHECK (MovieRating BETWEEN 1 AND 5 ),
MoviePrice INT NOT NULL
)

CREATE TABLE MsSupplier(
SupplierID CHAR(5) PRIMARY KEY CHECK(SupplierID LIKE 'SU[0-9][0-9][0-9]'),
SupplierName VARCHAR(100) NOT NULL,
SupplierAddress VARCHAR(255) NOT NULL,
)

CREATE TABLE PurchaseHeader(
PurchaseID CHAR(5) PRIMARY KEY CHECK(PurchaseID LIKE 'PU[0-9][0-9][0-9]'),
StaffID CHAR(5) FOREIGN KEY REFERENCES MsStaff(StaffID) on update cascade on delete cascade,
SupplierID CHAR(5) FOREIGN KEY REFERENCES MsSupplier(SupplierID) on update cascade on delete cascade,
PurchaseDate DATE NOT NULL
)

CREATE TABLE TransactionHeader(
TransactionID CHAR(5) PRIMARY KEY CHECK (TransactionID LIKE 'TR[0-9][0-9][0-9]'),
StaffID CHAR(5),
CustomerID CHAR(5),
TransactionDate DATE NOT NULL,
FOREIGN KEY (StaffID) REFERENCES MsStaff(StaffID) on update cascade on delete cascade,
FOREIGN KEY (CustomerID) REFERENCES MsCustomer(CustomerID) on update cascade on delete cascade
)

CREATE TABLE TransactionDetail(
TransactionID CHAR(5) FOREIGN KEY REFERENCES TransactionHeader(TransactionID) on update cascade on delete cascade,
MovieID CHAR(5) FOREIGN KEY REFERENCES MsMovie(MovieID) on update cascade on delete cascade,
FoodID CHAR(5) FOREIGN KEY REFERENCES MsFood(FoodID) on update cascade on delete cascade,
DrinkID CHAR(5) FOREIGN KEY REFERENCES MsDrink(DrinkID) on update cascade on delete cascade,
TicketQuantity INT CHECK (TicketQuantity >= 0)NOT NULL,
FoodQuantity INT CHECK (FoodQuantity >= 0)NOT NULL,
DrinkQuantity INT CHECK (DrinkQuantity >= 0) NOT NULL,
PRIMARY KEY (TransactionID, MovieID, FoodID, DrinkID)
)

CREATE TABLE PurchaseDetail (
PurchaseID CHAR(5) REFERENCES PurchaseHeader(PurchaseID) on update cascade on delete cascade,
FoodID CHAR(5) FOREIGN KEY REFERENCES MsFood(FoodID) on update cascade on delete cascade,
DrinkID CHAR(5) FOREIGN KEY REFERENCES MsDrink(DrinkID) on update cascade on delete cascade,
FoodQuantity INT NOT NULL,
DrinkQuantity INT NOT NULL,
PRIMARY KEY (PurchaseID, FoodId, DrinkID)
	)

INSERT INTO MsCustomer(CustomerID, CustomerName, CustomerGender, CustomerDOB)
VALUES
('CU001', 'Rani Dewi', 'Female', '1989-06-23'),
('CU002', 'Putri Melati', 'Female', '1999-03-21'),
('CU003', 'Rudi Susilo', 'Male', '1959-03-12'),
('CU004', 'Mega Nurhadi', 'Male', '1998-03-17'),
('CU005', 'Mega Nurhadi', 'Male', '1998-03-17'),
('CU006', 'Nina Wijaya', 'Male', '1965-12-12'),
('CU007', 'Dedi Santoso', 'Male', '1975-09-01'),
('CU008', 'Siti Rahayu', 'Female', '1965-01-10'),
('CU009', 'Ratna Sari', 'Female', '1975-02-01'),
('CU010', 'Ratna Sari', 'Female', '1975-02-01')

INSERT INTO MsStaff(StaffID, StaffName, StaffAddress, StaffGender, StaffDOB)
VALUES
('ST001', 'Dian Surya', 'Jl. Pahlawan No. 12', 'Male', '1980-05-21'),
('ST002', 'Ratna Dewi', 'Jl. Mawar No. 5', 'Female', '1976-10-15'),
('ST003', 'Budi Pratama', 'Jl. Anggrek No. 7', 'Male', '1979-12-03'),
('ST004', 'Siti Nurhayati', 'Jl. Kenanga No. 9', 'Female', '1985-03-27'),
('ST005', 'Ahmad Fauzi', 'Jl. Cempaka No. 18', 'Male', '1974-07-08'),
('ST006', 'Anita Susanti', 'Jl. Dahlia No. 23', 'Female', '1983-09-11'),
('ST007', 'Eko Riyanto', 'Jl. Melati No. 4', 'Male', '1982-11-30'),
('ST008', 'Fitriani Wijaya', 'Jl. Seroja No. 15', 'Female', '1978-06-25'),
('ST009', 'Harianto Saputra', 'Jl. Teratai No. 6', 'Male', '1987-04-17'),
('ST010', 'Yuni Setiawan', 'Jl. Bunga No. 20', 'Female', '1973-08-05')

INSERT INTO MsFood(FoodID, FoodName, FoodCategory, FoodPrice)
VALUES
('FO001', 'Mie Goreng', 'Fried', 15000),
('FO002', 'Nasi Goreng', 'Fried', 20000),
('FO003', 'Lemper', 'Snack', 10000),
('FO004', 'Keripik Singkong', 'Snack', 5000),
('FO005', 'Sate Ayam', 'Snack', 15000),
('FO006', 'Makaroni', 'Pasta', 25000),
('FO007', 'Gado-Gado', 'Salad', 20000),
('FO008', 'Nasi Goreng Seafood', 'Fried', 25000),
('FO009', 'Martabak Telur', 'Snack', 20000),
('FO010', 'Bakmi Goreng', 'Pasta', 18000),
('FO011', 'Roti Ayam', 'Sandwich', 15000),
('FO012', 'Roti Sapi', 'Sandwich', 20000),
('FO013', 'Roti Vegetarian', 'Sandwich', 10000),
('FO014', 'Roti Tuna', 'Sandwich', 12000),
('FO015', 'Roti Telur', 'Sandwich', 18000);

INSERT INTO MsDrink(DrinkID, DrinkName, DrinkCategory, DrinkPrice)
VALUES
('DR001', 'Es Teh Manis', 'Tea', 5000),
('DR002', 'Kopi Tubruk', 'Coffee', 7000),
('DR003', 'Fanta', 'Soft Drink', 10000),
('DR004', 'Teh Tarik', 'Tea', 8000),
('DR005', 'Kopi Susu', 'Coffee', 12000),
('DR006', 'CocaCola', 'Soft Drink', 15000),
('DR007', 'Susu Jahe', 'Milk', 6000),
('DR008', 'Teh Poci', 'Tea', 9000),
('DR009', 'Kopi Hitam', 'Coffee', 10000),
('DR010', 'Bandrek', 'Herbal', 8000);

INSERT INTO MsMovie(MovieID, MovieName, MovieCategory, MovieDuration, MovieRating, MoviePrice)
VALUES
('MO001', 'The Lion King', 'U', 118, 5, 12000),
('MO002', 'Toy Story', 'U', 81, 4, 11000),
('MO003', 'Harry Potter and the Philosopher', 'PG', 152, 4, 15000),
('MO004', 'Jurassic Park', 'PG-13', 127, 3, 14000),
('MO005', 'Inception', 'PG-13', 148, 5, 16000),
('MO006', 'The Dark Knight', 'PG-13', 152, 5, 17000),
('MO007', 'The Shawshank Redemption', 'R', 142, 5, 18000),
('MO008', 'Pulp Fiction', 'R', 154, 4, 19000),
('MO009', 'The Godfather', 'R', 175, 5, 20000),
('MO010', 'A Clockwork Orange', 'NC-17', 136, 3, 21000);


INSERT INTO MsSupplier(SupplierID, SupplierName, SupplierAddress)
VALUES
('SU001', 'PT Sinar Makmur', 'Jl. Jendral Sudirman No. 123'),
('SU002', 'CV Sentosa Jaya', 'Jl. Pangeran Antasari No. 45'),
('SU003', 'UD Budi Mulia', 'Jl. Cikini Raya No. 67'),
('SU004', 'PT Maju Jaya Abadi', 'Jl. Gatot Subroto No. 89'),
('SU005', 'CV Berkah Sejahtera', 'Jl. Diponegoro No. 101'),
('SU006', 'PT Cahaya Indah', 'Jl. K.H. Hasyim Ashari No. 12'),
('SU007', 'UD Jaya Baru', 'Jl. Kebon Sirih No. 78'),
('SU008', 'CV Surya Maju', 'Jl. Cengkeh No. 34'),
('SU009', 'PT Baru Jaya Lestari', 'Jl. Mangga Dua Raya No. 56'),
('SU010', 'PT Mutiara Sejahtera', 'Jl. Asia Afrika No. 23')

INSERT INTO PurchaseHeader(PurchaseID, StaffID, SupplierID, PurchaseDate)
VALUES
('PU001', 'ST001', 'SU001', '2011-03-15'),
('PU002', 'ST002', 'SU002', '2012-05-20'),
('PU003', 'ST003', 'SU003', '2013-07-10'),
('PU004', 'ST004', 'SU004', '2014-09-25'),
('PU005', 'ST005', 'SU005', '2015-11-12'),
('PU006', 'ST006', 'SU006', '2016-02-28'),
('PU007', 'ST007', 'SU007', '2017-04-17'),
('PU008', 'ST008', 'SU008', '2018-06-30'),
('PU009', 'ST009', 'SU009', '2019-08-22'),
('PU010', 'ST010', 'SU010', '2020-10-05'),
('PU011', 'ST008', 'SU001', '2021-01-15'),
('PU012', 'ST008', 'SU006', '2022-03-20'),
('PU013', 'ST006', 'SU001', '2023-05-10'),
('PU014', 'ST002', 'SU001', '2024-07-25'),
('PU015', 'ST005', 'SU003', '2020-09-12'),
('PU016', 'ST003', 'SU004', '2019-01-05'),
('PU017', 'ST009', 'SU007', '2017-04-15'),
('PU018', 'ST005', 'SU003', '2019-06-25'),
('PU019', 'ST001', 'SU009', '2017-08-30'),
('PU020', 'ST007', 'SU010', '2017-10-10'),
('PU021', 'ST002', 'SU002', '2017-12-20'),
('PU022', 'ST004', 'SU008', '2019-02-28'),
('PU023', 'ST006', 'SU005', '2019-04-05'),
('PU024', 'ST010', 'SU006', '2017-06-15'),
('PU025', 'ST008', 'SU001', '2019-09-20');

INSERT INTO PurchaseDetail(PurchaseID, FoodID, DrinkID, FoodQuantity, DrinkQuantity)
VALUES
('PU007', 'FO011', 'DR005', 3, 2),
('PU012', 'FO006', 'DR009', 5, 4),
('PU004', 'FO002', 'DR003', 2, 2),
('PU008', 'FO010', 'DR007', 4, 2),
('PU002', 'FO005', 'DR002', 3, 4),
('PU001', 'FO004', 'DR010', 4, 3),
('PU014', 'FO012', 'DR001', 2, 5),
('PU006', 'FO001', 'DR006', 5, 4),
('PU015', 'FO007', 'DR008', 3, 2),
('PU013', 'FO003', 'DR004', 4, 3),
('PU010', 'FO013', 'DR010', 2, 4),
('PU009', 'FO005', 'DR009', 5, 2),
('PU003', 'FO006', 'DR002', 3, 5),
('PU005', 'FO002', 'DR007', 4, 3),
('PU011', 'FO010', 'DR001', 2, 4),
('PU007', 'FO014', 'DR008', 3, 5),
('PU001', 'FO009', 'DR005', 4, 3),
('PU002', 'FO005', 'DR006', 5, 2),
('PU003', 'FO007', 'DR001', 3, 4),
('PU004', 'FO015', 'DR009', 2, 5),
('PU005', 'FO010', 'DR002', 4, 3),
('PU006', 'FO003', 'DR007', 5, 2),
('PU008', 'FO008', 'DR010', 3, 1),
('PU009', 'FO006', 'DR004', 2, 5),
('PU010', 'FO001', 'DR003', 4, 3),
('PU001', 'FO011', 'DR005', 3, 2),
('PU002', 'FO006', 'DR009', 2, 4),
('PU003', 'FO002', 'DR003', 2, 2),
('PU004', 'FO010', 'DR007', 4, 2),
('PU005', 'FO005', 'DR002', 3, 4),
('PU006', 'FO004', 'DR010', 4, 3),
('PU007', 'FO012', 'DR001', 2, 5),
('PU008', 'FO001', 'DR006', 3, 4),
('PU009', 'FO007', 'DR008', 3, 2),
('PU010', 'FO003', 'DR004', 4, 3);



INSERT INTO TransactionHeader(TransactionID, StaffID, CustomerID, TransactionDate)
VALUES
('TR001', 'ST003', 'CU006', '2017-04-17'),
('TR002', 'ST004', 'CU001', '2018-06-30'),
('TR003', 'ST009', 'CU008', '2019-08-22'),
('TR004', 'ST002', 'CU002', '2020-10-05'),
('TR005', 'ST008', 'CU003', '2021-01-15'),
('TR006', 'ST007', 'CU007', '2015-11-12'),
('TR007', 'ST005', 'CU005', '2016-02-28'),
('TR008', 'ST001', 'CU009', '2013-07-10'),
('TR009', 'ST006', 'CU004', '2014-09-25'),
('TR010', 'ST010', 'CU010', '2022-03-20'),
('TR011', 'ST002', 'CU006', '2023-05-10'),
('TR012', 'ST007', 'CU003', '2011-03-15'),
('TR013', 'ST004', 'CU008', '2012-05-20'),
('TR014', 'ST009', 'CU005', '2015-09-12'),
('TR015', 'ST008', 'CU001', '2016-07-25'),
('TR016', 'ST001', 'CU001', '2024-07-25'),
('TR017', 'ST003', 'CU004', '2024-07-25'),
('TR018', 'ST005', 'CU002', '2024-07-25'),
('TR019', 'ST006', 'CU002', '2023-09-20'),
('TR020', 'ST007', 'CU003', '2024-10-25'),
('TR021', 'ST008', 'CU004', '2025-11-30'),
('TR022', 'ST009', 'CU005', '2026-12-05'),
('TR023', 'ST010', 'CU006', '2027-01-10')

INSERT INTO TransactionDetail(TransactionID, MovieID, FoodID, DrinkID, TicketQuantity, FoodQuantity, DrinkQuantity)
VALUES
('TR003', 'MO008', 'FO007', 'DR001', 4, 3, 2),
('TR009', 'MO004', 'FO005', 'DR006', 5, 4, 3),
('TR016', 'MO010', 'FO003', 'DR004', 3, 2, 4),
('TR012', 'MO006', 'FO010', 'DR009', 2, 5, 4),
('TR001', 'MO007', 'FO002', 'DR007', 3, 4, 2),
('TR014', 'MO003', 'FO009', 'DR005', 4, 3, 5),
('TR006', 'MO001', 'FO004', 'DR010', 5, 2, 3),
('TR015', 'MO005', 'FO008', 'DR003', 2, 4, 5),
('TR008', 'MO009', 'FO006', 'DR002', 3, 5, 4),
('TR013', 'MO002', 'FO001', 'DR008', 4, 3, 2),
('TR012', 'MO007', 'FO005', 'DR006', 5, 4, 3),
('TR010', 'MO008', 'FO004', 'DR009', 3, 2, 4),
('TR005', 'MO004', 'FO007', 'DR001', 2, 4, 3),
('TR007', 'MO003', 'FO010', 'DR005', 4, 3, 2),
('TR002', 'MO006', 'FO002', 'DR007', 3, 5, 4),
('TR013', 'MO001', 'FO009', 'DR004', 5, 2, 3),
('TR001', 'MO005', 'FO003', 'DR010', 2, 4, 5),
('TR014', 'MO010', 'FO008', 'DR002', 3, 5, 4),
('TR003', 'MO008', 'FO001', 'DR006', 4, 2, 3),
('TR012', 'MO007', 'FO004', 'DR009', 5, 3, 4),
('TR011', 'MO006', 'FO006', 'DR003', 3, 4, 5),
('TR007', 'MO002', 'FO007', 'DR005', 2, 3, 4),
('TR009', 'MO009', 'FO005', 'DR001', 4, 5, 2),
('TR005', 'MO003', 'FO010', 'DR007', 3, 2, 5),
('TR006', 'MO005', 'FO002', 'DR008', 5, 3, 4),
('TR019', 'MO007', 'FO001', 'DR007', 5, 4, 3),
('TR020', 'MO008', 'FO002', 'DR002', 3, 2, 4),
('TR021', 'MO009', 'FO004', 'DR008', 2, 5, 4),
('TR022', 'MO010', 'FO005', 'DR001', 3, 4, 2),
('TR023', 'MO001', 'FO003', 'DR006', 4, 3, 2);