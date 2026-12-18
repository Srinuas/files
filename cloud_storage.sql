-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: srinu-srinivasvanapalli0499-883d.d.aivencloud.com    Database: cloud_storage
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
-- Current Database: `cloud_storage`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `cloud_storage` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `cloud_storage`;

--
-- Table structure for table `admin_login_attempts`
--

DROP TABLE IF EXISTS `admin_login_attempts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin_login_attempts` (
  `client_ip` varchar(64) NOT NULL,
  `attempt_count` int NOT NULL DEFAULT '0',
  `lock_until` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`client_ip`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin_login_attempts`
--

LOCK TABLES `admin_login_attempts` WRITE;
/*!40000 ALTER TABLE `admin_login_attempts` DISABLE KEYS */;
INSERT INTO `admin_login_attempts` VALUES ('152.57.242.165',1,NULL,'2026-11-21 06:59:59');
/*!40000 ALTER TABLE `admin_login_attempts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_locations`
--

DROP TABLE IF EXISTS `user_locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_locations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `latitude` decimal(8,4) DEFAULT NULL,
  `longitude` decimal(8,4) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `state` varchar(100) DEFAULT NULL,
  `country` varchar(100) DEFAULT NULL,
  `browser` varchar(100) DEFAULT NULL,
  `device` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_user_locations_user` (`user_id`),
  CONSTRAINT `fk_user_locations_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=163 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_locations`
--

LOCK TABLES `user_locations` WRITE;
/*!40000 ALTER TABLE `user_locations` DISABLE KEYS */;
INSERT INTO `user_locations` VALUES (36,8,'157.50.228.119',16.9099,81.6585,'Korumamidi','Andhra Pradesh','India','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Mobile Sa','Linux armv81','2026-11-11 11:41:24'),(52,9,'157.50.228.99',16.9098,81.6585,'Korumamidi','Andhra Pradesh','India','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Mobile Sa','Linux armv81','2026-11-11 12:20:07'),(127,13,'45.112.49.205',17.4413,78.3826,'Hyderabad','Telangana','India','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Mobile Sa','Linux armv81','2026-11-25 13:13:15'),(131,13,'106.192.19.39',17.4405,78.3828,'Hyderabad','Telangana','India','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Mobile Sa','Linux armv81','2026-11-25 13:41:00'),(133,13,'45.112.49.205',NULL,NULL,'','','','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Sa','Win32','2026-11-26 16:32:15'),(134,8,'45.112.49.205',NULL,NULL,'','','','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.','MacIntel','2026-11-26 16:33:02'),(135,8,'45.112.49.205',NULL,NULL,'','','','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.','MacIntel','2026-11-30 10:55:12'),(136,8,'45.112.49.205',17.4414,78.3826,'Hyderabad','Telangana','India','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.','MacIntel','2026-11-30 10:55:13'),(137,8,'45.112.49.205',17.4413,78.3826,'Hyderabad','Telangana','India','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.','MacIntel','2026-11-30 10:57:17'),(138,8,'45.112.49.205',17.4413,78.3827,'Hyderabad','Telangana','India','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.','MacIntel','2026-11-30 11:13:34'),(139,8,'45.112.49.205',17.4414,78.3825,'Hyderabad','Telangana','India','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.','MacIntel','2026-11-30 11:15:45'),(140,8,'157.50.230.42',NULL,NULL,'','','','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Sa','Linux armv81','2026-12-03 09:41:20'),(141,8,'157.50.230.42',16.9098,81.6584,'Korumamidi','Andhra Pradesh','India','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Sa','Linux armv81','2026-12-03 09:41:26'),(142,8,'157.50.230.42',16.9098,81.6585,'Korumamidi','Andhra Pradesh','India','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Sa','Linux armv81','2026-12-03 09:41:27'),(143,8,'167.103.26.96',NULL,NULL,'','','','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Sa','Win32','2026-12-04 04:44:18'),(144,12,'152.57.177.85',NULL,NULL,'','','','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Sa','Linux armv81','2026-12-06 15:40:39'),(145,12,'152.57.177.85',17.4454,78.3819,'Hyderabad','Telangana','India','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Sa','Linux armv81','2026-12-06 15:40:41'),(146,12,'43.252.204.237',17.4454,78.3818,'Hyderabad','Telangana','India','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Sa','Linux armv81','2026-12-06 15:42:11'),(147,12,'152.59.203.84',NULL,NULL,'','','','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Sa','Linux armv81','2026-12-06 17:19:14'),(148,10,'45.112.49.205',NULL,NULL,'','','','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.','MacIntel','2026-12-07 11:48:07'),(149,10,'45.112.49.205',17.4412,78.3826,'Hyderabad','Telangana','India','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.','MacIntel','2026-12-07 11:48:08'),(150,10,'45.112.49.205',17.4412,78.3829,'Hyderabad','Telangana','India','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.','MacIntel','2026-12-07 11:48:09'),(151,12,'43.252.205.218',NULL,NULL,'','','','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.','MacIntel','2026-12-08 05:15:26'),(152,12,'43.252.205.218',17.4454,78.3820,'Hyderabad','Telangana','India','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.','MacIntel','2026-12-08 05:15:27'),(153,8,'43.252.205.217',NULL,NULL,'','','','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Sa','Linux armv81','2026-12-10 05:11:00'),(154,8,'43.252.205.217',17.4454,78.3819,'Hyderabad','Telangana','India','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Sa','Linux armv81','2026-12-10 05:11:01'),(155,9,'157.50.230.11',NULL,NULL,'','','','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Sa','Linux armv81','2026-12-18 09:21:12'),(156,9,'157.50.230.11',16.9097,81.6585,'Korumamidi','Andhra Pradesh','India','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Sa','Linux armv81','2026-12-18 09:21:20'),(157,9,'157.50.230.11',16.9099,81.6585,'Korumamidi','Andhra Pradesh','India','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Sa','Linux armv81','2026-12-18 09:26:19'),(158,9,'157.50.230.11',16.9098,81.6584,'Korumamidi','Andhra Pradesh','India','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Mobile Sa','Linux armv81','2026-12-18 09:26:22'),(159,8,'45.112.49.205',NULL,NULL,'','','','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.','MacIntel','2026-12-18 10:04:30'),(160,8,'45.112.49.205',17.4412,78.3828,'Hyderabad','Telangana','India','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.','MacIntel','2026-12-18 10:04:31'),(161,8,'45.112.49.205',17.4412,78.3827,'Hyderabad','Telangana','India','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.','MacIntel','2026-12-18 10:04:31'),(162,8,'45.112.49.205',17.4411,78.3828,'Hyderabad','Telangana','India','Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.','MacIntel','2026-12-18 10:13:10');
/*!40000 ALTER TABLE `user_locations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `u_name` varchar(12) NOT NULL,
  `mobile_no` varchar(10) NOT NULL,
  `password` varchar(100) NOT NULL,
  `pin` varchar(100) NOT NULL,
  `sec_q` varchar(255) NOT NULL,
  `sec_a` varchar(255) NOT NULL,
  `status` enum('ACTIVE','DISABLED') DEFAULT 'ACTIVE',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `storage_folder` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `u_name` (`u_name`),
  UNIQUE KEY `mobile_no` (`mobile_no`),
  KEY `idx_users_username` (`u_name`),
  KEY `idx_users_mobile` (`mobile_no`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (8,'srinuas','6305191306','Srinu@123','0000','Favourite Hero','Srinuas','ACTIVE','2026-11-11 09:06:07','2026-11-12 19:00:27','user_8'),(9,'sai praveena','8106886309','srinu123','0000','Favourite Hero','Srinu','ACTIVE','2026-11-11 11:20:57','2026-11-11 11:21:58','user_9'),(10,'bhaskar','9392387460','Bhaskar@123','9803','Favourite Hero','Bhaskar','ACTIVE','2026-11-11 11:34:05','2026-11-12 18:56:44','user_10'),(11,'kartik','9049953052','kartik','5299','Favourite Hero','Kartik','ACTIVE','2026-11-11 11:37:22','2026-11-12 18:58:15','user_11'),(12,'guests','9876543210','guests','1432','Favourite Hero','Guests','ACTIVE','2026-11-11 11:41:01','2026-12-06 15:40:29','user_12'),(13,'mohank45','9701145134','9030965681','1212','Favourite Teacher','lakshmi','ACTIVE','2026-11-25 13:09:18','2026-11-25 13:09:18','user_13');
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

-- Dump completed on 2026-12-18 11:32:00
