-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: srinu-srinivasvanapalli0499-883d.d.aivencloud.com    Database: railone_db
-- ------------------------------------------------------
-- Server version	8.4.11

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `railone_db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `railone_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `railone_db`;

--
-- Table structure for table `bookings`
--

DROP TABLE IF EXISTS `bookings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bookings` (
  `pnr` varchar(10) NOT NULL,
  `user_id` int NOT NULL,
  `train_number` varchar(10) NOT NULL,
  `train_name` varchar(120) NOT NULL,
  `from_code` varchar(10) NOT NULL,
  `to_code` varchar(10) NOT NULL,
  `journey_date` varchar(20) NOT NULL,
  `travel_class` varchar(10) NOT NULL,
  `quota` varchar(20) DEFAULT 'GN',
  `total_fare` float NOT NULL,
  `status` varchar(20) DEFAULT 'CNF',
  `passengers_json` json NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`pnr`),
  KEY `fk_bookings_user` (`user_id`),
  KEY `fk_bookings_train` (`train_number`),
  CONSTRAINT `fk_bookings_train` FOREIGN KEY (`train_number`) REFERENCES `trains` (`number`),
  CONSTRAINT `fk_bookings_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bookings`
--

LOCK TABLES `bookings` WRITE;
/*!40000 ALTER TABLE `bookings` DISABLE KEYS */;
INSERT INTO `bookings` VALUES ('4528910432',1,'12728','Godavari Superfast Express','SC','NDD','2026-12-17','3A','GN',1045,'CNF','[{\"age\": 27, \"name\": \"Srinivas V\", \"berth\": \"B4 / 41 (Lower)\", \"gender\": \"M\", \"status\": \"CNF\"}]','2026-12-14 05:26:06');
/*!40000 ALTER TABLE `bookings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `complaints`
--

DROP TABLE IF EXISTS `complaints`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `complaints` (
  `ref_id` varchar(16) NOT NULL,
  `user_id` int NOT NULL,
  `pnr` varchar(10) DEFAULT NULL,
  `category` varchar(60) NOT NULL,
  `description` text NOT NULL,
  `status` varchar(30) DEFAULT 'Assigned to On-Board Staff',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ref_id`),
  KEY `fk_complaints_user` (`user_id`),
  CONSTRAINT `fk_complaints_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `complaints`
--

LOCK TABLES `complaints` WRITE;
/*!40000 ALTER TABLE `complaints` DISABLE KEYS */;
/*!40000 ALTER TABLE `complaints` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stations`
--

DROP TABLE IF EXISTS `stations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stations` (
  `code` varchar(10) NOT NULL,
  `name` varchar(120) NOT NULL,
  `city` varchar(80) NOT NULL,
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stations`
--

LOCK TABLES `stations` WRITE;
/*!40000 ALTER TABLE `stations` DISABLE KEYS */;
INSERT INTO `stations` VALUES ('BZA','Vijayawada Jn','Vijayawada'),('CHZ','CHARLAPALLI','Hyderabad'),('CSMT','C Shivaji Maharaj T','Mumbai'),('HTCY','HITECH CITY','Hyderabad'),('HYB','Hyderabad Deccan','Hyderabad'),('MAS','MGR Chennai Central','Chennai'),('NDD','Nidadavole Jn','Nidadavole'),('NDLS','New Delhi','Delhi'),('RJY','Rajahmundry','Rajahmundry'),('SBC','KSR Bengaluru','Bengaluru'),('SC','Secunderabad Jn','Hyderabad'),('VSKP','Visakhapatnam Jn','Visakhapatnam');
/*!40000 ALTER TABLE `stations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `trains`
--

DROP TABLE IF EXISTS `trains`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `trains` (
  `number` varchar(10) NOT NULL,
  `name` varchar(120) NOT NULL,
  `train_type` varchar(40) NOT NULL,
  `from_code` varchar(10) NOT NULL,
  `to_code` varchar(10) NOT NULL,
  `dep_time` varchar(10) NOT NULL,
  `arr_time` varchar(10) NOT NULL,
  `duration` varchar(20) NOT NULL,
  `running_days` varchar(40) DEFAULT 'M T W T F S S',
  `route_json` json NOT NULL,
  `classes_json` json NOT NULL,
  PRIMARY KEY (`number`),
  KEY `fk_trains_from` (`from_code`),
  KEY `fk_trains_to` (`to_code`),
  CONSTRAINT `fk_trains_from` FOREIGN KEY (`from_code`) REFERENCES `stations` (`code`),
  CONSTRAINT `fk_trains_to` FOREIGN KEY (`to_code`) REFERENCES `stations` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trains`
--

LOCK TABLES `trains` WRITE;
/*!40000 ALTER TABLE `trains` DISABLE KEYS */;
INSERT INTO `trains` VALUES ('12704','Falaknuma Superfast','SUPERFAST','SC','BZA','15:55','21:10','05h 15m','M T W T F S S','[{\"pf\": 2, \"act\": \"15:55\", \"sch\": \"15:55\", \"code\": \"SC\", \"name\": \"Secunderabad Jn\", \"delay\": \"On Time\", \"passed\": true}, {\"pf\": 1, \"act\": \"17:28\", \"sch\": \"17:24\", \"code\": \"NLDA\", \"name\": \"Nalgonda\", \"delay\": \"4m late\", \"passed\": false, \"current\": true}, {\"pf\": 5, \"act\": \"21:10\", \"sch\": \"21:10\", \"code\": \"BZA\", \"name\": \"Vijayawada Jn\", \"delay\": \"On Time\", \"passed\": false}]','{\"2A\": {\"fare\": 1015, \"available\": 8}, \"3A\": {\"fare\": 710, \"available\": 24}, \"SL\": {\"fare\": 265, \"available\": 53}}'),('12727','Godavari Express (Return)','SUPERFAST','NDD','SC','20:15','06:15','10h 00m','M T W T F S S','[{\"pf\": 1, \"act\": \"20:15\", \"sch\": \"20:15\", \"code\": \"NDD\", \"name\": \"Nidadavole Jn\", \"delay\": \"On Time\", \"passed\": true}, {\"pf\": 7, \"act\": \"22:50\", \"sch\": \"22:45\", \"code\": \"BZA\", \"name\": \"Vijayawada Jn\", \"delay\": \"5m late\", \"passed\": false, \"current\": true}, {\"pf\": 3, \"act\": \"06:15\", \"sch\": \"06:15\", \"code\": \"SC\", \"name\": \"Secunderabad Jn\", \"delay\": \"On Time\", \"passed\": false}]','{\"2A\": {\"fare\": 1440, \"available\": 5}, \"3A\": {\"fare\": 1010, \"available\": 14}, \"SL\": {\"fare\": 380, \"available\": 31}}'),('12728','Godavari Superfast Express','SUPERFAST','SC','VSKP','17:15','05:45','12h 30m','M T W T F S S','[{\"pf\": 1, \"act\": \"17:15\", \"sch\": \"17:15\", \"code\": \"SC\", \"name\": \"Secunderabad Jn\", \"delay\": \"On Time\", \"passed\": true}, {\"pf\": 2, \"act\": \"19:14\", \"sch\": \"19:10\", \"code\": \"KZJ\", \"name\": \"Kazipet Jn\", \"delay\": \"4m late\", \"passed\": true}, {\"pf\": 6, \"act\": \"23:02\", \"sch\": \"22:55\", \"code\": \"BZA\", \"name\": \"Vijayawada Jn\", \"delay\": \"7m late\", \"passed\": false, \"current\": true}, {\"pf\": 2, \"act\": \"01:22\", \"sch\": \"01:18\", \"code\": \"NDD\", \"name\": \"Nidadavole Jn\", \"delay\": \"4m late\", \"passed\": false}, {\"pf\": 1, \"act\": \"01:50\", \"sch\": \"01:48\", \"code\": \"RJY\", \"name\": \"Rajahmundry\", \"delay\": \"2m late\", \"passed\": false}, {\"pf\": 4, \"act\": \"05:45\", \"sch\": \"05:45\", \"code\": \"VSKP\", \"name\": \"Visakhapatnam Jn\", \"delay\": \"On Time\", \"passed\": false}]','{\"1A\": {\"fare\": 2490, \"available\": 2}, \"2A\": {\"fare\": 1485, \"available\": 7}, \"3A\": {\"fare\": 1045, \"available\": 18}, \"SL\": {\"fare\": 395, \"available\": 44}}'),('17202','Golconda Express','EXPRESS','SC','NDD','19:30','03:40','08h 10m','M T W T F S S','[{\"pf\": 4, \"act\": \"19:30\", \"sch\": \"19:30\", \"code\": \"SC\", \"name\": \"Secunderabad Jn\", \"delay\": \"On Time\", \"passed\": true}, {\"pf\": 3, \"act\": \"01:15\", \"sch\": \"01:15\", \"code\": \"BZA\", \"name\": \"Vijayawada Jn\", \"delay\": \"On Time\", \"passed\": false, \"current\": true}, {\"pf\": 1, \"act\": \"03:40\", \"sch\": \"03:40\", \"code\": \"NDD\", \"name\": \"Nidadavole Jn\", \"delay\": \"On Time\", \"passed\": false}]','{\"2S\": {\"fare\": 185, \"available\": 82}, \"3A\": {\"fare\": 920, \"available\": 11}, \"CC\": {\"fare\": 640, \"available\": 15}, \"SL\": {\"fare\": 340, \"available\": 29}}'),('20834','Vande Bharat Express','VANDE BHARAT','SC','VSKP','15:00','23:30','08h 30m','M T W - F S S','[{\"pf\": 10, \"act\": \"15:00\", \"sch\": \"15:00\", \"code\": \"SC\", \"name\": \"Secunderabad Jn\", \"delay\": \"On Time\", \"passed\": true}, {\"pf\": 1, \"act\": \"18:58\", \"sch\": \"19:00\", \"code\": \"BZA\", \"name\": \"Vijayawada Jn\", \"delay\": \"Early 2m\", \"passed\": true}, {\"pf\": 1, \"act\": \"21:00\", \"sch\": \"20:58\", \"code\": \"RJY\", \"name\": \"Rajahmundry\", \"delay\": \"2m late\", \"passed\": false, \"current\": true}, {\"pf\": 1, \"act\": \"23:30\", \"sch\": \"23:30\", \"code\": \"VSKP\", \"name\": \"Visakhapatnam Jn\", \"delay\": \"On Time\", \"passed\": false}]','{\"CC\": {\"fare\": 1665, \"available\": 36}, \"EC\": {\"fare\": 3120, \"available\": 9}}');
/*!40000 ALTER TABLE `trains` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(80) NOT NULL,
  `full_name` varchar(120) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `wallet_balance` float DEFAULT '5000',
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'demo_traveler','Srinivas V','+91 98765 43210',4850);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `uts_tickets`
--

DROP TABLE IF EXISTS `uts_tickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `uts_tickets` (
  `id` varchar(16) NOT NULL,
  `user_id` int NOT NULL,
  `ticket_type` varchar(20) NOT NULL,
  `from_code` varchar(10) NOT NULL,
  `to_code` varchar(10) DEFAULT NULL,
  `adults` int DEFAULT '1',
  `fare` float NOT NULL,
  `valid_until` varchar(40) NOT NULL,
  `booking_time` varchar(40) DEFAULT '14 Dec 2026, 07:35',
  `uts_ref` varchar(16) DEFAULT 'R24638',
  `distance_km` int DEFAULT '32',
  `train_types` varchar(40) DEFAULT 'MMTS',
  `via_route` varchar(40) DEFAULT 'AMGU-SNF',
  PRIMARY KEY (`id`),
  KEY `fk_uts_user` (`user_id`),
  CONSTRAINT `fk_uts_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `uts_tickets`
--

LOCK TABLES `uts_tickets` WRITE;
/*!40000 ALTER TABLE `uts_tickets` DISABLE KEYS */;
INSERT INTO `uts_tickets` VALUES ('XGRREIV03D',1,'JOURNEY','CHZ','HTCY',1,10,'14 Dec 2026, 09:35 AM','14 Dec 2026, 07:35','R24638',32,'MMTS','AMGU-SNF');
/*!40000 ALTER TABLE `uts_tickets` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-18 11:32:23
