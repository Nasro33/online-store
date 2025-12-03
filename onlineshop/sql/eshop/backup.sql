/*!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.6.18-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: Nasrolla.local    Database: eshop
-- ------------------------------------------------------
-- Server version	11.4.0-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `customers` (
  `customer_id` int(11) NOT NULL AUTO_INCREMENT,
  `name_surename` varchar(30) DEFAULT NULL,
  `address` varchar(100) DEFAULT NULL,
  `tele_number` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`customer_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'Alice Andersson','Blomvägen 12, 12345 Stockholm','0701234567'),(2,'Bob Bergström','Granvägen 34, 23456 Göteborg','0702345678'),(3,'Charlie Carlsson','Lövvägen 56, 34567 Malmö','0703456789'),(4,'Diana Dahl','Trädvägen 78, 45678 Uppsala','0704567890'),(5,'Eva Eriksson','Björkvägen 90, 56789 Linköping','0705678901');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `faktura`
--

DROP TABLE IF EXISTS `faktura`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `faktura` (
  `fakturaid` int(11) NOT NULL AUTO_INCREMENT,
  `produktkod` int(11) DEFAULT NULL,
  `antal` int(11) DEFAULT NULL,
  `totalPris` int(11) DEFAULT NULL,
  PRIMARY KEY (`fakturaid`),
  KEY `produktkod` (`produktkod`),
  CONSTRAINT `faktura_ibfk_1` FOREIGN KEY (`produktkod`) REFERENCES `produkter` (`produktkod`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `faktura`
--

LOCK TABLES `faktura` WRITE;
/*!40000 ALTER TABLE `faktura` DISABLE KEYS */;
/*!40000 ALTER TABLE `faktura` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `handelselog`
--

DROP TABLE IF EXISTS `handelselog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `handelselog` (
  `logid` int(11) NOT NULL AUTO_INCREMENT,
  `orderdatum` date DEFAULT NULL,
  `plockdatum` date DEFAULT NULL,
  `fakturadatum` date DEFAULT NULL,
  PRIMARY KEY (`logid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `handelselog`
--

LOCK TABLES `handelselog` WRITE;
/*!40000 ALTER TABLE `handelselog` DISABLE KEYS */;
/*!40000 ALTER TABLE `handelselog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lager`
--

DROP TABLE IF EXISTS `lager`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lager` (
  `produktkod` int(11) NOT NULL AUTO_INCREMENT,
  `hylla` varchar(20) DEFAULT NULL,
  `antal` int(11) DEFAULT NULL,
  `produkt_namn` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`produktkod`)
) ENGINE=InnoDB AUTO_INCREMENT=104 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lager`
--

LOCK TABLES `lager` WRITE;
/*!40000 ALTER TABLE `lager` DISABLE KEYS */;
INSERT INTO `lager` VALUES (1,'A',10,NULL),(2,'B',1,NULL),(3,'C',3,NULL),(4,'D',2,NULL),(5,'E',1,NULL),(8,'F',4,NULL),(10,'H',1,NULL),(11,'z',3,'iphonex'),(12,'A',2,NULL),(13,'a',1,NULL),(14,'G',1,NULL);
/*!40000 ALTER TABLE `lager` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `orders` (
  `id` int(11) DEFAULT 0,
  `product_id` int(11) DEFAULT NULL,
  `customer_id` int(11) NOT NULL,
  `amount_of_producs` int(11) DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `ordered_at` datetime DEFAULT NULL,
  `shipped_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,8,5,3,'2024-08-28 23:48:46',NULL,NULL,'2024-08-28 23:49:00','2024-08-29 10:24:06'),(4,3,1,3,'2024-08-29 00:28:48',NULL,NULL,'2024-08-29 00:36:40',NULL),(4,1,1,1,'2024-08-29 00:36:40',NULL,NULL,'2024-08-29 00:49:34',NULL),(4,2,1,1,'2024-08-29 00:36:40',NULL,NULL,'2024-08-29 00:49:34',NULL),(4,3,1,1,'2024-08-29 00:49:34',NULL,NULL,'2024-08-29 00:49:34',NULL),(5,1,1,1,'2024-08-29 00:53:12',NULL,NULL,'2024-08-29 00:54:55',NULL),(6,1,1,1,'2024-08-29 00:53:13',NULL,NULL,'2024-08-29 00:56:16',NULL),(7,1,1,1,'2024-08-29 00:53:15',NULL,NULL,'2024-08-29 01:02:51',NULL),(8,1,1,1,'2024-08-29 00:54:55',NULL,NULL,'2024-08-29 01:09:58',NULL),(8,2,1,1,'2024-08-29 01:09:58',NULL,NULL,'2024-08-29 01:09:58',NULL),(8,3,1,1,'2024-08-29 01:09:58',NULL,NULL,'2024-08-29 01:09:58',NULL),(9,1,1,1,'2024-08-29 01:13:39',NULL,NULL,'2024-08-29 02:17:11',NULL),(9,2,1,1,'2024-08-29 02:19:59',NULL,NULL,'2024-08-29 02:19:59',NULL),(9,3,1,1,'2024-08-29 02:19:59',NULL,NULL,'2024-08-29 02:19:59',NULL),(11,1,4,1,'2024-08-29 02:24:34',NULL,NULL,'2024-08-29 02:25:02',NULL),(12,2,4,1,'2024-08-29 02:55:46',NULL,NULL,'2024-08-29 08:53:09',NULL),(13,NULL,3,0,'2024-08-29 03:10:46',NULL,NULL,NULL,NULL),(14,1,5,1,'2024-08-29 03:10:53',NULL,NULL,'2024-08-29 09:40:17',NULL),(15,2,4,1,'2024-08-29 08:53:09',NULL,NULL,'2024-08-29 08:55:44',NULL),(16,2,1,1,'2024-08-29 08:53:46',NULL,NULL,'2024-08-29 08:54:06',NULL),(16,3,1,1,'2024-08-29 08:54:06',NULL,NULL,'2024-08-29 08:54:06',NULL),(16,4,1,1,'2024-08-29 08:54:06',NULL,NULL,'2024-08-29 08:54:06',NULL),(16,3,1,1,'2024-08-29 08:55:22',NULL,NULL,'2024-08-29 08:55:22',NULL),(16,4,1,1,'2024-08-29 08:55:22',NULL,NULL,'2024-08-29 08:55:22',NULL),(17,1,4,1,'2024-08-29 08:55:44',NULL,NULL,'2024-08-29 08:56:04',NULL),(17,2,4,1,'2024-08-29 08:56:04',NULL,NULL,'2024-08-29 08:56:04',NULL),(18,1,4,1,'2024-08-29 08:56:16',NULL,NULL,'2024-08-29 08:56:30',NULL),(18,2,4,1,'2024-08-29 08:56:30',NULL,NULL,'2024-08-29 08:56:30',NULL),(18,3,4,1,'2024-08-29 08:56:30',NULL,NULL,'2024-08-29 08:56:30',NULL),(19,1,5,1,'2024-08-29 09:40:17',NULL,NULL,'2024-08-29 09:40:44',NULL),(19,2,5,1,'2024-08-29 09:40:44',NULL,NULL,'2024-08-29 09:40:44',NULL),(20,NULL,1,0,'2024-08-29 10:12:39',NULL,NULL,NULL,NULL),(21,3,5,2,'2024-08-29 10:17:31',NULL,NULL,'2024-08-29 10:17:47',NULL);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `plocklista`
--

DROP TABLE IF EXISTS `plocklista`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `plocklista` (
  `plockid` int(11) NOT NULL AUTO_INCREMENT,
  `produktkod` int(11) DEFAULT NULL,
  `antal` int(11) DEFAULT NULL,
  `lagerid` int(11) DEFAULT NULL,
  PRIMARY KEY (`plockid`),
  KEY `produktkod` (`produktkod`),
  CONSTRAINT `plocklista_ibfk_1` FOREIGN KEY (`produktkod`) REFERENCES `produkter` (`produktkod`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `plocklista`
--

LOCK TABLES `plocklista` WRITE;
/*!40000 ALTER TABLE `plocklista` DISABLE KEYS */;
/*!40000 ALTER TABLE `plocklista` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `produkt_lager_view`
--

DROP TABLE IF EXISTS `produkt_lager_view`;
/*!50001 DROP VIEW IF EXISTS `produkt_lager_view`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `produkt_lager_view` AS SELECT
 1 AS `produktkod`,
  1 AS `hylla` */;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `produkt_logg`
