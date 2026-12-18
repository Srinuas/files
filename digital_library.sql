-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: srinu-srinivasvanapalli0499-883d.d.aivencloud.com    Database: digital_library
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
-- Current Database: `digital_library`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `digital_library` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `digital_library`;

--
-- Table structure for table `books`
--

DROP TABLE IF EXISTS `books`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `books` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(100) DEFAULT NULL,
  `author` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `books`
--

LOCK TABLES `books` WRITE;
/*!40000 ALTER TABLE `books` DISABLE KEYS */;
INSERT INTO `books` VALUES (1,'Docker','Srinu'),(2,'Kubernetes','Ammulu'),(3,'Terraform','Siri');
/*!40000 ALTER TABLE `books` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `borrow_records`
--

DROP TABLE IF EXISTS `borrow_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `borrow_records` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `book_id` int DEFAULT NULL,
  `borrow_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `status` varchar(20) DEFAULT 'BORROWED',
  `return_date` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `borrow_records`
--

LOCK TABLES `borrow_records` WRITE;
/*!40000 ALTER TABLE `borrow_records` DISABLE KEYS */;
INSERT INTO `borrow_records` VALUES (1,1,1,'2026-07-20 09:45:10','RETURNED',NULL),(2,1,3,'2026-07-20 09:45:17','RETURNED',NULL),(3,1,3,'2026-07-20 09:47:15','RETURNED','2026-07-20 10:59:24'),(4,1,1,'2026-07-20 10:46:04','RETURNED','2026-07-20 10:58:50'),(5,1,2,'2026-07-20 10:47:57','RETURNED','2026-07-20 10:59:33'),(6,1,1,'2026-07-20 11:08:55','RETURNED',NULL),(7,1,2,'2026-07-20 11:09:16','BORROWED',NULL),(8,1,3,'2026-07-20 11:09:23','RETURNED',NULL),(9,1,1,'2026-07-21 06:56:26','RETURNED','2026-11-18 11:49:37'),(10,2,2,'2026-07-22 18:32:31','RETURNED',NULL),(11,2,3,'2026-07-22 18:33:17','RETURNED','2026-11-18 11:59:02'),(12,2,1,'2026-07-22 18:33:24','RETURNED',NULL),(13,3,2,'2026-07-23 17:11:34','RETURNED',NULL),(14,3,1,'2026-07-23 17:11:45','RETURNED',NULL),(15,2,2,'2026-07-24 06:05:17','BORROWED',NULL),(16,4,1,'2026-07-30 10:42:22','RETURNED',NULL),(17,4,2,'2026-07-30 10:43:10','BORROWED',NULL);
/*!40000 ALTER TABLE `borrow_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Bhagavanth kesari','bagavanth.kesari@bl.com','bagavanth.kesari@bl.com'),(2,'Bhagavanth Kesari','bhagavanth.kesari@bl.com','bhagavanth.kesari@bl.com'),(3,'Corona Virus','covid.19@lockdown.com','covid.2020.kids'),(4,'uma','uma@mail.com','Uma@123'),(5,'sandeep','sandeep.v@og.com','sandeep.v@og.com'),(6,'Ambani','jio.maaya@free.com','jio.maaya@free.com'),(7,'kattappa','kattappa.bb@p3.com','kattappa.bb@p3.com'),(8,'Srinu V','srinu@og.com','srinu@og.com');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-18 11:32:04
