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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ar_vr_assets`
--

LOCK TABLES `ar_vr_assets` WRITE;
/*!40000 ALTER TABLE `ar_vr_assets` DISABLE KEYS */;
INSERT INTO `ar_vr_assets` VALUES (1,1,'GLB','models/vm_god_shiva__nataraja_final.glb',1.00),(2,2,'GLB','models/shiva.glb',0.80);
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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `artifacts`
--

LOCK TABLES `artifacts` WRITE;
/*!40000 ALTER TABLE `artifacts` DISABLE KEYS */;
INSERT INTO `artifacts` VALUES (1,'Nataraja Bronze Statue','Thanjavur, Tamil Nadu',1968,1,1,1,9),(2,'Lord Shiva in Dhyana Mudra','Varanasi / North India',1975,2,2,1,13);
/*!40000 ALTER TABLE `artifacts` ENABLE KEYS */;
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
  PRIMARY KEY (`feedback_id`),
  KEY `visitor_id` (`visitor_id`),
  KEY `artifact_id` (`artifact_id`),
  CONSTRAINT `feedback_ibfk_1` FOREIGN KEY (`visitor_id`) REFERENCES `visitors` (`visitor_id`) ON DELETE CASCADE,
  CONSTRAINT `feedback_ibfk_2` FOREIGN KEY (`artifact_id`) REFERENCES `artifacts` (`artifact_id`) ON DELETE CASCADE,
  CONSTRAINT `feedback_chk_1` CHECK ((`rating` between 1 and 5))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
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
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `interaction_logs`
--

LOCK TABLES `interaction_logs` WRITE;
/*!40000 ALTER TABLE `interaction_logs` DISABLE KEYS */;
INSERT INTO `interaction_logs` VALUES (1,1,1,'AR_SCAN',20,'2026-11-01 07:06:18'),(2,1,2,'AR_SCAN',20,'2026-11-01 07:07:23'),(3,1,1,'AR_SCAN',20,'2026-11-01 07:07:43'),(4,1,1,'AR_SCAN',20,'2026-11-01 07:07:49'),(5,1,2,'AR_SCAN',20,'2026-11-01 07:07:55'),(6,1,2,'AR_SCAN',20,'2026-11-01 07:12:10'),(7,1,2,'AR_SCAN',20,'2026-11-01 07:12:13'),(8,1,1,'AR_SCAN',20,'2026-11-01 07:12:18'),(9,1,2,'AR_SCAN',20,'2026-11-01 07:12:48'),(10,1,1,'VR_EXHIBIT',45,'2026-11-01 07:17:38'),(11,1,2,'AR_SCAN',20,'2026-11-01 07:19:10'),(13,1,1,'VR_EXHIBIT',45,'2026-11-01 07:26:03'),(14,1,2,'AR_SCAN',20,'2026-11-01 07:29:37'),(15,1,1,'VR_EXHIBIT',45,'2026-11-01 07:31:13'),(16,1,1,'VR_EXHIBIT',45,'2026-11-01 07:31:29'),(17,1,2,'AR_SCAN',20,'2026-11-01 07:39:47'),(18,1,1,'AR_SCAN',20,'2026-11-01 07:40:02'),(19,1,2,'AR_SCAN',20,'2026-11-01 07:40:21'),(20,1,2,'AR_SCAN',20,'2026-11-01 07:41:17'),(21,1,2,'VR_EXHIBIT',45,'2026-11-01 09:23:11'),(22,1,2,'AR_SCAN',20,'2026-11-01 09:28:13'),(23,1,2,'AR_SCAN',20,'2026-11-01 09:30:26');
/*!40000 ALTER TABLE `interaction_logs` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `after_interaction_insert` AFTER INSERT ON `interaction_logs` FOR EACH ROW BEGIN
    UPDATE Artifacts
    SET view_count = view_count + 1
    WHERE artifact_id = NEW.artifact_id;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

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
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `virtual_tours`
--

LOCK TABLES `virtual_tours` WRITE;
/*!40000 ALTER TABLE `virtual_tours` DISABLE KEYS */;
INSERT INTO `virtual_tours` VALUES (1,1,1,'2026-11-02','Morning','CONFIRMED');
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
  `registered_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`visitor_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `visitors`
--

LOCK TABLES `visitors` WRITE;
/*!40000 ALTER TABLE `visitors` DISABLE KEYS */;
INSERT INTO `visitors` VALUES (1,'Arjun Sharma','arjun@example.com','2026-10-30 15:46:16');
/*!40000 ALTER TABLE `visitors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'museum_db'
--
/*!50003 DROP PROCEDURE IF EXISTS `BookVirtualTour` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `BookVirtualTour`(
    IN p_visitor_id INT,
    IN p_gallery_id INT,
    IN p_date DATE,
    IN p_slot VARCHAR(20)
)
BEGIN
    DECLARE current_bookings INT DEFAULT 0;

    START TRANSACTION;

    SELECT COUNT(*) INTO current_bookings
    FROM Virtual_Tours
    WHERE gallery_id = p_gallery_id 
      AND tour_date = p_date 
      AND tour_slot = p_slot 
      AND status = 'CONFIRMED'
    FOR UPDATE;

    IF current_bookings < 30 THEN
        INSERT INTO Virtual_Tours (visitor_id, gallery_id, tour_date, tour_slot)
        VALUES (p_visitor_id, p_gallery_id, p_date, p_slot);
        COMMIT;
        SELECT 'Booking Confirmed' AS message, LAST_INSERT_ID() AS booking_id;
    ELSE
        ROLLBACK;
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Selected tour slot is fully booked';
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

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

-- Dump completed on 2026-11-01 15:23:53