--

DROP TABLE IF EXISTS `produkt_logg`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `produkt_logg` (
  `Tidstämpel` timestamp NULL DEFAULT current_timestamp(),
  `Händelse` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produkt_logg`
--

LOCK TABLES `produkt_logg` WRITE;
/*!40000 ALTER TABLE `produkt_logg` DISABLE KEYS */;
INSERT INTO `produkt_logg` VALUES ('2024-08-09 09:31:09','Ny produkt lades till med produktid 8.'),('2024-08-09 09:38:23','Ny produkt lades till med produktid 9.'),('2024-08-09 09:58:26','Detaljer om produktid 8 uppdaterades.'),('2024-08-15 09:26:57','Ny produkt lades till med produktid 15.'),('2024-08-15 09:27:47','Detaljer om produktid 15 uppdaterades.'),('2024-08-15 19:30:32','Detaljer om produktid 6 uppdaterades.'),('2024-08-15 20:24:21','Detaljer om produktid 2 uppdaterades.'),('2024-08-15 20:24:50','Detaljer om produktid 2 uppdaterades.'),('2024-08-15 20:25:18','Detaljer om produktid 1 uppdaterades.'),('2024-08-15 20:25:43','Detaljer om produktid 5 uppdaterades.'),('2024-08-15 20:26:25','Ny produkt lades till med produktid 6.'),('2024-08-15 20:36:06','Detaljer om produktid 4 uppdaterades.'),('2024-08-15 21:04:25','Ny produkt lades till med produktid 2.'),('2024-08-15 21:47:44','Detaljer om produktid 3 uppdaterades.'),('2024-08-15 21:51:09','Detaljer om produktid 3 uppdaterades.'),('2024-08-15 21:56:04','Detaljer om produktid 3 uppdaterades.'),('2024-08-15 21:57:22','Detaljer om produktid 3 uppdaterades.'),('2024-08-15 22:04:32','Detaljer om produktid 2 uppdaterades.'),('2024-08-15 22:06:40','Detaljer om produktid 4 uppdaterades.'),('2024-08-15 22:07:53','Detaljer om produktid 3 uppdaterades.'),('2024-08-15 22:11:56','Detaljer om produktid 3 uppdaterades.'),('2024-08-15 22:12:19','Detaljer om produktid 2 uppdaterades.'),('2024-08-16 08:06:30','Detaljer om produktid 1 uppdaterades.'),('2024-08-16 08:06:56','Detaljer om produktid 1 uppdaterades.'),('2024-08-16 08:07:40','Detaljer om produktid 1 uppdaterades.'),('2024-08-16 08:12:47','Detaljer om produktid 1 uppdaterades.'),('2024-08-16 08:21:12','Detaljer om produktid 1 uppdaterades.'),('2024-08-16 20:57:19','Detaljer om produktid 1 uppdaterades.'),('2024-08-16 21:16:36','Ny produkt lades till med produktid 7.'),('2024-08-17 08:22:13','Detaljer om produktid 1 uppdaterades.'),('2024-08-17 08:25:16','Detaljer om produktid 1 uppdaterades.'),('2024-08-17 08:27:47','Detaljer om produktid 1 uppdaterades.'),('2024-08-17 08:28:41','Detaljer om produktid 1 uppdaterades.'),('2024-08-17 08:28:54','Detaljer om produktid 1 uppdaterades.'),('2024-08-17 08:30:36','Ny produkt lades till med produktid 8.'),('2024-08-17 08:36:39','Ny produkt lades till med produktid 9.'),('2024-08-17 08:38:06','Detaljer om produktid 8 uppdaterades.'),('2024-08-17 08:38:06','Detaljer om produktid 9 uppdaterades.'),('2024-08-17 08:42:38','Detaljer om produktid 8 uppdaterades.'),('2024-08-17 08:42:38','Detaljer om produktid 9 uppdaterades.'),('2024-08-17 08:43:05','Detaljer om produktid 8 uppdaterades.'),('2024-08-17 08:43:05','Detaljer om produktid 9 uppdaterades.'),('2024-08-17 08:43:46','Ny produkt lades till med produktid 10.'),('2024-08-17 08:59:56','Ny produkt lades till med produktid 11.'),('2024-08-17 09:16:11','Ny produkt lades till med produktid 12.'),('2024-08-19 08:27:57','Detaljer om produktid 8 uppdaterades.'),('2024-08-19 08:28:13','Detaljer om produktid 9 uppdaterades.'),('2024-08-28 13:53:27','Ny produkt lades till med produktid 13.'),('2024-08-28 13:53:27','Detaljer om produktid 13 uppdaterades.'),('2024-08-28 13:57:07','Detaljer om produktid 13 uppdaterades.'),('2024-08-29 06:56:59','Detaljer om produktid 1 uppdaterades.'),('2024-08-29 06:57:12','Detaljer om produktid 11 uppdaterades.'),('2024-08-29 06:57:23','Detaljer om produktid 10 uppdaterades.'),('2024-08-29 06:57:34','Detaljer om produktid 9 uppdaterades.'),('2024-08-29 06:57:41','Detaljer om produktid 9 uppdaterades.'),('2024-08-29 06:58:03','Detaljer om produktid 8 uppdaterades.'),('2024-09-01 09:48:54','Ny produkt lades till med produktid 14.'),('2024-09-01 10:41:32','Ny produkt lades till med produktid 15.'),('2024-09-02 07:16:38','Detaljer om produktid 1 uppdaterades.'),('2024-09-02 07:17:28','Ny produkt lades till med produktid 101.'),('2024-09-02 07:19:01','Detaljer om produktid 101 uppdaterades.'),('2024-09-02 07:23:21','Detaljer om produktid 1 uppdaterades.'),('2024-09-02 07:31:59','Detaljer om produktid 1 uppdaterades.'),('2024-09-02 07:33:49','Detaljer om produktid 1 uppdaterades.'),('2024-09-02 07:40:46','Ny produkt lades till med produktid 102.'),('2024-09-02 07:40:58','Detaljer om produktid 101 uppdaterades.'),('2024-09-02 07:41:26','Detaljer om produktid 101 uppdaterades.'),('2024-09-02 07:46:25','Ny produkt lades till med produktid 103.'),('2024-09-02 07:50:35','Detaljer om produktid 1 uppdaterades.'),('2024-09-02 07:52:17','Detaljer om produktid 1 uppdaterades.');
/*!40000 ALTER TABLE `produkt_logg` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produktcategory`
--

DROP TABLE IF EXISTS `produktcategory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `produktcategory` (
  `produktkod` int(11) DEFAULT NULL,
  `category` varchar(40) DEFAULT NULL,
  KEY `produktkod` (`produktkod`),
  CONSTRAINT `produktcategory_ibfk_1` FOREIGN KEY (`produktkod`) REFERENCES `produkter` (`produktkod`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produktcategory`
--

LOCK TABLES `produktcategory` WRITE;
/*!40000 ALTER TABLE `produktcategory` DISABLE KEYS */;
/*!40000 ALTER TABLE `produktcategory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produkter`
--

DROP TABLE IF EXISTS `produkter`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `produkter` (
  `produktkod` int(11) NOT NULL AUTO_INCREMENT,
  `category` varchar(40) DEFAULT NULL,
  `beskrivning` varchar(200) DEFAULT NULL,
  `pris` int(11) DEFAULT NULL,
  `antal` int(11) DEFAULT NULL,
  PRIMARY KEY (`produktkod`)
) ENGINE=InnoDB AUTO_INCREMENT=104 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produkter`
--

LOCK TABLES `produkter` WRITE;
/*!40000 ALTER TABLE `produkter` DISABLE KEYS */;
INSERT INTO `produkter` VALUES (1,'Dator','windows HP',10000,10),(2,'Mobile','iphone13x',3000,1),(3,'Shoes','Ultraboost 5x Skor',200,3),(4,'Shoes','Supernova Stride LÃ¶parskor',300,2),(5,'clothes','Tech Grading Graphic Tee',500,1),(8,'shoes','Nike',700,3),(10,'shoes','adidas',1000,1),(11,'clothes','tröja',400,1),(15,'clothes','Aire Force',5000,1);
/*!40000 ALTER TABLE `produkter` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`dbadm`@`%`*/ /*!50003 TRIGGER log_insert_on_produkt
AFTER INSERT ON produkter
FOR EACH ROW
BEGIN
    INSERT INTO produkt_logg (Tidstämpel,Händelse)
    VALUES (current_time,CONCAT('Ny produkt lades till med produktid ', NEW.produktkod, '.'));
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`dbadm`@`%`*/ /*!50003 TRIGGER log_update_on_produkt
AFTER UPDATE ON produkter
FOR EACH ROW
BEGIN
    INSERT INTO produkt_logg (Tidstämpel, Händelse)
    VALUES (current_time, CONCAT('Detaljer om produktid ', NEW.produktkod, ' uppdaterades.'));
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Dumping routines for database 'eshop'
--
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP FUNCTION IF EXISTS `order_status` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` FUNCTION `order_status`(created_at DATETIME,
    updated_at DATETIME,
    deleted_at DATETIME,
    ordered_at DATETIME,
    shipped_at DATETIME
) RETURNS varchar(10) CHARSET latin1 COLLATE latin1_swedish_ci
    DETERMINISTIC
BEGIN
    DECLARE status VARCHAR(10);
    
    IF shipped_at IS NOT NULL THEN
        SET status = 'Skickad';
    ELSEIF ordered_at IS NOT NULL THEN
        SET status = 'Beställd';
    ELSEIF deleted_at IS NOT NULL THEN
        SET status = 'Raderad';
    ELSEIF updated_at IS NOT NULL THEN
        SET status = 'Uppdaterad';
    ELSE
        SET status = 'Skapad';
    END IF;
    
    RETURN status;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `confirm_order` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` PROCEDURE `confirm_order`(IN order_id INT, IN totalproducts INT, produkt_id INT, IN amount INT)
BEGIN
    UPDATE orders
    SET ordered_at = NOW(), amount_of_producs = amount, product_id = produkt_id
    WHERE id = order_id and  product_id is null
    order by id desc 
    limit 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `create_new_order` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` PROCEDURE `create_new_order`(IN custom_id INT, IN orderid INT)
BEGIN
    DECLARE max_id INT;
    SELECT MAX(id) INTO max_id FROM orders;
    
    IF max_id = orderid THEN
        INSERT INTO orders (id, customer_id, created_at)
        VALUES (max_id, custom_id, NOW());
    ELSEIF 0 in (SELECT amount_of_producs from orders where customer_id = custom_id) THEN
        SELECT 'Order with amount_of_producs = 0 exists for this customer' AS message;
    ELSE
        INSERT INTO orders (id, customer_id, created_at)
        VALUES (max_id + 1, custom_id, NOW());
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `delete_product` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` PROCEDURE `delete_product`(
    IN p_produktkod INT
)
BEGIN 
    DECLARE current_antal INT;

    
    SELECT antal INTO current_antal 
    FROM produkter 
    WHERE produktkod = p_produktkod;

    
    IF current_antal > 1 THEN
        
        UPDATE produkter 
        SET antal = antal - 1 
        WHERE produktkod = p_produktkod;
        
        
        UPDATE lager 
        SET antal = antal - 1 
        WHERE produktkod = p_produktkod;
        
    ELSE
        
        DELETE FROM produkter 
        WHERE produktkod = p_produktkod;
        
        
        DELETE FROM lager 
        WHERE produktkod = p_produktkod;
        
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `filter_products` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` PROCEDURE `filter_products`(IN p_string VARCHAR(100))
BEGIN
    SELECT p.produktkod, p.beskrivning, l.hylla AS lagerhylla
    FROM produkter p
    JOIN lager l ON p.produktkod = l.produktkod
    WHERE p.produktkod LIKE CONCAT('%', p_string, '%')
    OR p.beskrivning LIKE CONCAT('%', p_string, '%')
    OR l.hylla LIKE CONCAT('%', p_string, '%');
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_customer_orders` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` PROCEDURE `get_customer_orders`(IN p_customer_id INT)
BEGIN
    SELECT 
        o.id AS order_id,                  
        o.customer_id,                     
        c.name_surename AS customer_name, 
        o.created_at AS order_date,
        sum(o.amount_of_producs) AS amount_of_producs,
        order_status(o.created_at, o.updated_at, o.deleted_at, o.ordered_at, o.shipped_at) AS status
    FROM 
        orders o
    INNER JOIN 
        customers c ON o.customer_id = c.customer_id
    WHERE 
        o.customer_id = p_customer_id
    GROUP BY o.id
    ; 
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_product` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` PROCEDURE `get_product`(
a_produktkod INT
)
BEGIN
SELECT * FROM produkter
WHERE produktkod = a_produktkod;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `insert_product` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` PROCEDURE `insert_product`(
    IN p_category VARCHAR(50),
    IN p_namn VARCHAR(50),
    IN p_pris INT,
    IN l_hylla VARCHAR(20)
)
BEGIN
    IF EXISTS (SELECT 1 FROM produkter WHERE beskrivning = p_namn) THEN
        UPDATE produkter 
        SET antal = antal + 1 
        WHERE beskrivning = p_namn;
        
        UPDATE lager 
        SET antal = antal + 1 
        WHERE hylla = l_hylla;
    ELSE
        INSERT INTO produkter (category, beskrivning, pris, antal)
        VALUES (p_category, p_namn, p_pris, 1);
        
        INSERT INTO lager (hylla, antal) 
        VALUES (l_hylla, 1);
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `inv` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` PROCEDURE `inv`(IN p_string VARCHAR(100))
BEGIN
    IF p_string IS NULL OR p_string = '' THEN
        SELECT produktid, produktnamn, lagerhylla
        FROM produkter;
    ELSE
        SELECT produktid, produktnamn, lagerhylla
        FROM produkter
        WHERE produktid LIKE CONCAT('%', p_string, '%')
        OR produktnamn LIKE CONCAT('%', p_string, '%')
        OR lagerhylla LIKE CONCAT('%', p_string, '%');
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `invadd` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` PROCEDURE `invadd`(
    p_kod INT,
    p_hylla VARCHAR(20),
    p_number INT
)
BEGIN
    INSERT INTO
         lager (produktkod, hylla, antal)
    VALUES 
        (p_kod, p_hylla, p_number)
    ON DUPLICATE KEY UPDATE antal = antal + p_number;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `inv_add` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` PROCEDURE `inv_add`(
    p_kod INT,
    p_hylla VARCHAR(20),
    p_number INT
)
BEGIN
    
    INSERT INTO
        lager (produktkod, hylla, antal)
    VALUES 
        (p_kod, p_hylla, p_number)
    ON DUPLICATE KEY UPDATE antal = antal + p_number;

    
    INSERT INTO
        produkter (produktkod, antal)
    VALUES 
        (p_kod, p_number)
    ON DUPLICATE KEY UPDATE antal = antal + p_number;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `inv_del` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` PROCEDURE `inv_del`(
    p_kod INT,
    p_hylla VARCHAR(20),
    p_number INT
)
BEGIN
    UPDATE lager
    SET antal = antal - p_number
    WHERE produktkod = p_kod
      AND hylla = p_hylla;

    UPDATE produkter
    SET antal = antal - p_number
    WHERE produktkod = p_kod;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `log_number` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` PROCEDURE `log_number`()
BEGIN
SELECT 
        Tidstämpel,
        Händelse
    FROM produkt_logg
    ORDER BY Tidstämpel DESC
    LIMIT 2;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `pic_list` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` PROCEDURE `pic_list`(
    IN order_kod INT
)
BEGIN
    SELECT 
        o.id AS order_id,
        p.produktkod AS produktkod,
        p.beskrivning AS produkt_namn,
        p.pris * o.amount_of_producs AS total_pris,
        o.amount_of_producs AS orderrader,
        l.hylla AS lager_hylla,
        o.ordered_at
    FROM 
        produkter p
    LEFT JOIN 
        lager l ON p.produktkod = l.produktkod
    LEFT JOIN
        orders o ON o.product_id = p.produktkod  
    WHERE o.id = order_kod;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `ship_order` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` PROCEDURE `ship_order`(IN order_id INT)
BEGIN
    UPDATE orders
    SET shipped_at = NOW()
    WHERE id = order_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `showCategories` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` PROCEDURE `showCategories`()
BEGIN
    SELECT category FROM produkter AS category
    GROUP BY category;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `show_allproducts` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` PROCEDURE `show_allproducts`()
BEGIN
    SELECT produktkod,
    category,
    beskrivning,
    antal,
    pris
    from produkter;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `show_customers` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` PROCEDURE `show_customers`()
BEGIN
    SELECT * from customers;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `show_filtered_order` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` PROCEDURE `show_filtered_order`(
    IN p_search VARCHAR(50) 
)
BEGIN
    SELECT 
        id,
        ordered_at AS order_datum,
        customer_id,
        COUNT(id) AS antal_orderrader,
        order_status(created_at, updated_at, deleted_at, ordered_at, shipped_at) AS status
    FROM 
        orders
    WHERE
        (p_search IS NULL OR id LIKE CONCAT('%', p_search, '%') OR customer_id LIKE CONCAT('%', p_search, '%'))
    GROUP BY 
        customer_id
    ORDER BY 
        order_datum DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `show_inventory` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` PROCEDURE `show_inventory`()
BEGIN
    SELECT 
        p.produktkod, 
        p.beskrivning AS produktnamn, 
        l.hylla,
        l.antal
    FROM 
        lager l
        JOIN 
        produkter p ON p.produktkod = l.produktkod;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `show_order_details` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` PROCEDURE `show_order_details`()
BEGIN
    SELECT 
        id,
        customer_id,
        sum(amount_of_producs) AS orderrader,
        ordered_at AS order_datum,
        order_status(created_at, updated_at, deleted_at, ordered_at, shipped_at) AS status
    FROM 
        orders 
    GROUP BY 
        id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `show_productcategory` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` PROCEDURE `show_productcategory`(
    IN input_category VARCHAR(255)
)
BEGIN
    SELECT 
        produktkod, 
        category, 
        beskrivning, 
        pris AS price, 
        antal
    FROM 
        produkter
    WHERE 
        category = input_category;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `show_products` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` PROCEDURE `show_products`()
BEGIN
    SELECT produktkod, 
           category, 
           beskrivning, 
           pris AS price, 
           antal
    FROM produkter
    ORDER BY produktkod;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `show_shelf` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` PROCEDURE `show_shelf`()
BEGIN
    SELECT hylla
    FROM lager;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,ERROR_FOR_DIVISION_BY_ZERO,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `update_product` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
DELIMITER ;;
CREATE DEFINER=`dbadm`@`%` PROCEDURE `update_product`(
    IN p_produktkod INT,           
    IN p_category VARCHAR(20),
    IN p_beskrivning VARCHAR(200),
    IN p_pris INT,
    IN p_antal INT
)
BEGIN
    UPDATE produkter
    SET category = p_category, beskrivning = p_beskrivning, pris = p_pris, antal = p_antal
    WHERE produktkod = p_produktkod;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `produkt_lager_view`
--

/*!50001 DROP VIEW IF EXISTS `produkt_lager_view`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb3 */;
/*!50001 SET character_set_results     = utf8mb3 */;
/*!50001 SET collation_connection      = utf8mb3_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`dbadm`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `produkt_lager_view` AS select `lager`.`produktkod` AS `produktkod`,`lager`.`hylla` AS `hylla` from `lager` */;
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

-- Dump completed on 2024-09-02  9:54:48
