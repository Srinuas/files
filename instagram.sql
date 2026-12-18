-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: srinu-srinivasvanapalli0499-883d.d.aivencloud.com    Database: instagram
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
-- Current Database: `instagram`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `instagram` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `instagram`;

--
-- Table structure for table `locations`
--

DROP TABLE IF EXISTS `locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `locations` (
  `id` int NOT NULL,
  `latitude` float NOT NULL,
  `longitude` float NOT NULL,
  `timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `ip_address` varchar(100) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `country` varchar(100) DEFAULT NULL,
  `zip_code` varchar(100) DEFAULT NULL,
  `isp` varchar(255) DEFAULT NULL,
  `timezone` varchar(100) DEFAULT NULL,
  `connection_type` varchar(100) DEFAULT NULL,
  `vpn_status` varchar(255) DEFAULT NULL,
  `device_type` varchar(100) DEFAULT NULL,
  `os_name` varchar(100) DEFAULT NULL,
  `browser_name` varchar(100) DEFAULT NULL,
  `screen_res` varchar(255) DEFAULT NULL,
  `battery` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `locations`
--

LOCK TABLES `locations` WRITE;
/*!40000 ALTER TABLE `locations` DISABLE KEYS */;
INSERT INTO `locations` VALUES (1,17.3843,78.4583,'2026-12-10 05:19:00','43.252.205.217','Hyderabad','India','500001','Rvr Digital Infrastructures Limited','Asia/Kolkata','Mobile / Broadband','🛡️ Clean (No Threats)','Mobile','Android','Chrome','343 x 762 px | Language: en-US','⚡ 90% (Unplugged)'),(2,17.4454,78.3819,'2026-12-10 05:19:02','43.252.205.217','Hyderabad','India','500044','RVR Infrastructure Limited Service provider hyderabad india','Asia/Kolkata','Broadband / Wi-Fi','🛡️ Clean (No Threats Detected)','Mobile','Android','Chrome','343 x 762 px | Language: en-US','⚡ 90% (Unplugged)'),(3,17.3843,78.4583,'2026-12-10 05:19:03','43.252.205.217','Hyderabad','India','500001','Rvr Digital Infrastructures Limited','Asia/Kolkata','Mobile / Broadband','🛡️ Clean (No Threats)','Mobile','Android','Chrome','343 x 762 px | Language: en-US','⚡ 89% (Unplugged)'),(4,17.4454,78.3819,'2026-12-10 05:19:06','43.252.205.217','Hyderabad','India','500044','RVR Infrastructure Limited Service provider hyderabad india','Asia/Kolkata','Broadband / Wi-Fi','🛡️ Clean (No Threats Detected)','Mobile','Android','Chrome','343 x 762 px | Language: en-US','⚡ 89% (Unplugged)'),(5,17.3843,78.4583,'2026-12-10 05:19:10','43.252.205.217','Hyderabad','India','500001','Rvr Digital Infrastructures Limited','Asia/Kolkata','Mobile / Broadband','🛡️ Clean (No Threats)','Mobile','Android','Chrome','343 x 762 px | Language: en-US','⚡ 89% (Unplugged)'),(6,17.4454,78.3819,'2026-12-10 05:19:13','43.252.205.217','Hyderabad','India','500044','RVR Infrastructure Limited Service provider hyderabad india','Asia/Kolkata','Broadband / Wi-Fi','🛡️ Clean (No Threats Detected)','Mobile','Android','Chrome','343 x 762 px | Language: en-US','⚡ 89% (Unplugged)'),(7,17.3843,78.4583,'2026-12-10 05:19:16','43.252.205.217','Hyderabad','India','500001','Rvr Digital Infrastructures Limited','Asia/Kolkata','Mobile / Broadband','🛡️ Clean (No Threats)','Mobile','Android','Chrome','343 x 762 px | Language: en-US','⚡ 89% (Unplugged)'),(8,17.4454,78.3819,'2026-12-10 05:19:28','43.252.205.217','Hyderabad','India','500044','RVR Infrastructure Limited Service provider hyderabad india','Asia/Kolkata','Broadband / Wi-Fi','🛡️ Clean (No Threats Detected)','Mobile','Android','Chrome','343 x 762 px | Language: en-US','⚡ 89% (Unplugged)'),(9,17.3843,78.4583,'2026-12-10 05:19:32','43.252.205.217','Hyderabad','India','500001','Rvr Digital Infrastructures Limited','Asia/Kolkata','Mobile / Broadband','🛡️ Clean (No Threats)','Mobile','Android','Chrome','343 x 762 px | Language: en-US','⚡ 89% (Unplugged)'),(10,17.4454,78.3819,'2026-12-10 05:19:47','43.252.205.217','Hyderabad','India','500044','RVR Infrastructure Limited Service provider hyderabad india','Asia/Kolkata','Broadband / Wi-Fi','🛡️ Clean (No Threats Detected)','Mobile','Android','Chrome','343 x 762 px | Language: en-US','⚡ 89% (Unplugged)'),(11,17.3843,78.4583,'2026-12-10 05:19:52','43.252.205.217','Hyderabad','India','500001','Rvr Digital Infrastructures Limited','Asia/Kolkata','Mobile / Broadband','🛡️ Clean (No Threats)','Mobile','Android','Chrome','343 x 762 px | Language: en-US','⚡ 89% (Unplugged)'),(12,19.0761,72.8774,'2026-12-10 05:20:03','103.50.76.68','Mumbai','India','400042','JETWAY BROADBAND INDIA PVT LTD','Asia/Kolkata','Broadband / Wi-Fi','🛡️ Clean (No Threats Detected)','Mobile','Android','Chrome','412 x 915 px | Language: en-GB','⚡ 100% (Charging)'),(13,17.4454,78.3819,'2026-12-10 05:20:07','43.252.205.217','','','','','','Broadband / Wi-Fi','🛡️ Clean (No Threats Detected)','Mobile','Android','Chrome','343 x 762 px | Language: en-US','⚡ 89% (Unplugged)'),(14,13.0827,80.2707,'2026-12-10 05:20:19','42.106.160.102','','','','','','Broadband / Wi-Fi','🛡️ Clean (No Threats Detected)','Mobile','Android','Chrome','360 x 608 px | Language: en-IN','⚡ 100% (Charging)'),(15,17.3843,78.4583,'2026-12-10 05:23:49','43.252.205.217','Hyderabad','India','500001','Rvr Digital Infrastructures Limited','Asia/Kolkata','Mobile / Broadband','🛡️ Clean (No Threats)','Mobile','Android','Chrome','343 x 762 px | Language: en-US','⚡ 88% (Unplugged)'),(16,17.4454,78.3819,'2026-12-10 05:23:57','43.252.205.217','Hyderabad','India','500044','RVR Infrastructure Limited Service provider hyderabad india','Asia/Kolkata','Broadband / Wi-Fi','🛡️ Clean (No Threats Detected)','Mobile','Android','Chrome','343 x 762 px | Language: en-US','⚡ 88% (Unplugged)'),(17,17.3843,78.4583,'2026-12-10 05:24:00','43.252.205.217','Hyderabad','India','500001','Rvr Digital Infrastructures Limited','Asia/Kolkata','Mobile / Broadband','🛡️ Clean (No Threats)','Mobile','Android','Chrome','343 x 762 px | Language: en-US','⚡ 88% (Unplugged)'),(18,17.4454,78.3819,'2026-12-10 05:24:09','43.252.205.217','Hyderabad','India','500044','RVR Infrastructure Limited Service provider hyderabad india','Asia/Kolkata','Broadband / Wi-Fi','🛡️ Clean (No Threats Detected)','Mobile','Android','Chrome','343 x 762 px | Language: en-US','⚡ 88% (Unplugged)'),(19,17.3843,78.4583,'2026-12-10 05:24:16','43.252.205.217','Hyderabad','India','500001','Rvr Digital Infrastructures Limited','Asia/Kolkata','Mobile / Broadband','🛡️ Clean (No Threats)','Mobile','Android','Chrome','343 x 762 px | Language: en-US','⚡ 88% (Unplugged)'),(20,17.3843,78.4583,'2026-12-11 05:00:18','152.57.150.181','Hyderabad','India','500055','Reliance Jio Infocomm Limited','Asia/Kolkata','Mobile / Broadband','🛡️ Clean (No Threats)','Mobile','Android','Chrome','343 x 762 px | Language: en-US','⚡ 89% (Unplugged)'),(21,17.4412,78.3827,'2026-12-11 05:00:26','152.57.150.181','Dhone','India','518206','Reliance Jio Infocomm Limited','Asia/Kolkata','Broadband / Wi-Fi','🛡️ Clean (No Threats Detected)','Mobile','Android','Chrome','343 x 762 px | Language: en-US','⚡ 89% (Unplugged)'),(22,17.3843,78.4583,'2026-12-11 05:00:29','152.57.150.181','Hyderabad','India','500055','Reliance Jio Infocomm Limited','Asia/Kolkata','Mobile / Broadband','🛡️ Clean (No Threats)','Mobile','Android','Chrome','343 x 762 px | Language: en-US','⚡ 89% (Unplugged)'),(23,17.4412,78.3827,'2026-12-11 05:00:46','152.57.150.181','Dhone','India','518206','Reliance Jio Infocomm Limited','Asia/Kolkata','Broadband / Wi-Fi','🛡️ Clean (No Threats Detected)','Mobile','Android','Chrome','343 x 762 px | Language: en-US','⚡ 89% (Unplugged)'),(24,17.3843,78.4583,'2026-12-11 05:00:59','152.57.150.181','Hyderabad','India','500055','Reliance Jio Infocomm Limited','Asia/Kolkata','Mobile / Broadband','🛡️ Clean (No Threats)','Mobile','Android','Chrome','343 x 762 px | Language: en-US','⚡ 89% (Unplugged)'),(25,17.4419,78.3828,'2026-12-18 10:02:31','45.112.49.205','Hyderabad','India','500044','Pioneer Elabs Ltd.','Asia/Kolkata','Broadband / Wi-Fi','🛡️ Clean (No Threats Detected)','Desktop','Windows','Edge','1920 x 1080 px | Language: en-US','⚡ 100% (Charging)'),(26,17.3843,78.4583,'2026-12-18 10:02:59','45.112.49.205','Hyderabad','India','500030','Vision infotel India Private ltd','Asia/Kolkata','Mobile / Broadband','🛡️ Clean (No Threats)','Desktop','Windows','Edge','1920 x 1080 px | Language: en-US','⚡ 100% (Charging)'),(27,13.0827,80.2707,'2026-12-18 10:03:27','49.44.139.133','Mumbai','India','400042','Reliance Jio Infocomm Limited','Asia/Kolkata','Broadband / Wi-Fi','🛡️ Clean (No Threats Detected)','Desktop','MacOS','Chrome','1920 x 1080 px | Language: en-IN','⚡ 100% (Charging)'),(28,13.0827,80.2707,'2026-12-18 10:03:36','42.106.160.169','','','','','','Broadband / Wi-Fi','🛡️ Clean (No Threats Detected)','Desktop','MacOS','Chrome','1920 x 1080 px | Language: en-US','⚡ 100% (Charging)');
/*!40000 ALTER TABLE `locations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reel_views`
--

DROP TABLE IF EXISTS `reel_views`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reel_views` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) DEFAULT NULL,
  `reel_filename` varchar(255) DEFAULT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `viewed_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reel_views`
--

LOCK TABLES `reel_views` WRITE;
/*!40000 ALTER TABLE `reel_views` DISABLE KEYS */;
/*!40000 ALTER TABLE `reel_views` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-18 11:32:17
