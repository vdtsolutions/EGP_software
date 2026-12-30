-- Table structure for the egp12inch database (MySQL 8). No row data.
CREATE DATABASE IF NOT EXISTS `egp12inch` CHARACTER SET utf8mb4;
USE `egp12inch`;

CREATE TABLE IF NOT EXISTS `base_value` (
  `id` int NOT NULL AUTO_INCREMENT,
  `runid` int DEFAULT NULL,
  `pipe_id` int DEFAULT NULL,
  `proximity1` double DEFAULT NULL,
  `proximity2` double DEFAULT NULL,
  `proximity3` double DEFAULT NULL,
  `proximity4` double DEFAULT NULL,
  `proximity5` double DEFAULT NULL,
  `proximity6` double DEFAULT NULL,
  `proximity7` double DEFAULT NULL,
  `proximity8` double DEFAULT NULL,
  `proximity9` double DEFAULT NULL,
  `proximity10` double DEFAULT NULL,
  `proximity11` double DEFAULT NULL,
  `proximity12` double DEFAULT NULL,
  `proximity13` double DEFAULT NULL,
  `proximity14` double DEFAULT NULL,
  `proximity15` double DEFAULT NULL,
  `proximity16` double DEFAULT NULL,
  `proximity17` double DEFAULT NULL,
  `proximity18` double DEFAULT NULL,
  `proximity19` double DEFAULT NULL,
  `proximity20` double DEFAULT NULL,
  `proximity21` double DEFAULT NULL,
  `proximity22` double DEFAULT NULL,
  `proximity23` double DEFAULT NULL,
  `proximity24` double DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE IF NOT EXISTS `dent` (
  `id` int NOT NULL AUTO_INCREMENT,
  `runid` int DEFAULT NULL,
  `pipe_id` int DEFAULT NULL,
  `start_index` int DEFAULT NULL,
  `end_index` int DEFAULT NULL,
  `start_sensor` int DEFAULT NULL,
  `end_sensor` int DEFAULT NULL,
  `sensor_no` int DEFAULT NULL,
  `absolute_distance` double DEFAULT NULL,
  `orientation` text,
  `WT` double DEFAULT NULL,
  `length` double DEFAULT NULL,
  `width` double DEFAULT NULL,
  `depth_diff` double DEFAULT NULL,
  `upstream` double DEFAULT NULL,
  `pipe_length` int DEFAULT NULL,
  `feature_identification` text,
  `feature_type` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE IF NOT EXISTS `dent_calibration` (
  `S_NO` int DEFAULT NULL,
  `ID` varchar(50) DEFAULT NULL,
  `Diameter` int DEFAULT NULL,
  `Depth` int DEFAULT NULL,
  `F1H1` int DEFAULT NULL,
  `F1H2` int DEFAULT NULL,
  `F1H3` int DEFAULT NULL,
  `F1H4` int DEFAULT NULL,
  `F2H1` int DEFAULT NULL,
  `F2H2` int DEFAULT NULL,
  `F2H3` int DEFAULT NULL,
  `F2H4` int DEFAULT NULL,
  `F3H1` int DEFAULT NULL,
  `F3H2` int DEFAULT NULL,
  `F5H1` int DEFAULT NULL,
  `F5H2` int DEFAULT NULL,
  `F5H3` int DEFAULT NULL,
  `F5H4` int DEFAULT NULL,
  `F6H1` int DEFAULT NULL,
  `F6H2` int DEFAULT NULL,
  `F6H3` int DEFAULT NULL,
  `F6H4` int DEFAULT NULL,
  `F7H1` int DEFAULT NULL,
  `F7H2` int DEFAULT NULL,
  `F9H1` int DEFAULT NULL,
  `F9H2` int DEFAULT NULL,
  `F9H3` int DEFAULT NULL,
  `F9H4` int DEFAULT NULL,
  `F10H1` int DEFAULT NULL,
  `F10H2` int DEFAULT NULL,
  `F10H3` int DEFAULT NULL,
  `F10H4` int DEFAULT NULL,
  `F11H1` int DEFAULT NULL,
  `F11H2` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE IF NOT EXISTS `dent_clock_hm` (
  `id` int NOT NULL AUTO_INCREMENT,
  `runid` int DEFAULT NULL,
  `pipe_id` int DEFAULT NULL,
  `start_index` int DEFAULT NULL,
  `end_index` int DEFAULT NULL,
  `start_sensor` int DEFAULT NULL,
  `end_sensor` int DEFAULT NULL,
  `Absolute_distance` double DEFAULT NULL,
  `Upstream` double DEFAULT NULL,
  `Pipe_length` int DEFAULT NULL,
  `Feature_type` text,
  `Feature_identification` text,
  `Orientation` text,
  `WT` double DEFAULT NULL,
  `length` double DEFAULT NULL,
  `Width` double DEFAULT NULL,
  `depth` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE IF NOT EXISTS `dent_table` (
  `id` int NOT NULL AUTO_INCREMENT,
  `runid` int DEFAULT NULL,
  `Pipe_No` int DEFAULT NULL,
  `start_index` int DEFAULT NULL,
  `end_index` int DEFAULT NULL,
  `start_sensor` int DEFAULT NULL,
  `end_sensor` int DEFAULT NULL,
  `sensor_no` int DEFAULT NULL,
  `Absolute_distance` double DEFAULT NULL,
  `Upstream` double DEFAULT NULL,
  `Pipe_length` double DEFAULT NULL,
  `Feature_type` text,
  `Feature_identification` text,
  `Orientation` text,
  `WT` double DEFAULT NULL,
  `length` double DEFAULT NULL,
  `Width` double DEFAULT NULL,
  `Depth_percentage` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE IF NOT EXISTS `pipes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `runid` int DEFAULT NULL,
  `analytic_id` int DEFAULT NULL,
  `lower_sensitivity` double DEFAULT NULL,
  `upper_sensitivity` double DEFAULT NULL,
  `length` int DEFAULT NULL,
  `start_index` int DEFAULT NULL,
  `end_index` int DEFAULT NULL,
  `created_by` text,
  `modified_by` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE IF NOT EXISTS `projectdetail` (
  `runid` int NOT NULL AUTO_INCREMENT,
  `ProjectName` varchar(255) DEFAULT NULL,
  `Pipeline_owner` varchar(255) DEFAULT NULL,
  `Pipeline_Name` varchar(255) DEFAULT NULL,
  `Launch` varchar(255) DEFAULT NULL,
  `Receive` varchar(255) DEFAULT NULL,
  `Diameter` varchar(255) DEFAULT NULL,
  `Length` varchar(255) DEFAULT NULL,
  `Steel_grade` varchar(255) DEFAULT NULL,
  `Nominal_wall` varchar(255) DEFAULT NULL,
  `Pipe_type` varchar(255) DEFAULT NULL,
  `MAOP_entry` varchar(255) DEFAULT NULL,
  `Design_pressure` varchar(255) DEFAULT NULL,
  `Defect_Assessment` varchar(255) DEFAULT NULL,
  `Year_of_commissioning` varchar(255) DEFAULT NULL,
  `Inspection_history` varchar(255) DEFAULT NULL,
  `Pipeline_product` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`runid`),
  UNIQUE KEY `ProjectName_UNIQUE` (`ProjectName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE IF NOT EXISTS `temp_welds` (
  `id` int NOT NULL AUTO_INCREMENT,
  `weld_number` int DEFAULT NULL,
  `runid` int DEFAULT NULL,
  `analytic_id` int DEFAULT NULL,
  `sensitivity` double DEFAULT NULL,
  `length` int DEFAULT NULL,
  `start_index` int DEFAULT NULL,
  `end_index` int DEFAULT NULL,
  `start_oddo1` double DEFAULT NULL,
  `end_oddo1` double DEFAULT NULL,
  `start_oddo2` double DEFAULT NULL,
  `end_oddo2` double DEFAULT NULL,
  `created_by` text,
  `modified_by` text,
  `temp_weld_id` int DEFAULT NULL,
  `type` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE IF NOT EXISTS `users` (
  `idUsers` int NOT NULL AUTO_INCREMENT,
  `UserName` text,
  `Password` text,
  PRIMARY KEY (`idUsers`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

CREATE TABLE IF NOT EXISTS `welds` (
  `id` int NOT NULL AUTO_INCREMENT,
  `weld_number` int DEFAULT NULL,
  `runid` int DEFAULT NULL,
  `analytic_id` int DEFAULT NULL,
  `sensitivity` double DEFAULT NULL,
  `length` int DEFAULT NULL,
  `start_index` int DEFAULT NULL,
  `end_index` int DEFAULT NULL,
  `start_oddo1` double DEFAULT NULL,
  `end_oddo1` double DEFAULT NULL,
  `start_oddo2` double DEFAULT NULL,
  `end_oddo2` double DEFAULT NULL,
  `created_by` text,
  `modified_by` text,
  `temp_weld_id` int DEFAULT NULL,
  `type` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
