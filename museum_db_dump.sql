CREATE DATABASE  IF NOT EXISTS `museum_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `museum_db`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: museum_db
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `ar_vr_assets`
--

DROP TABLE IF EXISTS `ar_vr_assets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ar_vr_assets` (
  `asset_id` int NOT NULL AUTO_INCREMENT,
  `artifact_id` int NOT NULL,
  `model_format` enum('GLTF','GLB','OBJ','USDZ') NOT NULL DEFAULT 'GLB',
  `file_path` varchar(255) NOT NULL,
  `scale_factor` decimal(4,2) DEFAULT '1.00',
  PRIMARY KEY (`asset_id`),
  UNIQUE KEY `artifact_id` (`artifact_id`),
  CONSTRAINT `ar_vr_assets_ibfk_1` FOREIGN KEY (`artifact_id`) REFERENCES `artifacts` (`artifact_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ar_vr_assets`
--

LOCK TABLES `ar_vr_assets` WRITE;
/*!40000 ALTER TABLE `ar_vr_assets` DISABLE KEYS */;
INSERT INTO `ar_vr_assets` VALUES (1,1,'GLB','models/vm_god_shiva__nataraja_final.glb',1.00),(2,2,'GLB','models/shiva.glb',0.80),(3,3,'GLB','models/brahma_statue.glb',1.00),(4,4,'GLB','models/ganesh.glb',1.00),(5,5,'GLB','models/indian_goddes_lakshmi_statue.glb',1.00),(6,6,'GLB','models/indian_statue_1.glb',1.00),(7,7,'GLB','models/indian_statue.glb',1.00),(8,8,'GLB','models/krishna.glb',1.00),(9,9,'GLB','models/lord_krishna_statue_3d_model_free.glb',1.00),(10,10,'GLB','models/maa_durga_statue.glb',1.00),(11,11,'GLB','models/maharaj.glb',1.00),(12,12,'GLB','models/naga.glb',1.00),(13,16,'GLB','models/hanumaan_ji_003.glb',0.65),(18,17,'GLB','models/maa_laxmi_001.glb',0.65),(23,18,'GLB','models/somaskanda_14th_or_15th_c_ce.glb',0.60),(28,19,'GLB','models/lord_ganesha_statue.glb',0.65);
/*!40000 ALTER TABLE `ar_vr_assets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `artifacts`
--

