CREATE DATABASE  IF NOT EXISTS `smart_home_system` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `smart_home_system`;
-- MySQL dump 10.13  Distrib 8.0.44, for macos15 (arm64)
--
-- Host: 127.0.0.1    Database: smart_home_system
-- ------------------------------------------------------
-- Server version	8.4.7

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
-- Table structure for table `Alert`
--

DROP TABLE IF EXISTS `Alert`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Alert` (
  `alert_id` int NOT NULL AUTO_INCREMENT,
  `device_id` int NOT NULL,
  `timestamp` datetime NOT NULL,
  `level` varchar(20) NOT NULL,
  `message` text NOT NULL,
  PRIMARY KEY (`alert_id`),
  KEY `device_id` (`device_id`),
  KEY `idx_alert_level` (`level`),
  CONSTRAINT `alert_ibfk_1` FOREIGN KEY (`device_id`) REFERENCES `Device` (`device_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Alert`
--

LOCK TABLES `Alert` WRITE;
/*!40000 ALTER TABLE `Alert` DISABLE KEYS */;
INSERT INTO `Alert` VALUES (1,1,'2025-11-05 10:05:00','Warning','Temperature exceeded 26°C in Living Room'),(2,4,'2025-11-05 09:46:00','Critical','Smoke detected in Kitchen'),(3,6,'2025-11-05 22:33:12','Info','RFID detected: Ali Entered the house.'),(4,6,'2025-11-05 22:33:22','Info','RFID detected: Ali Exited the house.'),(5,6,'2025-11-05 22:33:32','Info','RFID detected: Sara Exited the house.'),(6,6,'2025-11-05 22:33:42','Info','RFID detected: Sara Exited the house.'),(7,6,'2025-11-05 22:33:52','Info','RFID detected: Sara Exited the house.'),(8,6,'2025-11-05 22:34:02','Info','RFID detected: Ali Entered the house.'),(9,6,'2025-11-05 22:34:12','Info','RFID detected: Ali Entered the house.'),(10,6,'2025-11-05 22:34:22','Info','RFID detected: Ali Exited the house.'),(11,6,'2025-11-05 22:34:32','Info','RFID detected: Sara Exited the house.'),(12,6,'2025-11-05 22:34:42','Info','RFID detected: Nada Exited the house.'),(13,6,'2025-11-05 22:34:52','Info','RFID detected: Sara Entered the house.'),(14,6,'2025-11-05 22:35:02','Info','RFID detected: Ali Entered the house.'),(15,6,'2025-11-05 22:35:12','Info','RFID detected: Nada Entered the house.'),(16,6,'2025-11-05 22:35:22','Info','RFID detected: Ali Exited the house.'),(17,6,'2025-11-05 22:35:32','Info','RFID detected: Nada Entered the house.'),(18,6,'2025-11-05 22:35:42','Info','RFID detected: Sara Entered the house.'),(19,6,'2025-11-05 22:35:52','Info','RFID detected: Sara Exited the house.'),(20,6,'2025-11-05 22:36:02','Info','RFID detected: Sara Exited the house.'),(21,6,'2025-11-05 22:36:12','Info','RFID detected: Ali Entered the house.'),(22,6,'2025-11-05 22:36:22','Info','RFID detected: Sara Entered the house.'),(23,6,'2025-11-05 22:36:32','Info','RFID detected: Nada Exited the house.'),(24,6,'2025-11-05 22:36:42','Info','RFID detected: Nada Entered the house.'),(25,6,'2025-11-05 22:36:52','Info','RFID detected: Nada Entered the house.'),(26,6,'2025-11-05 22:37:02','Info','RFID detected: Ali Exited the house.'),(27,6,'2025-11-05 22:37:12','Info','RFID detected: Sara Entered the house.'),(28,6,'2025-11-05 22:37:22','Info','RFID detected: Ali Exited the house.'),(29,6,'2025-11-05 22:37:32','Info','RFID detected: Nada Exited the house.'),(30,6,'2025-11-05 22:37:42','Info','RFID detected: Ali Entered the house.'),(31,6,'2025-11-05 22:37:52','Info','RFID detected: Ali Entered the house.'),(32,6,'2025-11-05 22:38:02','Info','RFID detected: Nada Exited the house.'),(33,6,'2025-11-05 22:38:12','Info','RFID detected: Nada Exited the house.'),(34,6,'2025-11-05 22:38:22','Info','RFID detected: Sara Exited the house.'),(35,6,'2025-11-05 22:38:32','Info','RFID detected: Nada Entered the house.'),(36,6,'2025-11-05 22:38:42','Info','RFID detected: Ali Entered the house.'),(37,6,'2025-11-05 22:38:52','Info','RFID detected: Nada Entered the house.'),(38,6,'2025-11-05 22:39:02','Info','RFID detected: Ali Entered the house.'),(39,6,'2025-11-05 22:39:12','Info','RFID detected: Sara Entered the house.'),(40,6,'2025-11-05 22:39:22','Info','RFID detected: Sara Entered the house.'),(41,6,'2025-11-05 22:39:32','Info','RFID detected: Sara Exited the house.'),(42,6,'2025-11-05 22:39:42','Info','RFID detected: Ali Exited the house.'),(43,6,'2025-11-05 22:39:52','Info','RFID detected: Nada Entered the house.'),(44,6,'2025-11-05 22:40:02','Info','RFID detected: Nada Entered the house.'),(45,6,'2025-11-05 22:40:12','Info','RFID detected: Sara Exited the house.'),(46,6,'2025-11-05 22:40:22','Info','RFID detected: Sara Entered the house.'),(47,6,'2025-11-05 22:40:32','Info','RFID detected: Ali Entered the house.'),(48,6,'2025-11-05 22:40:42','Info','RFID detected: Nada Entered the house.'),(49,6,'2025-11-05 22:40:52','Info','RFID detected: Nada Exited the house.'),(50,6,'2025-11-05 22:41:02','Info','RFID detected: Ali Entered the house.'),(51,6,'2025-11-05 22:41:12','Info','RFID detected: Nada Exited the house.');
/*!40000 ALTER TABLE `Alert` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-08 19:38:18
