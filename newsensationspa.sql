-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 17, 2025 at 01:06 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `newsensationspa`
--

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `BookingId` int(11) NOT NULL,
  `Custid` int(11) NOT NULL,
  `CusFirstName` varchar(255) NOT NULL,
  `CusLastName` varchar(255) NOT NULL,
  `BookDate` varchar(255) DEFAULT NULL,
  `BookTime` varchar(255) DEFAULT NULL,
  `TimeType` varchar(255) DEFAULT NULL,
  `ServiceType` varchar(255) DEFAULT NULL,
  `ServiceName` varchar(255) DEFAULT NULL,
  `PackageName` varchar(255) DEFAULT NULL,
  `Cost` double DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `Staffid` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`BookingId`, `Custid`, `CusFirstName`, `CusLastName`, `BookDate`, `BookTime`, `TimeType`, `ServiceType`, `ServiceName`, `PackageName`, `Cost`, `email`, `Staffid`) VALUES
(4, 11, 'Llorn', 'Barham', '2024-11-07', '09:30:00', 'AM', 'Body Therapy', 'Full Body Detox', NULL, 90, 'lbarham@gmail.com', 1),
(9, 11, 'Llorn', 'Barham', '2024-11-10', '09:15:00', 'AM', 'Select service type', 'Select service name', 'Swedish Couple', 450, 'lbarham@gmail.com', 1),
(11, 11, 'Llorn', 'Barham', '2024-11-18', '09:45:00', 'AM', 'Body Therapy', 'Peppermint Sea Twist', 'Swedish Couple', 570, 'lbarham@gmail.com', 1),
(12, 13, 'Abby', 'Lloyd', '2024-11-18', '12:00:00', 'PM', 'Waxing', 'Bikini Wax', 'Hot Stones for Two', 600, 'abby@gmail.com', 3),
(14, 11, 'Llorn', 'Barham', '2025-11-09', '9:00', 'AM', 'Skin Care', 'New Sensation Signature Glow', 'Swedish Couple', 540, 'lbarham@gmail.com', 3),
(15, 11, 'Llorn', 'Barham', '2025-11-09', '9:00', 'AM', 'Body Therapy', 'Full Body Detox', 'Swedish Couple', 540, 'lbarham@gmail.com', 3),
(16, 11, 'Llorn', 'Barham', '2025-11-09', '9:00', 'AM', 'Skin Care', 'Tropical Fruit Glow Facial', 'Select package', 90, 'lbarham@gmail.com', 2);

-- --------------------------------------------------------

--
-- Table structure for table `cusemail`
--