DROP TABLE IF EXISTS `artifacts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `artifacts` (
  `artifact_id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(150) NOT NULL,
  `origin_region` varchar(100) DEFAULT NULL,
  `discovery_year` int DEFAULT NULL,
  `era_id` int DEFAULT NULL,
  `gallery_id` int DEFAULT NULL,
  `is_on_display` tinyint(1) DEFAULT '1',
  `view_count` int DEFAULT '0',
  PRIMARY KEY (`artifact_id`),
  KEY `era_id` (`era_id`),
  KEY `gallery_id` (`gallery_id`),
  CONSTRAINT `artifacts_ibfk_1` FOREIGN KEY (`era_id`) REFERENCES `historical_eras` (`era_id`) ON DELETE SET NULL,
  CONSTRAINT `artifacts_ibfk_2` FOREIGN KEY (`gallery_id`) REFERENCES `galleries` (`gallery_id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `artifacts`
--

LOCK TABLES `artifacts` WRITE;
/*!40000 ALTER TABLE `artifacts` DISABLE KEYS */;
INSERT INTO `artifacts` VALUES (1,'Nataraja Bronze Statue','Thanjavur, Tamil Nadu',1968,1,1,1,43),(2,'Lord Shiva in Dhyana Mudra','Varanasi / North India',1975,2,2,1,45),(3,'Lord Brahma Statue','Rajasthan / Gujarat',1968,1,1,1,7),(4,'Lord Ganesha Sculpture','Karnataka',1982,1,1,1,3),(5,'Goddess Lakshmi Statue','Tamil Nadu',1974,1,1,1,4),(6,'Ancient Indian Deity Sculpture I','Madhya Pradesh',1955,1,1,1,3),(7,'Ancient Indian Deity Sculpture II','Bengal / Bihar',1962,1,1,1,3),(8,'Lord Krishna Playing Flute','Hampi, Karnataka',1989,2,1,1,3),(9,'Lord Krishna Classical Icon','Uttar Pradesh',1970,2,1,1,2),(10,'Maa Durga Mahishasuramardini','Kanchipuram, Tamil Nadu',1965,1,1,1,2),(11,'Chhatrapati Shivaji Maharaj Icon','Maharashtra',1995,2,1,1,3),(12,'Naga Devata Serpentine Sculpture','Banavasi, Karnataka',1980,1,1,1,3),(16,'Veera Hanumaan Temple Idol','Hampi, Karnataka',NULL,2,2,1,14),(17,'Goddess Mahalakshmi Shrine Relic','Thanjavur, Tamil Nadu',NULL,1,1,1,18),(18,'Somaskanda Shiva Family Group','Kanchipuram, Tamil Nadu',NULL,1,1,1,26),(19,'Siddhi Vinayaka Temple Sculpture','Belur, Karnataka',NULL,2,2,1,21);
/*!40000 ALTER TABLE `artifacts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `conservation_logs`
--

DROP TABLE IF EXISTS `conservation_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conservation_logs` (
  `log_id` int NOT NULL AUTO_INCREMENT,
  `artifact_id` int NOT NULL,
  `curator_name` varchar(100) NOT NULL,
  `action_type` enum('RESTORATION','CONDITION_CHECK','METADATA_UPDATE') DEFAULT 'CONDITION_CHECK',
  `notes` text,
  `logged_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`log_id`),
  KEY `artifact_id` (`artifact_id`),
  CONSTRAINT `conservation_logs_ibfk_1` FOREIGN KEY (`artifact_id`) REFERENCES `artifacts` (`artifact_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conservation_logs`
--

LOCK TABLES `conservation_logs` WRITE;
/*!40000 ALTER TABLE `conservation_logs` DISABLE KEYS */;
INSERT INTO `conservation_logs` VALUES (1,1,'KRISHNA','CONDITION_CHECK','Bronze patina cleaned ','2026-11-29 03:38:29'),(2,1,'KRISHNA','CONDITION_CHECK','hi','2026-11-29 03:38:58'),(3,1,'KRISHNA','RESTORATION','hi','2026-11-29 03:39:11');
/*!40000 ALTER TABLE `conservation_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedback`
--

DROP TABLE IF EXISTS `feedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedback` (
  `feedback_id` int NOT NULL AUTO_INCREMENT,
  `visitor_id` int NOT NULL,
  `artifact_id` int NOT NULL,
  `rating` tinyint NOT NULL,
  `comments` text,
  `submitted_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `comment` text,
  PRIMARY KEY (`feedback_id`),
  KEY `visitor_id` (`visitor_id`),
  KEY `artifact_id` (`artifact_id`),
  CONSTRAINT `feedback_ibfk_1` FOREIGN KEY (`visitor_id`) REFERENCES `visitors` (`visitor_id`) ON DELETE CASCADE,
  CONSTRAINT `feedback_ibfk_2` FOREIGN KEY (`artifact_id`) REFERENCES `artifacts` (`artifact_id`) ON DELETE CASCADE,
  CONSTRAINT `feedback_chk_1` CHECK ((`rating` between 1 and 5))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedback`
--

LOCK TABLES `feedback` WRITE;
/*!40000 ALTER TABLE `feedback` DISABLE KEYS */;
/*!40000 ALTER TABLE `feedback` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `galleries`
--

DROP TABLE IF EXISTS `galleries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `galleries` (
  `gallery_id` int NOT NULL AUTO_INCREMENT,
  `gallery_name` varchar(100) NOT NULL,
  `theme` varchar(100) DEFAULT NULL,
  `virtual_environment_url` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`gallery_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `galleries`
--

LOCK TABLES `galleries` WRITE;
/*!40000 ALTER TABLE `galleries` DISABLE KEYS */;
INSERT INTO `galleries` VALUES (1,'South Indian Metallurgy Hall','Ancient Bronze & Metal Craft','images/museum_360.jpg'),(2,'Imperial Sculpture Court','Classical Stone Sculptures & Relics','images/museum_360.jpg');
/*!40000 ALTER TABLE `galleries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `historical_eras`
--

DROP TABLE IF EXISTS `historical_eras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `historical_eras` (
  `era_id` int NOT NULL AUTO_INCREMENT,
  `era_name` varchar(100) NOT NULL,
  `start_century` varchar(50) DEFAULT NULL,
  `end_century` varchar(50) DEFAULT NULL,
  `description` text,
  PRIMARY KEY (`era_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historical_eras`
--

LOCK TABLES `historical_eras` WRITE;
/*!40000 ALTER TABLE `historical_eras` DISABLE KEYS */;
INSERT INTO `historical_eras` VALUES (1,'Chola Dynasty','9th Century CE','13th Century CE','Celebrated for monumental bronze casting and temple architecture'),(2,'Vijayanagara Empire','14th Century CE','17th Century CE','Renowned for South Indian classical arts, stone carvings, and Hampi monuments');
/*!40000 ALTER TABLE `historical_eras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `interaction_logs`
--

DROP TABLE IF EXISTS `interaction_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `interaction_logs` (
  `log_id` bigint NOT NULL AUTO_INCREMENT,
  `visitor_id` int DEFAULT NULL,
  `artifact_id` int NOT NULL,
  `mode` enum('AR_SCAN','VR_EXHIBIT') NOT NULL,
  `dwell_time_seconds` int DEFAULT '0',
  `interaction_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`log_id`),
  KEY `visitor_id` (`visitor_id`),
  KEY `artifact_id` (`artifact_id`),
  CONSTRAINT `interaction_logs_ibfk_1` FOREIGN KEY (`visitor_id`) REFERENCES `visitors` (`visitor_id`) ON DELETE SET NULL,
  CONSTRAINT `interaction_logs_ibfk_2` FOREIGN KEY (`artifact_id`) REFERENCES `artifacts` (`artifact_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=137 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `interaction_logs`
--

LOCK TABLES `interaction_logs` WRITE;
/*!40000 ALTER TABLE `interaction_logs` DISABLE KEYS */;
INSERT INTO `interaction_logs` VALUES (1,NULL,1,'AR_SCAN',20,'2026-11-01 07:06:18'),(2,NULL,2,'AR_SCAN',20,'2026-11-01 07:07:23'),(3,NULL,1,'AR_SCAN',20,'2026-11-01 07:07:43'),(4,NULL,1,'AR_SCAN',20,'2026-11-01 07:07:49'),(5,NULL,2,'AR_SCAN',20,'2026-11-01 07:07:55'),(6,NULL,2,'AR_SCAN',20,'2026-11-01 07:12:10'),(7,NULL,2,'AR_SCAN',20,'2026-11-01 07:12:13'),(8,NULL,1,'AR_SCAN',20,'2026-11-01 07:12:18'),(9,NULL,2,'AR_SCAN',20,'2026-11-01 07:12:48'),(10,NULL,1,'VR_EXHIBIT',45,'2026-11-01 07:17:38'),(11,NULL,2,'AR_SCAN',20,'2026-11-01 07:19:10'),(13,NULL,1,'VR_EXHIBIT',45,'2026-11-01 07:26:03'),(14,NULL,2,'AR_SCAN',20,'2026-11-01 07:29:37'),(15,NULL,1,'VR_EXHIBIT',45,'2026-11-01 07:31:13'),(16,NULL,1,'VR_EXHIBIT',45,'2026-11-01 07:31:29'),(17,NULL,2,'AR_SCAN',20,'2026-11-01 07:39:47'),(18,NULL,1,'AR_SCAN',20,'2026-11-01 07:40:02'),(19,NULL,2,'AR_SCAN',20,'2026-11-01 07:40:21'),(20,NULL,2,'AR_SCAN',20,'2026-11-01 07:41:17'),(21,NULL,2,'VR_EXHIBIT',45,'2026-11-01 09:23:11'),(22,NULL,2,'AR_SCAN',20,'2026-11-01 09:28:13'),(23,NULL,2,'AR_SCAN',20,'2026-11-01 09:30:26'),(24,NULL,1,'AR_SCAN',20,'2026-11-01 10:03:54'),(25,NULL,2,'AR_SCAN',20,'2026-11-01 10:05:33'),(26,NULL,2,'AR_SCAN',20,'2026-11-01 10:06:40'),(27,NULL,2,'AR_SCAN',20,'2026-11-01 10:06:53'),(28,NULL,2,'AR_SCAN',20,'2026-11-01 10:13:00'),(29,NULL,2,'AR_SCAN',20,'2026-11-01 10:13:15'),(30,NULL,2,'AR_SCAN',20,'2026-11-01 10:13:24'),(31,NULL,1,'AR_SCAN',20,'2026-11-01 10:14:34'),(32,NULL,1,'AR_SCAN',20,'2026-11-01 10:23:58'),(33,NULL,2,'AR_SCAN',20,'2026-11-01 11:37:58'),(34,NULL,2,'AR_SCAN',20,'2026-11-01 12:28:34'),(35,NULL,1,'AR_SCAN',20,'2026-11-01 12:29:13'),(36,NULL,2,'AR_SCAN',20,'2026-11-01 12:38:48'),(37,NULL,1,'AR_SCAN',20,'2026-11-01 12:40:55'),(38,NULL,2,'AR_SCAN',20,'2026-11-01 12:41:05'),(39,NULL,1,'AR_SCAN',20,'2026-11-01 12:46:57'),(40,NULL,1,'AR_SCAN',20,'2026-11-01 13:17:17'),(41,NULL,2,'AR_SCAN',20,'2026-11-01 13:17:49'),(42,NULL,3,'AR_SCAN',20,'2026-11-01 13:17:59'),(43,NULL,4,'AR_SCAN',20,'2026-11-01 13:18:16'),(44,NULL,5,'AR_SCAN',20,'2026-11-01 13:18:45'),(45,NULL,6,'AR_SCAN',20,'2026-11-01 13:19:02'),(46,NULL,7,'AR_SCAN',20,'2026-11-01 13:19:37'),(47,NULL,8,'AR_SCAN',20,'2026-11-01 13:20:08'),(48,NULL,2,'VR_EXHIBIT',45,'2026-11-01 13:20:34'),(49,NULL,10,'AR_SCAN',20,'2026-11-01 13:23:14'),(50,NULL,11,'AR_SCAN',20,'2026-11-01 13:23:48'),(51,NULL,11,'AR_SCAN',20,'2026-11-01 13:24:30'),(52,NULL,1,'AR_SCAN',20,'2026-11-01 13:27:19'),(53,NULL,2,'AR_SCAN',20,'2026-11-01 13:27:50'),(54,NULL,3,'AR_SCAN',20,'2026-11-01 13:28:00'),(55,NULL,3,'AR_SCAN',20,'2026-11-01 13:28:13'),(56,NULL,1,'AR_SCAN',20,'2026-11-01 13:30:51'),(57,NULL,1,'AR_SCAN',20,'2026-11-23 05:01:35'),(58,NULL,2,'AR_SCAN',20,'2026-11-23 05:01:45'),(59,NULL,2,'VR_EXHIBIT',45,'2026-11-23 05:01:55'),(60,NULL,11,'AR_SCAN',20,'2026-11-23 05:02:19'),(61,NULL,2,'VR_EXHIBIT',45,'2026-11-23 05:03:42'),(62,NULL,2,'VR_EXHIBIT',45,'2026-11-25 07:53:54'),(63,NULL,2,'VR_EXHIBIT',45,'2026-11-26 07:15:49'),(64,NULL,1,'AR_SCAN',20,'2026-11-26 07:17:46'),(65,NULL,2,'VR_EXHIBIT',45,'2026-11-26 07:19:13'),(66,NULL,2,'VR_EXHIBIT',45,'2026-11-26 07:19:20'),(67,NULL,1,'AR_SCAN',20,'2026-11-26 07:19:40'),(68,NULL,2,'AR_SCAN',20,'2026-11-26 07:20:03'),(69,NULL,3,'AR_SCAN',20,'2026-11-26 07:20:14'),(70,NULL,4,'AR_SCAN',20,'2026-11-26 07:20:25'),(71,NULL,5,'AR_SCAN',20,'2026-11-26 07:20:55'),(72,NULL,6,'AR_SCAN',20,'2026-11-26 07:21:06'),(73,NULL,7,'AR_SCAN',20,'2026-11-26 07:21:19'),(74,NULL,8,'AR_SCAN',20,'2026-11-26 07:21:34'),(75,NULL,9,'AR_SCAN',20,'2026-11-26 07:22:06'),(76,NULL,2,'VR_EXHIBIT',45,'2026-11-26 07:23:18'),(77,NULL,1,'AR_SCAN',20,'2026-11-26 07:31:09'),(78,NULL,5,'AR_SCAN',20,'2026-11-26 07:36:49'),(79,NULL,1,'VR_EXHIBIT',45,'2026-11-26 08:16:55'),(80,NULL,1,'VR_EXHIBIT',45,'2026-11-26 08:17:03'),(81,NULL,1,'VR_EXHIBIT',45,'2026-11-26 08:17:10'),(82,NULL,1,'VR_EXHIBIT',45,'2026-11-26 08:17:16'),(83,NULL,1,'VR_EXHIBIT',45,'2026-11-26 08:17:29'),(84,NULL,1,'VR_EXHIBIT',45,'2026-11-26 08:17:42'),(85,NULL,1,'VR_EXHIBIT',45,'2026-11-26 08:17:48'),(86,NULL,2,'VR_EXHIBIT',45,'2026-11-29 02:50:44'),(87,NULL,1,'VR_EXHIBIT',45,'2026-11-29 02:51:26'),(88,NULL,12,'VR_EXHIBIT',45,'2026-11-29 02:51:28'),(89,NULL,2,'VR_EXHIBIT',45,'2026-11-29 02:54:39'),(90,NULL,1,'VR_EXHIBIT',45,'2026-11-29 02:58:04'),(91,NULL,1,'VR_EXHIBIT',45,'2026-11-29 03:00:21'),(92,NULL,1,'VR_EXHIBIT',45,'2026-11-29 03:34:11'),(93,NULL,1,'VR_EXHIBIT',45,'2026-11-29 03:35:38'),(94,NULL,1,'VR_EXHIBIT',45,'2026-11-29 03:36:26'),(95,11,1,'AR_SCAN',20,'2026-11-29 05:30:38'),(96,1,1,'VR_EXHIBIT',45,'2026-11-29 05:42:10'),(97,1,2,'VR_EXHIBIT',45,'2026-11-29 05:42:22'),(98,1,2,'AR_SCAN',20,'2026-11-29 05:42:37'),(99,11,2,'AR_SCAN',20,'2026-11-29 05:44:47'),(100,11,2,'VR_EXHIBIT',45,'2026-11-29 05:45:05'),(101,11,2,'AR_SCAN',20,'2026-11-29 05:45:17'),(102,11,2,'VR_EXHIBIT',45,'2026-11-29 05:45:22'),(103,11,12,'AR_SCAN',20,'2026-11-29 05:49:33'),(104,11,2,'VR_EXHIBIT',45,'2026-11-29 05:49:45'),(105,11,3,'VR_EXHIBIT',45,'2026-11-29 05:49:53'),(106,11,4,'VR_EXHIBIT',45,'2026-11-29 05:49:55'),(107,11,5,'VR_EXHIBIT',45,'2026-11-29 05:50:01'),(108,11,6,'VR_EXHIBIT',45,'2026-11-29 05:50:03'),(109,11,7,'VR_EXHIBIT',45,'2026-11-29 05:50:06'),(110,11,8,'VR_EXHIBIT',45,'2026-11-29 05:50:11'),(111,1,1,'VR_EXHIBIT',45,'2026-11-29 06:54:36'),(112,1,1,'VR_EXHIBIT',45,'2026-11-29 07:01:39'),(113,11,1,'AR_SCAN',20,'2026-11-29 08:32:31'),(114,11,1,'AR_SCAN',20,'2026-11-29 16:54:09'),(115,11,9,'AR_SCAN',20,'2026-11-29 16:54:51'),(116,11,3,'AR_SCAN',20,'2026-11-29 16:55:03'),(120,11,10,'AR_SCAN',20,'2026-11-29 16:57:09'),(121,11,18,'AR_SCAN',20,'2026-11-29 16:57:23'),(129,11,1,'AR_SCAN',20,'2026-11-29 17:05:25'),(130,11,12,'AR_SCAN',20,'2026-11-29 17:05:35'),(131,11,19,'AR_SCAN',20,'2026-11-29 17:05:59'),(132,11,16,'AR_SCAN',20,'2026-11-29 17:06:19'),(133,11,16,'AR_SCAN',20,'2026-11-29 17:06:33'),(134,11,1,'AR_SCAN',20,'2026-11-29 17:10:42'),(135,11,2,'AR_SCAN',20,'2026-11-29 17:12:24'),(136,11,3,'AR_SCAN',20,'2026-11-29 17:14:20');
/*!40000 ALTER TABLE `interaction_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `view_top_artifacts`
--

DROP TABLE IF EXISTS `view_top_artifacts`;
/*!50001 DROP VIEW IF EXISTS `view_top_artifacts`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `view_top_artifacts` AS SELECT 
 1 AS `artifact_id`,
 1 AS `title`,
 1 AS `gallery_name`,
 1 AS `era_name`,
 1 AS `view_count`,
 1 AS `model_path`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `virtual_tours`
--

DROP TABLE IF EXISTS `virtual_tours`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `virtual_tours` (
  `booking_id` int NOT NULL AUTO_INCREMENT,
  `visitor_id` int NOT NULL,
  `gallery_id` int NOT NULL,
  `tour_date` date NOT NULL,
  `tour_slot` enum('Morning','Afternoon','Evening') NOT NULL,
  `status` enum('CONFIRMED','CANCELLED') DEFAULT 'CONFIRMED',
  PRIMARY KEY (`booking_id`),
  UNIQUE KEY `unique_booking` (`visitor_id`,`gallery_id`,`tour_date`,`tour_slot`),
  KEY `gallery_id` (`gallery_id`),
  CONSTRAINT `virtual_tours_ibfk_1` FOREIGN KEY (`visitor_id`) REFERENCES `visitors` (`visitor_id`) ON DELETE CASCADE,
  CONSTRAINT `virtual_tours_ibfk_2` FOREIGN KEY (`gallery_id`) REFERENCES `galleries` (`gallery_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `virtual_tours`
--

LOCK TABLES `virtual_tours` WRITE;
/*!40000 ALTER TABLE `virtual_tours` DISABLE KEYS */;
INSERT INTO `virtual_tours` VALUES (4,11,1,'2026-11-30','Morning','CONFIRMED');
/*!40000 ALTER TABLE `virtual_tours` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `visitors`
--

DROP TABLE IF EXISTS `visitors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `visitors` (
  `visitor_id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `registered_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`visitor_id`),
  UNIQUE KEY `email` (`email`),
  CONSTRAINT `chk_valid_visitor_email` CHECK (regexp_like(`email`,_utf8mb4'^[a-zA-Z0-9._%+-]{3,}@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}$'))
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `visitors`
--

LOCK TABLES `visitors` WRITE;
/*!40000 ALTER TABLE `visitors` DISABLE KEYS */;
INSERT INTO `visitors` VALUES (1,'Guest Explorer','guest.explorer@museum.org',NULL,'2026-11-29 04:17:53'),(10,'Krishna r','ktr6361794043@gmail.com',NULL,'2026-11-29 04:32:43'),(11,'krishna rrr','ktr7483525314@gmail.com','23cc7fe94f3f83f76f4f4b96c19388e6:12be2ec0f87825d1660239ca3d67953611ff1b0a6b4c108eede81698c8a7a974b93bb4ba18ef1c093d78cbfb39b14a943c6b1a1bb8329ccc73085a29d9e55555','2026-11-29 05:29:15');
/*!40000 ALTER TABLE `visitors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `view_top_artifacts`
--

/*!50001 DROP VIEW IF EXISTS `view_top_artifacts`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_top_artifacts` AS select `a`.`artifact_id` AS `artifact_id`,`a`.`title` AS `title`,`g`.`gallery_name` AS `gallery_name`,`e`.`era_name` AS `era_name`,`a`.`view_count` AS `view_count`,`m`.`file_path` AS `model_path` from (((`artifacts` `a` left join `galleries` `g` on((`a`.`gallery_id` = `g`.`gallery_id`))) left join `historical_eras` `e` on((`a`.`era_id` = `e`.`era_id`))) left join `ar_vr_assets` `m` on((`a`.`artifact_id` = `m`.`artifact_id`))) order by `a`.`view_count` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-29 23:07:26
