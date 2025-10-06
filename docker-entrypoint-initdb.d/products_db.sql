-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: products_db
-- ------------------------------------------------------
-- Server version	8.0.42

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Rice Bowl'),(2,'Dessert'),(3,'Ala Carte - Round Tub'),(4,'Ala Carte - Rectangle Tub'),(5,'Limited Rules'),(6,'Unlimited Rates');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products_online`
--

DROP TABLE IF EXISTS `products_online`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products_online` (
  `id` int NOT NULL AUTO_INCREMENT,
  `image_url` text,
  `category_id` int DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `stock` int DEFAULT '0',
  `price` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `description` text,
  PRIMARY KEY (`id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `products_online_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products_online`
--

LOCK TABLES `products_online` WRITE;
/*!40000 ALTER TABLE `products_online` DISABLE KEYS */;
INSERT INTO `products_online` VALUES (1,'/uploads/1752226757611.jfif',1,'Kimchi Rice',10,100.00,'2025-07-11 09:39:17',NULL),(2,'/uploads/1752234355717.png',2,'Oreo Cheesecake Cup',9,70.00,'2025-07-11 11:45:55',NULL),(3,'/uploads/1754140306672.jfif',3,'Japchae',10,100.00,'2025-08-02 13:11:46',NULL),(4,'/uploads/1754140465014.jfif',3,'Fish Cake',10,100.00,'2025-08-02 13:14:25',NULL),(5,'/uploads/1754140508662.jfif',3,'Tteokbokki',10,100.00,'2025-08-02 13:15:08',NULL),(6,'/uploads/1754140577032.jfif',3,'Kimchi',10,100.00,'2025-08-02 13:16:17',NULL),(7,'/uploads/1754140611956.jfif',3,'Sweet Potato',9,100.00,'2025-08-02 13:16:51',NULL),(8,'/uploads/1754140643460.jfif',3,'Sweet Peanut',7,100.00,'2025-08-02 13:17:23',NULL),(9,'/uploads/1754140781867.jfif',4,'Radish Salad',10,150.00,'2025-08-02 13:19:41',NULL),(10,'/uploads/1754140827494.jfif',4,'Corn',0,150.00,'2025-08-02 13:20:27',NULL),(11,'/uploads/1758548073990.png',4,'Bean Sprout',1,150.00,'2025-08-02 13:20:51',NULL),(12,'/uploads/1754140879274.jfif',4,'Cucumber Kimchi',0,150.00,'2025-08-02 13:21:19',NULL),(13,'/uploads/1754264567855.jfif',4,'Potato Marble',10,150.00,'2025-08-02 13:21:45',NULL),(14,'/uploads/1754492772486.jfif',5,'Limited Pork',6,369.00,'2025-08-06 15:06:12','80 grams of plain pork, 80 grams of spicy bulgogi, 8 single servings of sides');
/*!40000 ALTER TABLE `products_online` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products_onsite`
--

DROP TABLE IF EXISTS `products_onsite`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products_onsite` (
  `id` int NOT NULL AUTO_INCREMENT,
  `image_url` text,
  `category_id` int DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `stock` int DEFAULT '0',
  `price` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `description` text,
  PRIMARY KEY (`id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `products_onsite_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products_onsite`
--

LOCK TABLES `products_onsite` WRITE;
/*!40000 ALTER TABLE `products_onsite` DISABLE KEYS */;
INSERT INTO `products_onsite` VALUES (1,'/uploads/1752448671882.jfif',1,'Kimchi Rice',0,100.00,'2025-07-13 23:17:51',NULL),(2,'/uploads/1754264611991.jfif',2,'Oreo Cheesecake Cup',4,70.00,'2025-08-02 02:12:45',NULL),(3,'/uploads/1754478053951.jfif',5,'Limited Pork',7,369.00,'2025-08-06 11:00:53','80 grams of plain pork, 80 grams of spicy bulgogi, 8 single servings of sides'),(4,'/uploads/1754580245627.jfif',6,'Unlimited Pork',8,399.00,'2025-08-07 15:24:06','Plain Pork, Spicy Bulgogi, Rice, Lettuce, Bean Sprout, cucumber Kimchi, Kimchi, Japchae, Potato Marble, Radish Salad, Tteokbokki, Fishcake, Corn, Sweet Potato');
/*!40000 ALTER TABLE `products_onsite` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-05 19:31:40
