-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: srinu-srinivasvanapalli0499-883d.d.aivencloud.com    Database: food_delivery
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
-- Current Database: `food_delivery`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `food_delivery` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `food_delivery`;

--
-- Table structure for table `addresses`
--

DROP TABLE IF EXISTS `addresses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `addresses` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `address` text NOT NULL,
  `pincode` varchar(10) DEFAULT '000000',
  `is_default` tinyint(1) DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `addresses_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `addresses`
--

LOCK TABLES `addresses` WRITE;
/*!40000 ALTER TABLE `addresses` DISABLE KEYS */;
INSERT INTO `addresses` VALUES (1,1,'Plot No 42, Hitech City, Hyderabad','500081',1),(2,1,'Plot No 21, Ganapathi Center, Nidadavole','534301',0),(4,1,'Plot No 06, Tambaram, Chennai','600554',0),(5,1,'Plot No 66, powerpet, Eluru','533006',0),(6,2,'Plot No 42, Hitech City, Hyderabad','500081',1),(7,4,'Plot No 42, Hitech City, Hyderabad','500081',1),(8,8,'Plot No 42, Hitech City, Hyderabad','500081',1),(9,9,'Plot No 42, Hitech City, Hyderabad','500081',1),(10,9,'4-198 bobbilanka, Rajahmundry','533293',0),(11,21,'Plot No 42, Hitech City, Hyderabad','500081',1),(12,21,'Near High tech bawarchi, Indiranagar, Gachibowli, Hyderabad, 500032!!!, Hyderabad','500032',0),(13,21,'1-152, near kotasattemma temple, Nidadavole, Hyderabad','534301',0),(14,24,'Plot No 42, Hitech City, Hyderabad','500081',1);
/*!40000 ALTER TABLE `addresses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` varchar(50) NOT NULL,
  `user_id` int DEFAULT NULL,
  `user_name` varchar(100) DEFAULT NULL,
  `address` text,
  `city` varchar(50) DEFAULT NULL,
  `pincode` varchar(10) DEFAULT NULL,
  `items` text,
  `total` decimal(10,2) DEFAULT NULL,
  `discount` decimal(10,2) DEFAULT NULL,
  `payment_method` varchar(20) DEFAULT NULL,
  `order_date` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES ('ORD108858',8,'Shankar','Plot No 42, Hitech City, Hyderabad','Hyderabad','500081','[{\"id\": 1, \"name\": \"Mehfil Biryani\", \"cuisine\": \"Biryani, North Indian\", \"rating\": 4.4, \"time\": 25, \"price\": 300, \"image\": \"images/Mehfil_Biryani.jpg\", \"offer\": \"60% OFF\", \"veg\": false, \"quantity\": 1}, {\"id\": 2, \"name\": \"Paradise Biryani\", \"cuisine\": \"Hyderabadi, Mughlai\", \"rating\": 4.1, \"time\": 35, \"price\": 450, \"image\": \"images/Paradise_Biryani.jpg\", \"offer\": \"FREE DESSERT\", \"veg\": false, \"quantity\": 1}]',399.00,50.00,'COD','18 Nov 2026, 6:03 pm'),('ORD123463',1,'Bhagavanth','Plot No 06, Tambaram, Chennai','Chennai','600554','[{\"cuisine\": \"Subs, Salads\", \"id\": 46, \"image\": \"images/Subway_Subs_Salads.jpg\", \"name\": \"Subway\", \"offer\": \"FRESH\", \"price\": 300, \"quantity\": 1, \"rating\": 4.2, \"time\": 20, \"veg\": true}, {\"cuisine\": \"Biryani, North Indian\", \"id\": 1, \"image\": \"images/Mehfil_Biryani.jpg\", \"name\": \"Mehfil Biryani\", \"offer\": \"60% OFF\", \"price\": 300, \"quantity\": 1, \"rating\": 4.4, \"time\": 25, \"veg\": false}]',478.00,25.00,'UPI','23 Jul 2026, 10:41 am'),('ORD262252',21,'Coder','1-152, near kotasattemma temple, Nidadavole, Hyderabad','Hyderabad','534301','[{\"id\": 1, \"name\": \"Mehfil Biryani\", \"cuisine\": \"Biryani, North Indian\", \"rating\": 4.4, \"time\": 25, \"price\": 300, \"image\": \"images/Mehfil_Biryani.jpg\", \"offer\": \"60% OFF\", \"veg\": false, \"quantity\": 1}, {\"id\": 2, \"name\": \"Paradise Biryani\", \"cuisine\": \"Hyderabadi, Mughlai\", \"rating\": 4.1, \"time\": 35, \"price\": 450, \"image\": \"images/Paradise_Biryani.jpg\", \"offer\": \"FREE DESSERT\", \"veg\": false, \"quantity\": 1}]',399.00,50.00,'COD','23 Aug 2026, 5:08 pm'),('ORD295564',1,'Bhagavanth','Plot No 42, Hitech City, Hyderabad','Hyderabad','500081','[{\"id\": 41, \"name\": \"Beijing Bites\", \"cuisine\": \"Noodles, Rice\", \"rating\": 4.1, \"time\": 35, \"price\": 300, \"image\": \"images/Beijing_Bites_Noodles_Rice.jpg\", \"offer\": \"COMBO MEALS\", \"veg\": false, \"quantity\": 1}, {\"id\": 3, \"name\": \"Bawarchi\", \"cuisine\": \"Biryani, Tandoor\", \"rating\": 4.3, \"time\": 40, \"price\": 350, \"image\": \"images/Bawarchi_Biryani.jpg\", \"offer\": \"20% OFF\", \"veg\": false, \"quantity\": 1}]',516.50,25.00,'COD','23 Jul 2026, 11:30 am'),('ORD335122',8,'Shankar','Plot No 42, Hitech City, Hyderabad','Hyderabad','500081','[{\"id\": 1, \"name\": \"Mehfil Biryani\", \"cuisine\": \"Biryani, North Indian\", \"rating\": 4.4, \"time\": 25, \"price\": 300, \"image\": \"images/Mehfil_Biryani.jpg\", \"offer\": \"60% OFF\", \"veg\": false, \"quantity\": 1}]',163.00,50.00,'CARD','24 Jul 2026, 11:45 am'),('ORD364945',2,'Venkata','Plot No 42, Hitech City, Hyderabad','Chennai','500081','[{\"id\": 1, \"name\": \"Mehfil Biryani\", \"cuisine\": \"Biryani, North Indian\", \"rating\": 4.4, \"time\": 25, \"price\": 300, \"image\": \"images/Mehfil_Biryani.jpg\", \"offer\": \"60% OFF\", \"veg\": false, \"quantity\": 1}]',320.00,0.00,'UPI','23 Jul 2026, 3:23 pm'),('ORD422417',1,'Bhagavanth','Plot No 42, Hitech City, Hyderabad','Hyderabad','500081','[{\"id\": 3, \"name\": \"Bawarchi\", \"cuisine\": \"Biryani, Tandoor\", \"rating\": 4.3, \"time\": 40, \"price\": 350, \"image\": \"images/Bawarchi_Biryani.jpg\", \"offer\": \"20% OFF\", \"veg\": false, \"quantity\": 1}]',336.00,10.00,'CARD','23 Jul 2026, 11:35 am'),('ORD546374',21,'Coder','Near High tech bawarchi, Indiranagar, Gachibowli, Hyderabad, 500032!!!, Hyderabad','Hyderabad','500032','[{\"id\": 1, \"name\": \"Mehfil Biryani\", \"cuisine\": \"Biryani, North Indian\", \"rating\": 4.4, \"time\": 25, \"price\": 300, \"image\": \"images/Mehfil_Biryani.jpg\", \"offer\": \"60% OFF\", \"veg\": false, \"quantity\": 1}]',163.00,50.00,'COD','15 Aug 2026, 12:10 am'),('ORD603628',21,'Coder','1-152, near kotasattemma temple, Nidadavole, Hyderabad','Nidadavole','534301','[{\"id\": 47, \"name\": \"Dunkin\' Donuts\", \"cuisine\": \"Donuts, Coffee\", \"rating\": 4, \"time\": 25, \"price\": 350, \"image\": \"images/Dunkin_Donuts.jpg\", \"offer\": \"BOX OF 6\", \"veg\": true, \"quantity\": 1}, {\"id\": 30, \"name\": \"Cream Stone\", \"cuisine\": \"Ice Cream, Desserts\", \"rating\": 4.6, \"time\": 15, \"price\": 200, \"image\": \"images/Cream_Stone_Icecream.jpg\", \"offer\": \"40% OFF\", \"veg\": true, \"quantity\": 1}]',294.00,50.00,'COD','23 Aug 2026, 5:11 pm'),('ORD719304',9,'TAVITIKI','4-198 bobbilanka, Rajahmundry','Rajahmundry','533293','[{\"id\": 8, \"name\": \"Kritunga\", \"cuisine\": \"Rayalaseema, Spicy\", \"rating\": 4, \"time\": 40, \"price\": 300, \"image\": \"images/Kritunga_Biryani.jpg\", \"offer\": \"SPICY DEAL\", \"veg\": false, \"quantity\": 1}, {\"id\": 9, \"name\": \"Pizza Hut\", \"cuisine\": \"Pizzas, Italian\", \"rating\": 3.9, \"time\": 45, \"price\": 400, \"image\": \"images/Pizza_Hut.jpg\", \"offer\": \"ITEMS AT \\u20b9179\", \"veg\": false, \"quantity\": 1}]',373.00,50.00,'COD','26 Jul 2026, 5:26 pm'),('ORD745392',1,'Bhagavanth','Plot No 42, Hitech City, Hyderabad','Hyderabad','500081','[{\"cuisine\": \"Haleem, Biryani\", \"id\": 5, \"image\": \"images/Pista_House_Biryani.jpg\", \"name\": \"Pista House\", \"offer\": \"SEASON SPECIAL\", \"price\": 400, \"quantity\": 2, \"rating\": 4.6, \"time\": 30, \"veg\": false}, {\"cuisine\": \"Biryani, North Indian\", \"id\": 1, \"image\": \"images/Mehfil_Biryani.jpg\", \"name\": \"Mehfil Biryani\", \"offer\": \"60% OFF\", \"price\": 300, \"quantity\": 2, \"rating\": 4.4, \"time\": 25, \"veg\": false}, {\"cuisine\": \"Hyderabadi, Mughlai\", \"id\": 2, \"image\": \"images/Paradise_Biryani.jpg\", \"name\": \"Paradise Biryani\", \"offer\": \"FREE DESSERT\", \"price\": 450, \"quantity\": 2, \"rating\": 4.1, \"time\": 35, \"veg\": false}]',1816.00,25.00,'UPI','23 Jul 2026, 10:07 am'),('ORD847706',1,'Bhagavanth','Plot No 66, powerpet, Eluru','Eluru','533006','[{\"cuisine\": \"Idli, Dosa\", \"id\": 25, \"image\": \"images/Babai_Hotel_dosa.jpg\", \"name\": \"Babai Hotel\", \"offer\": \"LEGENDARY\", \"price\": 200, \"quantity\": 1, \"rating\": 4.7, \"time\": 20, \"veg\": true}, {\"cuisine\": \"Royal Biryani\", \"id\": 4, \"image\": \"images/Behrouz_Biryani.jpg\", \"name\": \"Behrouz Biryani\", \"offer\": \"ROYAL FEAST\", \"price\": 500, \"quantity\": 1, \"rating\": 4.5, \"time\": 45, \"veg\": false}]',556.00,25.00,'UPI','23 Jul 2026, 11:29 am'),('ORD93505',24,'Kartik','Plot No 42, Hitech City, Hyderabad','Hyderabad','500081','[{\"id\": 2, \"name\": \"Paradise Biryani\", \"cuisine\": \"Hyderabadi, Mughlai\", \"rating\": 4.1, \"time\": 35, \"price\": 450, \"image\": \"images/Paradise_Biryani.jpg\", \"offer\": \"FREE DESSERT\", \"veg\": false, \"quantity\": 2}, {\"id\": 3, \"name\": \"Bawarchi\", \"cuisine\": \"Biryani, Tandoor\", \"rating\": 4.3, \"time\": 40, \"price\": 350, \"image\": \"images/Bawarchi_Biryani.jpg\", \"offer\": \"20% OFF\", \"veg\": false, \"quantity\": 1}]',1318.00,0.00,'UPI','28 Oct 2026, 2:13 pm'),('ORD935309',8,'Shankar','Plot No 42, Hitech City, Hyderabad','Hyderabad','500081','[{\"id\": 3, \"name\": \"Bawarchi\", \"cuisine\": \"Biryani, Tandoor\", \"rating\": 4.3, \"time\": 40, \"price\": 350, \"image\": \"images/Bawarchi_Biryani.jpg\", \"offer\": \"20% OFF\", \"veg\": false, \"quantity\": 1}]',373.00,0.00,'COD','24 Jul 2026, 11:43 am'),('ORD9668',1,'Bhagavanth','Plot No 42, Hitech City, Hyderabad','Hyderabad','500081','[{\"id\": 7, \"name\": \"Shah Ghouse\", \"cuisine\": \"Biryani, Kebabs\", \"rating\": 4.2, \"time\": 30, \"price\": 350, \"image\": \"images/Shah_Ghouse_Biryani.jpg\", \"offer\": \"FLAT 50 OFF\", \"veg\": false, \"quantity\": 1}]',373.00,0.00,'CARD','23 Jul 2026, 11:37 am'),('ORD998535',1,'Bhagavanth','Plot No 21, Ganapathi Center, Nidadavole','Nidadavole','534301','[{\"cuisine\": \"Hyderabadi, Mughlai\", \"id\": 2, \"image\": \"images/Paradise_Biryani.jpg\", \"name\": \"Paradise Biryani\", \"offer\": \"FREE DESSERT\", \"price\": 450, \"quantity\": 1, \"rating\": 4.1, \"time\": 35, \"veg\": false}]',359.50,25.00,'UPI','23 Jul 2026, 10:30 am');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `restaurants`
--

DROP TABLE IF EXISTS `restaurants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `restaurants` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `cuisine` varchar(150) NOT NULL,
  `rating` decimal(2,1) NOT NULL DEFAULT '4.0',
  `delivery_time` int NOT NULL DEFAULT '30',
  `price` int NOT NULL,
  `veg` tinyint(1) NOT NULL DEFAULT '0',
  `offer` varchar(100) DEFAULT '',
  `image_url` text NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `restaurants`
--

LOCK TABLES `restaurants` WRITE;
/*!40000 ALTER TABLE `restaurants` DISABLE KEYS */;
INSERT INTO `restaurants` VALUES (1,'Mehfil Biryani','Biryani, North Indian',4.4,25,300,0,'60% OFF','https://order-food-r5pb.onrender.com/api/images/Mehfil_Biryani.jpg','2026-11-19 17:12:41',0),(2,'Paradise Biryani','Hyderabadi, Mughlai',4.1,35,450,0,'FREE DESSERT','https://order-food-r5pb.onrender.com/api/images/Paradise_Biryani.jpg','2026-11-19 17:12:41',0),(3,'Bawarchi','Biryani, Tandoor',4.3,40,350,0,'20% OFF','https://order-food-r5pb.onrender.com/api/images/Bawarchi_Biryani.jpg','2026-11-19 17:12:41',0),(4,'Behrouz Biryani','Royal Biryani',4.5,45,500,0,'ROYAL FEAST','https://order-food-r5pb.onrender.com/api/images/Behrouz_Biryani.jpg','2026-11-19 17:12:41',0),(5,'Pista House','Haleem, Biryani',4.6,30,400,0,'SEASON SPECIAL','https://order-food-r5pb.onrender.com/api/images/Pista_House_Biryani.jpg','2026-11-19 17:12:41',0),(6,'Shadab Hotel','Mughlai, Biryani',4.4,35,300,0,'10% OFF','https://order-food-r5pb.onrender.com/api/images/Shadab_Hotel_Biryani.jpg','2026-11-19 17:12:41',0),(7,'Shah Ghouse','Biryani, Kebabs',4.2,30,350,0,'FLAT 50 OFF','https://order-food-r5pb.onrender.com/api/images/Shah_Ghouse_Biryani.jpg','2026-11-19 17:12:41',0),(8,'Kritunga','Rayalaseema, Spicy',4.0,40,300,0,'SPICY DEAL','https://order-food-r5pb.onrender.com/api/images/Kritunga_Biryani.jpg','2026-11-19 17:12:41',0),(9,'Pizza Hut','Pizzas, Italian',3.9,45,400,0,'ITEMS AT ₹179','https://order-food-r5pb.onrender.com/api/images/Pizza_Hut.jpg','2026-11-19 17:12:41',0),(10,'Domino\'s Pizza','Pizzas, Fast Food',4.2,30,300,1,'CHEESY REWARDS','https://order-food-r5pb.onrender.com/api/images/Dominos_Pizza.jpg','2026-11-19 17:12:41',0),(11,'Oven Story','Cheese Pizza',4.3,35,450,0,'50% OFF','https://order-food-r5pb.onrender.com/api/images/Oven_Story_Pizza.jpg','2026-11-19 17:12:41',0),(12,'La Pino\'z Pizza','Giant Slices',4.1,40,350,0,'BOGO FREE','https://order-food-r5pb.onrender.com/api/images/La_Pinoz_Pizza.jpg','2026-11-19 17:12:41',0),(13,'Mojo Pizza','Double Toppings',4.4,35,400,0,'FLAT ₹100 OFF','https://order-food-r5pb.onrender.com/api/images/Mojo_Pizza.jpg','2026-11-19 17:12:41',0),(14,'Papa John\'s','American Pizza',3.8,50,500,0,'FREE SIDES','https://order-food-r5pb.onrender.com/api/images/Papa_Johns_Pizza.jpg','2026-11-19 17:12:41',0),(15,'Burger King','Burgers, American',4.2,35,350,0,'FREE WHOPPER','https://order-food-r5pb.onrender.com/api/images/Burger_King_Burger.jpg','2026-11-19 17:12:41',0),(16,'McDonald\'s','Burgers, Fast Food',4.3,25,300,0,'MEAL DEALS','https://order-food-r5pb.onrender.com/api/images/McDonalds_Burger.jpg','2026-11-19 17:12:41',0),(17,'Wendy\'s','Burgers, Fries',4.0,30,400,0,'FLAT 20% OFF','https://order-food-r5pb.onrender.com/api/images/Wendys_Burger.jpg','2026-11-19 17:12:41',0),(18,'Leon\'s Burgers','Grilled Burgers',4.4,35,350,0,'FREE FRIES','https://order-food-r5pb.onrender.com/api/images/Leons_Burger.jpg','2026-11-19 17:12:41',0),(19,'The Burger Club','Club Burgers',3.9,40,300,0,'COMBO @ 199','https://order-food-r5pb.onrender.com/api/images/The_Burger_Club_Burger.jpg','2026-11-19 17:12:41',0),(20,'Subbayya Gari Hotel','Andhra Meals, Veg',4.8,20,250,1,'FLAT 20% OFF','https://order-food-r5pb.onrender.com/api/images/Subbayya_Gari_Hotel_meals.jpg','2026-11-19 17:12:41',0),(21,'Udipi Upahar','South Indian, Dosa',4.4,18,150,1,'60% OFF','https://order-food-r5pb.onrender.com/api/images/Udipi_Upahar_Dosa.jpg','2026-11-19 17:12:41',0),(22,'Chutneys','Dosa, Idli',4.5,25,300,1,'BREAKFAST SPL','https://order-food-r5pb.onrender.com/api/images/Chutneys_Idly.jpg','2026-11-19 17:12:41',0),(23,'Minerva Coffee Shop','Tiffins, Meals',4.6,30,350,1,'PURE GHEE','https://order-food-r5pb.onrender.com/api/images/Minerva_Coffee_Shop_meals.jpg','2026-11-19 17:12:41',0),(24,'A2B - Adyar Ananda','Sweets, Tiffins',4.2,25,250,1,'FAMILY PACK','https://order-food-r5pb.onrender.com/api/images/A2B_-_Adyar_Ananda_dosa.jpg','2026-11-19 17:12:41',0),(25,'Babai Hotel','Idli, Dosa',4.7,20,200,1,'LEGENDARY','https://order-food-r5pb.onrender.com/api/images/Babai_Hotel_dosa.jpg','2026-11-19 17:12:41',0),(26,'Saravana Bhavan','Tamil Meals',4.3,35,300,1,'AUTHENTIC','https://order-food-r5pb.onrender.com/api/images/Saravana_Bhavan_meals.jpg','2026-11-19 17:12:41',0),(27,'KFC','Fried Chicken',4.1,28,500,0,'FREE DELIVERY','https://order-food-r5pb.onrender.com/api/images/KFC_chicken.jpg','2026-11-19 17:12:41',0),(28,'Popeyes','Cajun Chicken',4.2,30,550,0,'NEW ARRIVAL','https://order-food-r5pb.onrender.com/api/images/Popeyes_Cajun_Chicken.jpg','2026-11-19 17:12:41',0),(29,'Empire Restaurant','Kebabs, Chicken',4.4,40,400,0,'LATE NIGHT','https://order-food-r5pb.onrender.com/api/images/Empire_Restaurant_Kebabs_Chicken.jpg','2026-11-19 17:12:41',0),(30,'Cream Stone','Ice Cream, Desserts',4.6,15,200,1,'40% OFF','https://order-food-r5pb.onrender.com/api/images/Cream_Stone_Icecream.jpg','2026-11-19 17:12:41',0),(31,'Baskin Robbins','31 Flavors',4.5,20,250,1,'30% OFF','https://order-food-r5pb.onrender.com/api/images/Baskin_Robbins_Icecream.jpg','2026-11-19 17:12:41',0),(32,'Ibaco','Ice Cream Cakes',4.7,15,300,1,'CELEBRATE','https://order-food-r5pb.onrender.com/api/images/Ibaco_Icecream.jpg','2026-11-19 17:12:41',0),(33,'Polar Bear','Sundaes',4.3,25,200,1,'BUY 1 GET 1','https://order-food-r5pb.onrender.com/api/images/Polar_Bear_Icecream.jpg','2026-11-19 17:12:41',0),(34,'Belgian Waffle','Waffles',4.5,20,250,1,'20% OFF','https://order-food-r5pb.onrender.com/api/images/Belgian_Waffle.jpg','2026-11-19 17:12:41',0),(35,'Starbucks','Coffee, Snacks',4.3,20,600,1,'10% OFF','https://order-food-r5pb.onrender.com/api/images/Starbucks_Coffee.jpg','2026-11-19 17:12:41',0),(36,'CCD','Cappuccino',4.0,25,250,1,'HANGOUT','https://order-food-r5pb.onrender.com/api/images/CCD_Cappuccino.jpg','2026-11-19 17:12:41',0),(37,'Third Wave Coffee','Artisan Coffee',4.5,20,400,1,'TRY NEW','https://order-food-r5pb.onrender.com/api/images/Third_Wave_Artisan_Coffee.jpg','2026-11-19 17:12:41',0),(38,'Tim Hortons','Coffee, Donuts',4.2,25,500,1,'CANADIAN','https://order-food-r5pb.onrender.com/api/images/Tim_Hortons_Coffie.jpg','2026-11-19 17:12:41',0),(39,'Wow! Momo','Tibetan, Momos',4.0,32,200,0,'ITEMS AT ₹99','https://order-food-r5pb.onrender.com/api/images/Tibetan_Momos.jpg','2026-11-19 17:12:41',0),(40,'Mainland China','Authentic Chinese',4.6,45,800,0,'FAMILY BUFFET','https://order-food-r5pb.onrender.com/api/images/Authentic_Chinese_Momos.jpg','2026-11-19 17:12:41',0),(41,'Beijing Bites','Noodles, Rice',4.1,35,300,0,'COMBO MEALS','https://order-food-r5pb.onrender.com/api/images/Beijing_Bites_Noodles_Rice.jpg','2026-11-19 17:12:41',0),(42,'Barbeque Nation','Grill, North Indian',4.5,50,1000,0,'FLAT ₹150 OFF','https://order-food-r5pb.onrender.com/api/images/Barbeque_Nation_Grill_North_Indian.jpg','2026-11-19 17:12:41',0),(43,'Absolute Barbecues','Buffet, Grill',4.4,55,900,0,'UNLIMITED','https://order-food-r5pb.onrender.com/api/images/Absolute_Barbecues_Buffet_Grill.jpg','2026-11-19 17:12:41',0),(44,'Taco Bell','Mexican, Tacos',3.8,40,300,0,'FREE DRINK','https://order-food-r5pb.onrender.com/api/images/Taco_Bell.jpg','2026-11-19 17:12:41',0),(45,'California Burrito','Healthy, Salads',4.6,25,400,1,'TRY NEW','https://order-food-r5pb.onrender.com/api/images/California_Burrito_Salad.jpg','2026-11-19 17:12:41',0),(46,'Subway','Subs, Salads',4.2,20,300,1,'FRESH','https://order-food-r5pb.onrender.com/api/images/Subway_Subs_Salads.jpg','2026-11-19 17:12:41',0),(47,'Dunkin\' Donuts','Donuts, Coffee',4.0,25,350,1,'BOX OF 6','https://order-food-r5pb.onrender.com/api/images/Dunkin_Donuts.jpg','2026-11-19 17:12:41',0),(48,'Haldiram\'s','Sweets, Chaat',4.3,30,250,1,'FESTIVE','https://order-food-r5pb.onrender.com/api/images/Haldirams_meals.jpg','2026-11-19 17:12:41',0),(49,'Faasos','Wraps, Rolls',4.1,30,200,0,'BUY 1 GET 1','https://order-food-r5pb.onrender.com/api/images/Faasos_Taco.jpg','2026-11-19 17:12:41',0),(50,'LunchBox','Homely Thalis',4.3,35,250,1,'HOME STYLE','https://order-food-r5pb.onrender.com/api/images/LunchBox_Meals.jpg','2026-11-19 17:12:41',0);
/*!40000 ALTER TABLE `restaurants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `saved_cards`
--

DROP TABLE IF EXISTS `saved_cards`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `saved_cards` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `card_number` varchar(20) NOT NULL,
  `expiry` varchar(10) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `saved_cards_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `saved_cards`
--

LOCK TABLES `saved_cards` WRITE;
/*!40000 ALTER TABLE `saved_cards` DISABLE KEYS */;
INSERT INTO `saved_cards` VALUES (1,1,'4532019283749182','12/28'),(2,1,'4532019283749182','12/28'),(3,8,'4532019283749182','12/28');
/*!40000 ALTER TABLE `saved_cards` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tracked_locations`
--

DROP TABLE IF EXISTS `tracked_locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tracked_locations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ip_address` varchar(64) NOT NULL,
  `username` varchar(80) DEFAULT NULL,
  `city` varchar(100) DEFAULT '-',
  `country` varchar(100) DEFAULT '-',
  `postal` varchar(30) DEFAULT '',
  `latitude` decimal(8,4) NOT NULL,
  `longitude` decimal(8,4) NOT NULL,
  `provider` varchar(150) DEFAULT 'Unknown',
  `connection_type` varchar(100) DEFAULT 'Broadband / Mobile',
  `timezone` varchar(80) DEFAULT 'Asia/Kolkata',
  `security_status` varchar(80) DEFAULT 'Clean (No Threats)',
  `device_type` varchar(50) DEFAULT 'Desktop',
  `os_name` varchar(80) DEFAULT 'Unknown',
  `browser_name` varchar(80) DEFAULT 'Unknown',
  `screen_lang` varchar(120) DEFAULT '',
  `battery_info` varchar(80) DEFAULT 'Unknown',
  `last_seen` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_coords` (`latitude`,`longitude`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tracked_locations`
--

LOCK TABLES `tracked_locations` WRITE;
/*!40000 ALTER TABLE `tracked_locations` DISABLE KEYS */;
INSERT INTO `tracked_locations` VALUES (1,'45.112.49.205','bhagavanth1','-','-','',17.4414,78.3828,'Unknown ISP','Broadband / Mobile','Asia/Kolkata','Clean (No Threats)','Desktop','MacOS','Chrome','1710 x 1107 px | Language: en-US','54% (Unplugged)','2026-11-20 07:23:22'),(2,'157.50.233.159',NULL,'Rajamahendravaram','India','533100',16.9090,81.6583,'Reliance Jio Infocomm Limited','Mobile / Broadband','Asia/Kolkata','Clean (No Threats)','Desktop','MacOS','Chrome','1710 x 1107 px | Language: en-US','85% (Unplugged)','2026-11-21 16:32:37'),(3,'157.50.233.159',NULL,'Rajamahendravaram','India','533100',16.9091,81.6586,'Reliance Jio Infocomm Limited','Mobile / Broadband','Asia/Kolkata','Clean (No Threats)','Desktop','MacOS','Chrome','1710 x 1107 px | Language: en-US','85% (Unplugged)','2026-11-21 16:33:57'),(4,'157.50.233.159',NULL,'Rajamahendravaram','India','533100',16.9092,81.6587,'Reliance Jio Infocomm Limited','Mobile / Broadband','Asia/Kolkata','Clean (No Threats)','Desktop','MacOS','Chrome','1710 x 1107 px | Language: en-US','84% (Unplugged)','2026-11-21 16:43:46'),(5,'157.50.233.159',NULL,'Rajamahendravaram','India','533100',16.9094,81.6587,'Reliance Jio Infocomm Limited','Mobile / Broadband','Asia/Kolkata','Clean (No Threats)','Desktop','MacOS','Chrome','1710 x 1107 px | Language: en-US','84% (Unplugged)','2026-11-21 16:44:48'),(6,'152.57.150.181',NULL,'Hyderabad','India','500001',17.4412,78.3827,'Reliance Jio Infocomm Limited','Mobile / Broadband','Asia/Kolkata','Clean (No Threats)','Mobile','Android','Chrome','343 x 762 px | Language: en-US','90% (Unplugged)','2026-12-11 04:55:53');
/*!40000 ALTER TABLE `tracked_locations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(10) NOT NULL,
  `dob` date NOT NULL,
  `password` varchar(255) NOT NULL,
  `cart_data` text,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `phone` (`phone`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Bhagavanth','K','bhagavanth1','bagavanth.kesari@bl.com','6305191306','1999-04-15','Srinu@123','[]'),(2,'Venkata','Bolla','venkatasudhakar','ven@gmail.com','7032654029','2026-07-07','Sudha@123','[]'),(4,'Naresh','U','nareshujjineni1','naresh@gmail.com','9231586280','2026-07-16','Nani@123','[]'),(8,'Shankar','U','shankar123','shankar.u@gmail.com','9876543210','2026-07-24','Shankar@123','[]'),(9,'Tavitiki','NaveenBabu','Naveen9542','naveenbabutavitithi@gmail.com','9542872160','1998-11-19','Naveen@9542','[]'),(21,'Coder','Hacker','FoodOrder','ethicalhacker0208@gmail.com','9163051913','2005-08-02','Coder@12','[]'),(24,'Kartik','Rao','Kartikrao511','kartikrao511@gmail.com','9049953052','1994-11-05','Ruffian511#','[]');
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

-- Dump completed on 2026-12-18 11:32:15