CREATE TABLE `cusemail` (
  `EmailId` int(11) NOT NULL,
  `Cusemail` varchar(255) DEFAULT NULL,
  `IsPrimary` bit(1) DEFAULT NULL,
  `CusId` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `cusemail`
--

INSERT INTO `cusemail` (`EmailId`, `Cusemail`, `IsPrimary`, `CusId`) VALUES
(1, 'pamduke@gmail.com', b'1', 15);

-- --------------------------------------------------------

--
-- Table structure for table `cusphone`
--

CREATE TABLE `cusphone` (
  `ID` int(11) NOT NULL,
  `CustomeriD` int(11) NOT NULL,
  `CusPhoneNumber` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cusphone`
--

INSERT INTO `cusphone` (`ID`, `CustomeriD`, `CusPhoneNumber`) VALUES
(4, 11, '1876-378-9090'),
(5, 11, '1876-098-2820'),
(6, 11, '1876098009'),
(7, 13, '18760902838'),
(8, 11, '8765456099'),
(9, 11, '8765456099'),
(10, 11, '8765456099');

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `CustomerID` int(11) NOT NULL,
  `FirstName` varchar(255) NOT NULL,
  `LastName` varchar(255) NOT NULL,
  `DateofBirth` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`CustomerID`, `FirstName`, `LastName`, `DateofBirth`, `email`, `password`) VALUES
(11, 'LLorn', 'Barham', '1990-11-26', 'lbarham@gmail.com', 'paranoia'),
(13, 'Abby', 'LLoyd', '2005-09-09', 'abby@gmail.com', 'iamabby9'),
(14, 'Jessica', 'Minott', '2002-11-26', 'jessica@gmail.com', 'stickup89'),
(15, 'Pam', 'Duke', '2025-11-09', 'pamduke@gmail.com', 'manhatten');

-- --------------------------------------------------------

--
-- Table structure for table `customeremail`
--

CREATE TABLE `customeremail` (
  `CusId` int(11) NOT NULL,
  `CusEmail` varchar(255) NOT NULL,
  `ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `packages`
--

CREATE TABLE `packages` (
  `PckgID` varchar(255) NOT NULL,
  `StaffNo` int(11) NOT NULL,
  `PackageName` varchar(255) NOT NULL,
  `PackageType` varchar(255) NOT NULL,
  `PackageDescription` varchar(255) NOT NULL,
  `IncludedService` varchar(255) NOT NULL COMMENT 'additional services that comes with the package',
  `PackageCost` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `packages`
--

INSERT INTO `packages` (`PckgID`, `StaffNo`, `PackageName`, `PackageType`, `PackageDescription`, `IncludedService`, `PackageCost`) VALUES
('1101', 3, 'Hot Stones for Two', 'Couple', 'Experience the heat like never before', 'facial, pore cleanser, hot stones, manicure, pedicure, mud bath, deep tissue massage', '550'),
('2000', 5, 'Queen B', 'Single', 'We don\'t do princess treatment at new sensations, we give you queen treatment. Customizable', 'scalp massage, exfoliating pore cleansing facial, foot detox, eyebrow trim, standard nail care, arm and leg wax', '350'),
('2001', 2, 'All about me', 'Single', 'Customizable to order, get any additional 5 services you want for half of the total cost. Half of if your a mom. Comes with 5 standard services.', 'exfoliating pore cleansing facial, foot detox, eyebrow trim, standard nail care, bikini wax', '300');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `ServiceID` varchar(255) NOT NULL,
  `ServiceType` varchar(255) NOT NULL COMMENT 'general categorization',
  `ServiceName` varchar(255) NOT NULL COMMENT 'extension of the service type: Therapies: body detox',
  `StaffIdNo` int(11) NOT NULL,
  `Description` varchar(255) NOT NULL,
  `Cost` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`ServiceID`, `ServiceType`, `ServiceName`, `StaffIdNo`, `Description`, `Cost`) VALUES
('1018', 'Body Therapy', 'Full Body Detox', 1, 'foot soak, steam bath, hydration for 30 min', '90'),
('1019', 'Body Therapy', 'Peppermint Sea Twist', 2, '1-hour body therapy session using peppermint-scented oils and seaweed.', '120'),
('2010', 'Skin Care', 'Tropical Fruit Glow Facial', 2, '1-hour facial using any tropical face mask', '90'),
('2011', 'Skin Care', 'New Sensation Signature Glow', 1, 'Standard facial for 60 minutes', '90'),
('3010', 'Waxing', 'Bikini Wax', 3, 'Get you looking good in a bikini', '50'),
('3011', 'Waxing', 'Lip and Chin Wax', 2, 'Waxing of chin and lips', '20'),
('4010', 'Tinting', 'Lash and Brow Tinting', 5, 'Tint your eyebrows and lashes', '35'),
('4011', 'Tinting', 'Lash and Brow Tinting', 1, 'Tint your eyebrows and lashes', '35'),
('5010', 'Nail Care', 'Masculine Nail Care', 4, 'Manicure for 40 usd \r\nPedicure for 50 usd', '90'),
('5011', 'Nail Care', 'Anti-aging Hand Treatment', 5, 'we offer anti-aging treatment for as little as 50 usd', '50');

-- --------------------------------------------------------

--
-- Table structure for table `staff`
--

CREATE TABLE `staff` (
  `StaffId` int(11) NOT NULL,
  `FirstName` varchar(255) NOT NULL,
  `LastName` varchar(255) NOT NULL,
  `Specialization` varchar(255) NOT NULL,
  `Category` varchar(255) NOT NULL,
  `DateofBirth` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staff`
--

INSERT INTO `staff` (`StaffId`, `FirstName`, `LastName`, `Specialization`, `Category`, `DateofBirth`, `email`, `password`) VALUES
(1, 'Hannah', 'Montana', 'Body Therapy', 'Massuese ', '2000-10-10', 'hanna@gmail.com', 'testing'),
(2, 'Wayne', 'Marshall', 'Skin Care', 'Therapist', '1989-09-09', 'waynem@yahoo.com', 'myman'),
(3, 'Juliann', 'Bishop', 'Massuese', 'Waxing', '1970-06-06', 'jbisop@gmail.com', 'a8a8a8a8a'),
(4, 'Mariah', 'Carey', 'Nail Care', 'Therapist', '1950-10-11', 'mariah@gmail.com', 'hitthehighnote'),
(5, 'Mercedes', 'Benz', 'Tinting', 'Therapist', '1980-10-30', 'fleek@gmail.com', 'getyourfleekon'),
(6, 'Dejanae', 'Taylor', 'Admin', 'Admin ', '2005-08-23', 'deja@gmail.com', 'justtesting'),
(7, 'Debbie', 'Ryan', 'Owner', 'Owner', '2025-09-11', 'dryan@gmail.com', 'iamsosad'),
(8, 'Debora', 'Wilcot', 'Admin', 'Admin ', '2005-09-10', 'debbie@gmail.com', 'sososososos'),
(9, 'Kather', 'Bishop', 'Reception', 'Receptionist', '2025-09-09', 'danny@gmail.com', 'mimimimi');

-- --------------------------------------------------------

--
-- Table structure for table `staffemail`
--

CREATE TABLE `staffemail` (
  `SEId` int(11) NOT NULL,
  `stafIds` int(11) NOT NULL,
  `StaffEmail` varchar(255) NOT NULL,
  `IsPrimary` bit(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staffemail`
--

INSERT INTO `staffemail` (`SEId`, `stafIds`, `StaffEmail`, `IsPrimary`) VALUES
(1, 7, 'dryan@gmail.com', b'1'),
(2, 8, 'debbie@gmail.com', b'1'),
(3, 9, 'danny@gmail.com', b'1');

-- --------------------------------------------------------

--
-- Table structure for table `staffrequest`
--

CREATE TABLE `staffrequest` (
  `RequestId` int(11) NOT NULL,
  `StaffFirstName` varchar(255) NOT NULL,
  `StaffLastName` varchar(255) NOT NULL,
  `StaffId` int(11) NOT NULL,
  `StaffEmail` varchar(255) NOT NULL,
  `Request` varchar(255) NOT NULL,
  `RequestDate` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `staffrequest`
--

INSERT INTO `staffrequest` (`RequestId`, `StaffFirstName`, `StaffLastName`, `StaffId`, `StaffEmail`, `Request`, `RequestDate`) VALUES
(7, 'Hanna', 'Montanna', 1, 'hanna@gmail.com', 'test3', '2024-11-09'),
(8, 'Hanna', 'Montanna', 1, 'hanna@gmail.com', 'two weeks off', '2024-11-09');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`BookingId`),
  ADD KEY `fk_to_Custid` (`Custid`),
  ADD KEY `Staffid` (`Staffid`);

--
-- Indexes for table `cusemail`
--
ALTER TABLE `cusemail`
  ADD PRIMARY KEY (`EmailId`),
  ADD KEY `FKgdwdhq7ynxgykio15nqmtw76y` (`CusId`);

--
-- Indexes for table `cusphone`
--
ALTER TABLE `cusphone`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `fk_to_CustomeriD` (`CustomeriD`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`CustomerID`);

--
-- Indexes for table `customeremail`
--
ALTER TABLE `customeremail`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `fk_to_CusId` (`CusId`);

--
-- Indexes for table `packages`
--
ALTER TABLE `packages`
  ADD PRIMARY KEY (`PckgID`),
  ADD KEY `fk_to_StaffNo` (`StaffNo`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`ServiceID`),
  ADD KEY `fk_to_StaffIdNo` (`StaffIdNo`);

--
-- Indexes for table `staff`
--
ALTER TABLE `staff`
  ADD PRIMARY KEY (`StaffId`);

--
-- Indexes for table `staffemail`
--
ALTER TABLE `staffemail`
  ADD PRIMARY KEY (`SEId`),
  ADD KEY `fk_to_stafIds` (`stafIds`);

--
-- Indexes for table `staffrequest`
--
ALTER TABLE `staffrequest`
  ADD PRIMARY KEY (`RequestId`),
  ADD KEY `fk_to_StaffId` (`StaffId`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `BookingId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `cusemail`
--
ALTER TABLE `cusemail`
  MODIFY `EmailId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `cusphone`
--
ALTER TABLE `cusphone`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `CustomerID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `customeremail`
--
ALTER TABLE `customeremail`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `staff`
--
ALTER TABLE `staff`
  MODIFY `StaffId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `staffemail`
--
ALTER TABLE `staffemail`
  MODIFY `SEId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `staffrequest`
--
ALTER TABLE `staffrequest`
  MODIFY `RequestId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`Staffid`) REFERENCES `staff` (`StaffId`),
  ADD CONSTRAINT `fk_to_Custid` FOREIGN KEY (`Custid`) REFERENCES `customer` (`CustomerID`);

--
-- Constraints for table `cusemail`
--
ALTER TABLE `cusemail`
  ADD CONSTRAINT `FKgdwdhq7ynxgykio15nqmtw76y` FOREIGN KEY (`CusId`) REFERENCES `customer` (`CustomerID`);

--
-- Constraints for table `cusphone`
--
ALTER TABLE `cusphone`
  ADD CONSTRAINT `fk_to_CustomeriD` FOREIGN KEY (`CustomeriD`) REFERENCES `customer` (`CustomerID`);

--
-- Constraints for table `customeremail`
--
ALTER TABLE `customeremail`
  ADD CONSTRAINT `fk_to_CusId` FOREIGN KEY (`CusId`) REFERENCES `customer` (`CustomerID`);

--
-- Constraints for table `packages`
--
ALTER TABLE `packages`
  ADD CONSTRAINT `fk_to_StaffNo` FOREIGN KEY (`StaffNo`) REFERENCES `staff` (`StaffId`);

--
-- Constraints for table `services`
--
ALTER TABLE `services`
  ADD CONSTRAINT `fk_to_StaffIdNo` FOREIGN KEY (`StaffIdNo`) REFERENCES `staff` (`StaffId`);

--
-- Constraints for table `staffemail`
--
ALTER TABLE `staffemail`
  ADD CONSTRAINT `fk_to_stafIds` FOREIGN KEY (`stafIds`) REFERENCES `staff` (`StaffId`);

--
-- Constraints for table `staffrequest`
--
ALTER TABLE `staffrequest`
  ADD CONSTRAINT `fk_to_StaffId` FOREIGN KEY (`StaffId`) REFERENCES `staff` (`StaffId`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
