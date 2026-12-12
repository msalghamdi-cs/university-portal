-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: universitydb
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `attendance`
--

DROP TABLE IF EXISTS `attendance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attendance` (
  `AttendanceID` int NOT NULL AUTO_INCREMENT,
  `StudentID` int DEFAULT NULL,
  `CourseID` int DEFAULT NULL,
  `AttendanceDate` date DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`AttendanceID`),
  KEY `StudentID` (`StudentID`),
  KEY `CourseID` (`CourseID`),
  CONSTRAINT `attendance_ibfk_1` FOREIGN KEY (`StudentID`) REFERENCES `student` (`StudentID`),
  CONSTRAINT `attendance_ibfk_2` FOREIGN KEY (`CourseID`) REFERENCES `course` (`CourseID`)
) ENGINE=InnoDB AUTO_INCREMENT=351 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attendance`
--

LOCK TABLES `attendance` WRITE;
/*!40000 ALTER TABLE `attendance` DISABLE KEYS */;
INSERT INTO `attendance` VALUES (1,4441594,101,'2026-09-06','Present'),(2,4442465,102,'2026-09-06','Present'),(3,4443184,103,'2026-09-07','Present'),(4,4443901,104,'2026-09-07','Absent'),(5,4445928,105,'2026-09-08','Present'),(6,4446832,106,'2026-09-08','Present'),(7,4449275,107,'2026-09-09','Late'),(8,4449462,108,'2026-09-09','Present'),(9,4450372,109,'2026-09-10','Present'),(10,4451048,110,'2026-09-10','Present'),(11,4451850,101,'2026-09-06','Present'),(12,4454119,102,'2026-09-06','Absent'),(13,4456028,103,'2026-09-07','Present'),(14,4457356,104,'2026-09-07','Present'),(15,4458291,105,'2026-09-08','Present'),(16,4460812,106,'2026-09-08','Late'),(17,4462905,107,'2026-09-09','Present'),(18,4463718,108,'2026-09-09','Present'),(19,4463912,109,'2026-09-10','Absent'),(20,4465683,110,'2026-09-10','Present'),(21,4467326,101,'2026-09-06','Present'),(22,4468493,102,'2026-09-06','Present'),(23,4470547,103,'2026-09-07','Late'),(24,4471469,104,'2026-09-07','Present'),(25,4472137,105,'2026-09-08','Present'),(26,4475091,106,'2026-09-08','Absent'),(27,4477381,107,'2026-09-09','Present'),(28,4478231,108,'2026-09-09','Present'),(29,4478245,109,'2026-09-10','Present'),(30,4479104,110,'2026-09-10','Present'),(31,4470318,118,'2026-09-21','Present'),(32,4442082,102,'2026-09-07','Present'),(33,4451048,115,'2026-09-10','Present'),(34,4458291,111,'2026-09-14','Present'),(35,4440610,102,'2026-09-15','Present'),(36,4475091,106,'2026-09-28','Present'),(37,4453934,124,'2026-09-06','Present'),(38,4449462,105,'2026-09-09','Present'),(39,4479920,109,'2026-09-14','Present'),(40,4443184,103,'2026-09-09','Present'),(41,4450372,110,'2026-09-20','Present'),(42,4451850,101,'2026-09-13','Present'),(43,4451850,101,'2026-09-16','Present'),(44,4457118,118,'2026-09-16','Present'),(45,4475091,108,'2026-09-15','Present'),(46,4463718,108,'2026-09-13','Present'),(47,4463219,102,'2026-09-13','Present'),(48,4449275,112,'2026-09-09','Present'),(49,4486723,123,'2026-09-07','Present'),(50,4467326,107,'2026-09-22','Present'),(51,4453969,122,'2026-09-13','Present'),(52,4486389,121,'2026-09-20','Present'),(53,4462298,104,'2026-09-20','Present'),(54,4484129,115,'2026-09-15','Present'),(55,4484699,124,'2026-09-08','Present'),(56,4480979,120,'2026-09-15','Present'),(57,4468493,122,'2026-09-06','Present'),(58,4453934,101,'2026-09-06','Present'),(59,4475142,105,'2026-09-16','Present'),(60,4486389,121,'2026-09-16','Present'),(61,4442082,114,'2026-09-22','Present'),(62,4445250,108,'2026-09-13','Absent'),(63,4463219,115,'2026-09-27','Present'),(64,4484699,118,'2026-09-07','Present'),(65,4458291,118,'2026-09-28','Present'),(66,4486723,118,'2026-09-28','Late'),(67,4460812,119,'2026-09-08','Present'),(68,4483891,115,'2026-09-13','Late'),(69,4441594,122,'2026-09-10','Absent'),(70,4486723,115,'2026-09-14','Present'),(71,4458965,122,'2026-09-27','Present'),(72,4456049,118,'2026-09-13','Present'),(73,4470318,109,'2026-09-20','Present'),(74,4453969,125,'2026-09-17','Present'),(75,4454040,115,'2026-09-21','Present'),(76,4453969,125,'2026-09-06','Present'),(77,4451048,104,'2026-09-13','Present'),(78,4458291,118,'2026-09-10','Present'),(79,4479104,105,'2026-09-06','Present'),(80,4457118,101,'2026-09-14','Present'),(81,4451603,103,'2026-09-21','Present'),(82,4449462,108,'2026-09-08','Absent'),(83,4465586,107,'2026-09-22','Present'),(84,4466982,102,'2026-09-07','Present'),(85,4442082,111,'2026-09-13','Present'),(86,4445928,105,'2026-09-06','Present'),(87,4465586,107,'2026-09-15','Late'),(88,4457356,104,'2026-09-15','Present'),(89,4479920,124,'2026-09-08','Present'),(90,4458291,116,'2026-09-13','Present'),(91,4454119,102,'2026-09-07','Present'),(92,4450372,110,'2026-09-15','Present'),(93,4451048,104,'2026-09-16','Present'),(94,4480979,120,'2026-09-10','Present'),(95,4484699,101,'2026-09-17','Present'),(96,4467474,114,'2026-09-15','Present'),(97,4475142,113,'2026-09-27','Present'),(98,4481568,106,'2026-09-28','Present'),(99,4464867,110,'2026-09-22','Present'),(100,4462298,106,'2026-09-13','Present'),(101,4453934,120,'2026-09-07','Present'),(102,4479920,109,'2026-09-28','Present'),(103,4472021,109,'2026-09-21','Present'),(104,4440212,103,'2026-09-20','Present'),(105,4448577,116,'2026-09-16','Present'),(106,4468493,122,'2026-09-22','Present'),(107,4479104,105,'2026-09-15','Present'),(108,4470547,103,'2026-09-17','Present'),(109,4451603,103,'2026-09-16','Present'),(110,4453934,101,'2026-09-07','Present'),(111,4458291,116,'2026-09-21','Present'),(112,4451850,101,'2026-09-14','Present'),(113,4450899,118,'2026-09-17','Present'),(114,4454119,115,'2026-09-20','Present'),(115,4440610,106,'2026-09-20','Present'),(116,4466982,102,'2026-09-28','Absent'),(117,4470547,103,'2026-09-20','Present'),(118,4451048,110,'2026-09-08','Present'),(119,4451048,104,'2026-09-27','Present'),(120,4480979,106,'2026-09-16','Present'),(121,4454040,115,'2026-09-08','Present'),(122,4453934,120,'2026-09-09','Present'),(123,4449363,119,'2026-09-16','Absent'),(124,4462298,106,'2026-09-07','Present'),(125,4448577,102,'2026-09-16','Present'),(126,4486723,123,'2026-09-10','Present'),(127,4471469,111,'2026-09-16','Present'),(128,4454725,119,'2026-09-17','Present'),(129,4460202,115,'2026-09-17','Present'),(130,4458965,122,'2026-09-13','Absent'),(131,4486174,108,'2026-09-06','Absent'),(132,4449462,108,'2026-09-07','Present'),(133,4443901,122,'2026-09-22','Present'),(134,4443665,111,'2026-09-09','Present'),(135,4479052,121,'2026-09-17','Present'),(136,4483891,115,'2026-09-28','Present'),(137,4479920,109,'2026-09-20','Late'),(138,4450372,109,'2026-09-09','Absent'),(139,4459213,105,'2026-09-14','Present'),(140,4457546,106,'2026-09-21','Present'),(141,4486723,118,'2026-09-14','Present'),(142,4486723,120,'2026-09-13','Present'),(143,4475322,110,'2026-09-27','Present'),(144,4440512,112,'2026-09-27','Present'),(145,4456028,111,'2026-09-08','Present'),(146,4447310,120,'2026-09-16','Present'),(147,4458291,111,'2026-09-15','Present'),(148,4446832,103,'2026-09-09','Present'),(149,4463219,115,'2026-09-10','Late'),(150,4462905,107,'2026-09-17','Present'),(151,4462905,107,'2026-09-28','Present'),(152,4470318,109,'2026-09-28','Present'),(153,4475322,110,'2026-09-09','Present'),(154,4483891,115,'2026-09-16','Present'),(155,4446698,121,'2026-09-10','Present'),(156,4471469,111,'2026-09-14','Present'),(157,4458291,111,'2026-09-09','Present'),(158,4463219,115,'2026-09-06','Present'),(159,4468711,113,'2026-09-28','Absent'),(160,4462541,101,'2026-09-15','Present'),(161,4460202,125,'2026-09-27','Present'),(162,4475142,113,'2026-09-28','Present'),(163,4477381,107,'2026-09-22','Present'),(164,4453969,122,'2026-09-14','Present'),(165,4473122,110,'2026-09-09','Present'),(166,4445250,108,'2026-09-07','Present'),(167,4446832,103,'2026-09-22','Present'),(168,4447161,112,'2026-09-17','Present'),(169,4441594,101,'2026-09-08','Late'),(170,4458291,105,'2026-09-13','Present'),(171,4460812,119,'2026-09-16','Late'),(172,4456028,103,'2026-09-08','Present'),(173,4475091,116,'2026-09-14','Present'),(174,4453969,122,'2026-09-06','Present'),(175,4452478,117,'2026-09-22','Present'),(176,4478618,123,'2026-09-08','Present'),(177,4447310,120,'2026-09-08','Present'),(178,4457546,101,'2026-09-13','Present'),(179,4468716,114,'2026-09-21','Absent'),(180,4454725,119,'2026-09-13','Present'),(181,4475091,116,'2026-09-16','Present'),(182,4486174,108,'2026-09-10','Present'),(183,4463219,102,'2026-09-13','Present'),(184,4449363,109,'2026-09-14','Present'),(185,4478245,109,'2026-09-28','Present'),(186,4484348,113,'2026-09-20','Present'),(187,4484583,106,'2026-09-10','Late'),(188,4485286,115,'2026-09-22','Present'),(189,4443994,112,'2026-09-21','Present'),(190,4450899,119,'2026-09-08','Present'),(191,4458965,125,'2026-09-17','Present'),(192,4484596,103,'2026-09-08','Absent'),(193,4460812,102,'2026-09-06','Present'),(194,4440212,103,'2026-09-07','Present'),(195,4486723,118,'2026-09-13','Present'),(196,4446832,115,'2026-09-21','Present'),(197,4479104,108,'2026-09-22','Present'),(198,4478231,117,'2026-09-27','Absent'),(199,4486723,115,'2026-09-06','Present'),(200,4441594,122,'2026-09-09','Present'),(201,4445928,124,'2026-09-15','Present'),(202,4475322,110,'2026-09-08','Present'),(203,4473118,113,'2026-09-13','Present'),(204,4465586,107,'2026-09-22','Absent'),(205,4479753,119,'2026-09-20','Absent'),(206,4466982,120,'2026-09-17','Present'),(207,4454119,102,'2026-09-10','Present'),(208,4484699,112,'2026-09-10','Present'),(209,4469400,117,'2026-09-09','Present'),(210,4484583,121,'2026-09-13','Present'),(211,4473122,110,'2026-09-28','Late'),(212,4458965,125,'2026-09-10','Present'),(213,4479920,124,'2026-09-20','Present'),(214,4454040,104,'2026-09-14','Absent'),(215,4454725,115,'2026-09-22','Present'),(216,4453934,102,'2026-09-10','Late'),(217,4466982,113,'2026-09-13','Late'),(218,4470166,106,'2026-09-10','Present'),(219,4484699,101,'2026-09-09','Absent'),(220,4484699,118,'2026-09-28','Present'),(221,4484699,118,'2026-09-08','Present'),(222,4455692,118,'2026-09-17','Present'),(223,4463219,115,'2026-09-20','Absent'),(224,4484699,112,'2026-09-20','Present'),(225,4449275,107,'2026-09-14','Present'),(226,4478231,117,'2026-09-07','Present'),(227,4465683,110,'2026-09-06','Late'),(228,4443901,104,'2026-09-08','Present'),(229,4442082,108,'2026-09-28','Absent'),(230,4450899,119,'2026-09-20','Present'),(231,4445250,108,'2026-09-13','Present'),(232,4470318,111,'2026-09-28','Present'),(233,4443665,111,'2026-09-17','Present'),(234,4455692,118,'2026-09-21','Absent'),(235,4442082,114,'2026-09-28','Late'),(236,4479052,121,'2026-09-28','Absent'),(237,4442082,108,'2026-09-28','Present'),(238,4475091,106,'2026-09-14','Present'),(239,4450372,110,'2026-09-28','Present'),(240,4475091,108,'2026-09-28','Present'),(241,4442082,114,'2026-09-06','Present'),(242,4458965,122,'2026-09-07','Late'),(243,4452478,117,'2026-09-10','Present'),(244,4443901,122,'2026-09-16','Present'),(245,4479052,103,'2026-09-08','Absent'),(246,4440610,106,'2026-09-10','Present'),(247,4449363,109,'2026-09-13','Present'),(248,4468493,102,'2026-09-20','Present'),(249,4450372,110,'2026-09-06','Present'),(250,4479104,105,'2026-09-10','Present'),(251,4456028,103,'2026-09-09','Present'),(252,4484348,118,'2026-09-20','Absent'),(253,4447161,112,'2026-09-14','Present'),(254,4464867,110,'2026-09-14','Present'),(255,4450372,110,'2026-09-08','Present'),(256,4442082,108,'2026-09-09','Present'),(257,4468493,114,'2026-09-09','Present'),(258,4443901,119,'2026-09-13','Present'),(259,4457546,120,'2026-09-17','Present'),(260,4470166,106,'2026-09-13','Present'),(261,4470318,111,'2026-09-20','Present'),(262,4466632,105,'2026-09-08','Present'),(263,4479104,108,'2026-09-28','Absent'),(264,4469400,117,'2026-09-22','Present'),(265,4441594,101,'2026-09-20','Absent'),(266,4456049,118,'2026-09-13','Present'),(267,4451603,102,'2026-09-08','Present'),(268,4478618,123,'2026-09-21','Late'),(269,4457356,104,'2026-09-14','Present'),(270,4451048,104,'2026-09-15','Present'),(271,4451603,103,'2026-09-20','Absent'),(272,4472137,114,'2026-09-09','Present'),(273,4468711,113,'2026-09-27','Present'),(274,4451850,101,'2026-09-15','Present'),(275,4448577,116,'2026-09-07','Absent'),(276,4449363,109,'2026-09-06','Absent'),(277,4473122,109,'2026-09-16','Present'),(278,4453934,124,'2026-09-08','Present'),(279,4475322,105,'2026-09-16','Present'),(280,4479753,119,'2026-09-09','Present'),(281,4484583,121,'2026-09-07','Absent'),(282,4453969,125,'2026-09-22','Present'),(283,4463283,117,'2026-09-16','Present'),(284,4486174,108,'2026-09-06','Present'),(285,4462541,101,'2026-09-22','Present'),(286,4445250,123,'2026-09-14','Present'),(287,4456135,125,'2026-09-21','Present'),(288,4457546,106,'2026-09-06','Present'),(289,4440212,103,'2026-09-07','Present'),(290,4470318,111,'2026-09-28','Absent'),(291,4442082,108,'2026-09-15','Present'),(292,4478231,111,'2026-09-08','Present'),(293,4451048,110,'2026-09-20','Late'),(294,4442082,111,'2026-09-14','Present'),(295,4448800,111,'2026-09-14','Present'),(296,4467474,114,'2026-09-28','Present'),(297,4466982,113,'2026-09-20','Late'),(298,4475091,108,'2026-09-16','Present'),(299,4443665,105,'2026-09-13','Present'),(300,4453934,124,'2026-09-14','Present'),(301,4486723,115,'2026-09-09','Absent'),(302,4456028,103,'2026-09-06','Late'),(303,4445928,115,'2026-09-20','Present'),(304,4442082,102,'2026-09-16','Present'),(305,4443994,112,'2026-09-09','Present'),(306,4462298,103,'2026-09-10','Present'),(307,4467326,101,'2026-09-21','Present'),(308,4460812,106,'2026-09-22','Present'),(309,4468716,114,'2026-09-22','Late'),(310,4479052,103,'2026-09-06','Present'),(311,4484596,116,'2026-09-07','Present'),(312,4453969,125,'2026-09-17','Present'),(313,4475091,108,'2026-09-06','Present'),(314,4453969,122,'2026-09-14','Present'),(315,4472137,105,'2026-09-09','Present'),(316,4480979,120,'2026-09-06','Present'),(317,4479920,109,'2026-09-09','Absent'),(318,4440512,112,'2026-09-17','Present'),(319,4461859,104,'2026-09-22','Present'),(320,4473118,104,'2026-09-09','Present'),(321,4463219,121,'2026-09-20','Present'),(322,4446832,115,'2026-09-10','Present'),(323,4461654,111,'2026-09-17','Absent'),(324,4451048,104,'2026-09-08','Present'),(325,4442082,124,'2026-09-16','Present'),(326,4449275,112,'2026-09-20','Present'),(327,4448800,123,'2026-09-16','Present'),(328,4479052,121,'2026-09-14','Present'),(329,4465070,121,'2026-09-08','Present'),(330,4484583,106,'2026-09-09','Absent'),(331,4444508,110,'2026-09-27','Present'),(332,4447310,106,'2026-09-15','Absent'),(333,4473122,110,'2026-09-14','Late'),(334,4461654,111,'2026-09-16','Present'),(335,4460812,102,'2026-09-10','Present'),(336,4442082,111,'2026-09-07','Late'),(337,4462298,106,'2026-09-13','Present'),(338,4457546,120,'2026-09-27','Present'),(339,4443901,119,'2026-09-14','Present'),(340,4458965,122,'2026-09-06','Absent'),(341,4480979,108,'2026-09-22','Present'),(342,4457546,120,'2026-09-20','Present'),(343,4450899,119,'2026-09-09','Absent'),(344,4452478,117,'2026-09-10','Late'),(345,4478618,107,'2026-09-09','Late'),(346,4455692,118,'2026-09-07','Present'),(347,4456028,103,'2026-09-15','Absent'),(348,4484129,115,'2026-09-17','Present'),(349,4458291,116,'2026-09-28','Present'),(350,4473118,104,'2026-09-22','Present');
/*!40000 ALTER TABLE `attendance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `building`
--

DROP TABLE IF EXISTS `building`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `building` (
  `BuildingID` int NOT NULL,
  `BuildingName` varchar(100) DEFAULT NULL,
  `Location` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`BuildingID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `building`
--

LOCK TABLES `building` WRITE;
/*!40000 ALTER TABLE `building` DISABLE KEYS */;
INSERT INTO `building` VALUES (1,'Computer Science Building','Main Campus - Building A'),(2,'Engineering Building','Main Campus - Building B'),(3,'Administration Building','Main Campus - Building C'),(4,'Science & Labs Building','Main Campus - Building D'),(5,'Student Center & Library','Main Campus - Building E');
/*!40000 ALTER TABLE `building` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `class`
--

DROP TABLE IF EXISTS `class`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `class` (
  `ClassID` int NOT NULL,
  `RoomNumber` varchar(20) DEFAULT NULL,
  `Capacity` int DEFAULT NULL,
  `BuildingID` int DEFAULT NULL,
  PRIMARY KEY (`ClassID`),
  KEY `BuildingID` (`BuildingID`),
  CONSTRAINT `class_ibfk_1` FOREIGN KEY (`BuildingID`) REFERENCES `building` (`BuildingID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `class`
--

LOCK TABLES `class` WRITE;
/*!40000 ALTER TABLE `class` DISABLE KEYS */;
INSERT INTO `class` VALUES (1,'A101',30,1),(2,'A102',35,1),(3,'A201',40,1),(4,'B101',30,2),(5,'B102',35,2),(6,'B201',40,2),(7,'C101',25,3),(8,'C102',30,3),(9,'A202',40,1),(10,'A301',45,1),(11,'A302',35,1),(12,'B202',40,2),(13,'B301',45,2),(14,'C201',30,3),(15,'D101',35,4),(16,'D102',35,4),(17,'D201',40,4),(18,'E101',50,5),(19,'E102',45,5),(20,'E201',40,5);
/*!40000 ALTER TABLE `class` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `club`
--

DROP TABLE IF EXISTS `club`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `club` (
  `ClubID` int NOT NULL,
  `ClubName` varchar(100) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ClubID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `club`
--

LOCK TABLES `club` WRITE;
/*!40000 ALTER TABLE `club` DISABLE KEYS */;
INSERT INTO `club` VALUES (1,'Programming Club','Coding club'),(2,'AI Club','Artificial intelligence and machine learning activities'),(3,'Cybersecurity Club','Security workshops and practical challenges'),(4,'Robotics Club','Robotics projects and competitions'),(5,'Technology Club','Technology events and student projects'),(6,'Data Science Club','Data analytics, visualization, and big data workshops'),(7,'Game Development Club','Game design, Unity/Unreal engines, and game jams'),(8,'Entrepreneurship & Innovation Club','Startups, hackathons, and tech entrepreneurship');
/*!40000 ALTER TABLE `club` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `course`
--

DROP TABLE IF EXISTS `course`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course` (
  `CourseID` int NOT NULL,
  `CourseName` varchar(100) DEFAULT NULL,
  `CreditHours` int DEFAULT NULL,
  `DepartmentID` int DEFAULT NULL,
  `InstructorID` int DEFAULT NULL,
  PRIMARY KEY (`CourseID`),
  KEY `DepartmentID` (`DepartmentID`),
  KEY `InstructorID` (`InstructorID`),
  CONSTRAINT `course_ibfk_1` FOREIGN KEY (`DepartmentID`) REFERENCES `department` (`DepartmentID`),
  CONSTRAINT `course_ibfk_2` FOREIGN KEY (`InstructorID`) REFERENCES `instructor` (`InstructorID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course`
--

LOCK TABLES `course` WRITE;
/*!40000 ALTER TABLE `course` DISABLE KEYS */;
INSERT INTO `course` VALUES (101,'Introduction to Programming',3,1,1),(102,'Database Systems',3,2,2),(103,'Data Structures',3,1,3),(104,'Software Engineering',3,3,4),(105,'Network Security',3,4,5),(106,'Artificial Intelligence',3,5,6),(107,'Web Development',3,3,1),(108,'Computer Networks',3,4,2),(109,'Systems Analysis',3,2,3),(110,'Machine Learning',3,5,6),(111,'Operating Systems',3,1,7),(112,'Algorithms Design and Analysis',3,1,12),(113,'Database Administration',3,2,8),(114,'Enterprise Resource Planning',3,2,13),(115,'Software Testing and Quality Assurance',3,3,9),(116,'Mobile Application Development',3,3,14),(117,'Cryptography and Information Security',3,4,10),(118,'Digital Forensics',3,4,15),(119,'Deep Learning',3,5,11),(120,'Natural Language Processing',3,5,6),(121,'Computer Architecture',3,1,1),(122,'Decision Support Systems',3,2,2),(123,'Human-Computer Interaction',3,3,4),(124,'Ethical Hacking',3,4,5),(125,'Computer Vision',3,5,11);
/*!40000 ALTER TABLE `course` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `courseplan`
--

DROP TABLE IF EXISTS `courseplan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `courseplan` (
  `PlanID` int NOT NULL,
  `DepartmentID` int DEFAULT NULL,
  `PlanName` varchar(100) DEFAULT NULL,
  `Description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`PlanID`),
  KEY `DepartmentID` (`DepartmentID`),
  CONSTRAINT `courseplan_ibfk_1` FOREIGN KEY (`DepartmentID`) REFERENCES `department` (`DepartmentID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courseplan`
--

LOCK TABLES `courseplan` WRITE;
/*!40000 ALTER TABLE `courseplan` DISABLE KEYS */;
INSERT INTO `courseplan` VALUES (1,1,'Computer Science Study Plan','Core computer science courses'),(2,2,'Information Systems Study Plan','Core information systems courses'),(3,3,'Software Engineering Study Plan','Core software engineering courses'),(4,4,'Cyber Security Study Plan','Core cybersecurity courses'),(5,5,'Artificial Intelligence Study Plan','Core artificial intelligence courses');
/*!40000 ALTER TABLE `courseplan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `courseplancourse`
--

DROP TABLE IF EXISTS `courseplancourse`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `courseplancourse` (
  `PlanID` int NOT NULL,
  `CourseID` int NOT NULL,
  `RecommendedSemester` int DEFAULT NULL,
  `IsRequired` tinyint DEFAULT NULL,
  PRIMARY KEY (`PlanID`,`CourseID`),
  KEY `CourseID` (`CourseID`),
  CONSTRAINT `courseplancourse_ibfk_1` FOREIGN KEY (`PlanID`) REFERENCES `courseplan` (`PlanID`),
  CONSTRAINT `courseplancourse_ibfk_2` FOREIGN KEY (`CourseID`) REFERENCES `course` (`CourseID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courseplancourse`
--

LOCK TABLES `courseplancourse` WRITE;
/*!40000 ALTER TABLE `courseplancourse` DISABLE KEYS */;
INSERT INTO `courseplancourse` VALUES (1,101,1,1),(1,103,2,1),(1,108,3,1),(1,111,4,1),(1,112,4,1),(1,121,3,1),(2,102,1,1),(2,107,3,0),(2,109,2,1),(2,113,4,1),(2,114,4,1),(2,122,3,0),(3,103,3,1),(3,104,2,1),(3,107,1,1),(3,115,4,1),(3,116,4,1),(3,123,3,1),(4,102,3,0),(4,105,2,1),(4,108,1,1),(4,117,4,1),(4,118,4,1),(4,124,3,1),(5,101,1,1),(5,106,2,1),(5,110,3,1),(5,119,4,1),(5,120,4,1),(5,125,3,0);
/*!40000 ALTER TABLE `courseplancourse` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `department`
--

DROP TABLE IF EXISTS `department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `department` (
  `DepartmentID` int NOT NULL,
  `DepartmentName` varchar(100) NOT NULL,
  `HeadInstructorID` int DEFAULT NULL,
  PRIMARY KEY (`DepartmentID`),
  UNIQUE KEY `HeadInstructorID` (`HeadInstructorID`),
  CONSTRAINT `fk_department_head_instructor` FOREIGN KEY (`HeadInstructorID`) REFERENCES `instructor` (`InstructorID`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `department`
--

LOCK TABLES `department` WRITE;
/*!40000 ALTER TABLE `department` DISABLE KEYS */;
INSERT INTO `department` VALUES (1,'Computer Science',NULL),(2,'Information Systems',NULL),(3,'Software Engineering',NULL),(4,'Cyber Security',NULL),(5,'Artificial Intelligence',NULL);
/*!40000 ALTER TABLE `department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `enrollment`
--

DROP TABLE IF EXISTS `enrollment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `enrollment` (
  `EnrollmentID` int NOT NULL AUTO_INCREMENT,
  `StudentID` int NOT NULL,
  `CourseID` int NOT NULL,
  `SemesterID` int NOT NULL,
  `EnrollmentDate` date DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`EnrollmentID`),
  UNIQUE KEY `Enrollment_index_0` (`StudentID`,`CourseID`,`SemesterID`),
  KEY `CourseID` (`CourseID`),
  KEY `SemesterID` (`SemesterID`),
  CONSTRAINT `enrollment_ibfk_1` FOREIGN KEY (`StudentID`) REFERENCES `student` (`StudentID`),
  CONSTRAINT `enrollment_ibfk_2` FOREIGN KEY (`CourseID`) REFERENCES `course` (`CourseID`),
  CONSTRAINT `enrollment_ibfk_3` FOREIGN KEY (`SemesterID`) REFERENCES `semester` (`SemesterID`)
) ENGINE=InnoDB AUTO_INCREMENT=301 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enrollment`
--

LOCK TABLES `enrollment` WRITE;
/*!40000 ALTER TABLE `enrollment` DISABLE KEYS */;
INSERT INTO `enrollment` VALUES (1,4441594,101,1,'2026-08-24','Enrolled'),(2,4442465,102,1,'2026-08-24','Enrolled'),(3,4443184,103,1,'2026-08-24','Enrolled'),(4,4443901,104,1,'2026-08-24','Enrolled'),(5,4445928,105,1,'2026-08-24','Enrolled'),(6,4446832,106,1,'2026-08-24','Enrolled'),(7,4449275,107,1,'2026-08-24','Enrolled'),(8,4449462,108,1,'2026-08-24','Enrolled'),(9,4450372,109,1,'2026-08-24','Enrolled'),(10,4451048,110,1,'2026-08-24','Enrolled'),(11,4451850,101,1,'2026-08-25','Enrolled'),(12,4454119,102,1,'2026-08-25','Enrolled'),(13,4456028,103,1,'2026-08-25','Enrolled'),(14,4457356,104,1,'2026-08-25','Enrolled'),(15,4458291,105,1,'2026-08-25','Enrolled'),(16,4460812,106,1,'2026-08-25','Enrolled'),(17,4462905,107,1,'2026-08-25','Enrolled'),(18,4463718,108,1,'2026-08-25','Enrolled'),(19,4463912,109,1,'2026-08-25','Enrolled'),(20,4465683,110,1,'2026-08-25','Enrolled'),(21,4467326,101,1,'2026-08-26','Enrolled'),(22,4468493,102,1,'2026-08-26','Enrolled'),(23,4470547,103,1,'2026-08-26','Enrolled'),(24,4471469,104,1,'2026-08-26','Enrolled'),(25,4472137,105,1,'2026-08-26','Enrolled'),(26,4475091,106,1,'2026-08-26','Enrolled'),(27,4477381,107,1,'2026-08-26','Enrolled'),(28,4478231,108,1,'2026-08-26','Enrolled'),(29,4478245,109,1,'2026-08-26','Enrolled'),(30,4479104,110,1,'2026-08-26','Enrolled'),(31,4468716,114,1,'2026-08-27','Enrolled'),(32,4469400,117,1,'2026-08-25','Completed'),(33,4451603,102,1,'2026-08-28','Enrolled'),(34,4475091,124,2,'2027-01-11','Enrolled'),(35,4449275,112,1,'2026-08-26','Completed'),(36,4470318,111,1,'2026-08-26','Enrolled'),(37,4464867,110,1,'2026-08-26','Enrolled'),(38,4466632,105,1,'2026-08-27','Enrolled'),(39,4473122,124,2,'2027-01-11','Enrolled'),(40,4454119,113,1,'2026-08-26','Enrolled'),(41,4449363,114,1,'2026-08-26','Enrolled'),(42,4463219,115,1,'2026-08-27','Enrolled'),(43,4479920,124,1,'2026-08-28','Enrolled'),(44,4472137,121,1,'2026-08-25','Enrolled'),(45,4473122,110,1,'2026-08-24','Enrolled'),(46,4442082,108,2,'2027-01-11','Enrolled'),(47,4479052,103,1,'2026-08-28','Completed'),(48,4448800,123,1,'2026-08-25','Enrolled'),(49,4446698,121,1,'2026-08-24','Completed'),(50,4479104,114,1,'2026-08-28','Enrolled'),(51,4463219,102,1,'2026-08-24','Completed'),(52,4462905,105,2,'2027-01-11','Enrolled'),(53,4466982,120,1,'2026-08-27','Enrolled'),(54,4470166,124,2,'2027-01-11','Enrolled'),(55,4486723,118,1,'2026-08-27','Enrolled'),(56,4462541,109,1,'2026-08-26','Enrolled'),(57,4479052,125,1,'2026-08-26','Enrolled'),(58,4462298,103,1,'2026-08-26','Enrolled'),(59,4455692,118,1,'2026-08-27','Enrolled'),(60,4475142,105,1,'2026-08-27','Enrolled'),(61,4456049,118,1,'2026-08-27','Enrolled'),(62,4458965,125,1,'2026-08-28','Enrolled'),(63,4458291,116,1,'2026-08-27','Enrolled'),(64,4484583,114,1,'2026-08-28','Enrolled'),(65,4486174,108,1,'2026-08-27','Enrolled'),(66,4441550,113,1,'2026-08-27','Enrolled'),(67,4476301,106,2,'2027-01-11','Completed'),(68,4470318,118,1,'2026-08-28','Enrolled'),(69,4472137,101,1,'2026-08-27','Enrolled'),(70,4448577,102,1,'2026-08-27','Enrolled'),(71,4456028,111,1,'2026-08-27','Enrolled'),(72,4451603,103,1,'2026-08-24','Enrolled'),(73,4457118,108,1,'2026-08-24','Enrolled'),(74,4478245,101,2,'2027-01-11','Enrolled'),(75,4440610,120,1,'2026-08-24','Enrolled'),(76,4467326,107,1,'2026-08-26','Enrolled'),(77,4447310,120,1,'2026-08-24','Enrolled'),(78,4479104,106,2,'2027-01-11','Enrolled'),(79,4441550,110,1,'2026-08-27','Completed'),(80,4459213,123,1,'2026-08-25','Enrolled'),(81,4445250,123,1,'2026-08-28','Completed'),(82,4481568,104,1,'2026-08-24','Enrolled'),(83,4457118,118,1,'2026-08-28','Enrolled'),(84,4471469,111,1,'2026-08-27','Enrolled'),(85,4445250,114,2,'2027-01-11','Enrolled'),(86,4484129,115,1,'2026-08-28','Enrolled'),(87,4472021,109,1,'2026-08-27','Completed'),(88,4463219,114,2,'2027-01-11','Enrolled'),(89,4456028,108,2,'2027-01-11','Enrolled'),(90,4485286,115,1,'2026-08-28','Enrolled'),(91,4473118,113,1,'2026-08-26','Enrolled'),(92,4448577,116,1,'2026-08-26','Enrolled'),(93,4453934,120,1,'2026-08-24','Enrolled'),(94,4465586,107,1,'2026-08-27','Enrolled'),(95,4466982,125,1,'2026-08-27','Enrolled'),(96,4462541,101,1,'2026-08-25','Enrolled'),(97,4454725,122,1,'2026-08-28','Enrolled'),(98,4457118,114,2,'2027-01-11','Enrolled'),(99,4457356,123,1,'2026-08-25','Enrolled'),(100,4445928,124,1,'2026-08-28','Enrolled'),(101,4478618,123,1,'2026-08-27','Enrolled'),(102,4453934,124,1,'2026-08-28','Enrolled'),(103,4453969,104,2,'2027-01-11','Enrolled'),(104,4457546,106,1,'2026-08-25','Enrolled'),(105,4453934,102,2,'2027-01-11','Enrolled'),(106,4475322,105,1,'2026-08-24','Enrolled'),(107,4484699,101,1,'2026-08-27','Enrolled'),(108,4456135,106,2,'2027-01-11','Enrolled'),(109,4484596,116,1,'2026-08-27','Enrolled'),(110,4443901,119,1,'2026-08-25','Enrolled'),(111,4481568,119,2,'2027-01-11','Enrolled'),(112,4451048,104,1,'2026-08-28','Enrolled'),(113,4479920,120,1,'2026-08-27','Enrolled'),(114,4486723,115,1,'2026-08-27','Enrolled'),(115,4454725,119,1,'2026-08-24','Enrolled'),(116,4478618,107,1,'2026-08-24','Enrolled'),(117,4447161,108,1,'2026-08-24','Enrolled'),(118,4460202,115,1,'2026-08-24','Enrolled'),(119,4450372,110,1,'2026-08-27','Enrolled'),(120,4443901,122,1,'2026-08-28','Enrolled'),(121,4472137,107,1,'2026-08-25','Enrolled'),(122,4486723,109,2,'2027-01-11','Enrolled'),(123,4447310,110,1,'2026-08-26','Enrolled'),(124,4462298,104,1,'2026-08-27','Enrolled'),(125,4452478,117,1,'2026-08-28','Enrolled'),(126,4442082,114,1,'2026-08-24','Enrolled'),(127,4444508,108,2,'2027-01-11','Enrolled'),(128,4467474,119,2,'2027-01-11','Dropped'),(129,4473122,109,1,'2026-08-25','Enrolled'),(130,4463283,117,1,'2026-08-25','Completed'),(131,4468493,114,1,'2026-08-24','Enrolled'),(132,4463283,112,1,'2026-08-24','Enrolled'),(133,4484583,106,1,'2026-08-26','Enrolled'),(134,4472137,113,2,'2027-01-11','Enrolled'),(135,4462905,103,1,'2026-08-27','Enrolled'),(136,4484596,117,2,'2027-01-11','Enrolled'),(137,4484699,118,1,'2026-08-28','Enrolled'),(138,4457546,120,1,'2026-08-24','Enrolled'),(139,4449363,109,1,'2026-08-27','Completed'),(140,4485286,123,1,'2026-08-28','Enrolled'),(141,4480979,108,1,'2026-08-24','Enrolled'),(142,4466632,114,1,'2026-08-24','Dropped'),(143,4463219,104,1,'2026-08-26','Enrolled'),(144,4465070,123,1,'2026-08-27','Enrolled'),(145,4451048,115,1,'2026-08-28','Enrolled'),(146,4465070,124,2,'2027-01-11','Completed'),(147,4453934,125,1,'2026-08-28','Enrolled'),(148,4452478,101,1,'2026-08-28','Enrolled'),(149,4468493,122,1,'2026-08-28','Enrolled'),(150,4463718,112,1,'2026-08-27','Enrolled'),(151,4462905,111,2,'2027-01-11','Dropped'),(152,4450899,119,1,'2026-08-27','Completed'),(153,4442082,111,1,'2026-08-27','Enrolled'),(154,4458965,122,1,'2026-08-25','Enrolled'),(155,4463912,102,1,'2026-08-26','Dropped'),(156,4484699,104,2,'2027-01-11','Enrolled'),(157,4465683,115,1,'2026-08-25','Enrolled'),(158,4443901,116,1,'2026-08-28','Enrolled'),(159,4475142,113,1,'2026-08-28','Completed'),(160,4458291,111,1,'2026-08-27','Completed'),(161,4443665,108,1,'2026-08-25','Completed'),(162,4478231,103,1,'2026-08-24','Enrolled'),(163,4462298,106,1,'2026-08-24','Completed'),(164,4456028,102,1,'2026-08-25','Enrolled'),(165,4451048,117,1,'2026-08-25','Enrolled'),(166,4447310,106,1,'2026-08-28','Completed'),(167,4475091,108,1,'2026-08-25','Enrolled'),(168,4463219,121,1,'2026-08-24','Enrolled'),(169,4486389,115,2,'2027-01-11','Enrolled'),(170,4447161,103,1,'2026-08-28','Enrolled'),(171,4454119,121,2,'2027-01-11','Enrolled'),(172,4462905,110,1,'2026-08-27','Enrolled'),(173,4445250,108,1,'2026-08-26','Enrolled'),(174,4475322,110,1,'2026-08-27','Enrolled'),(175,4453934,101,1,'2026-08-24','Enrolled'),(176,4486723,120,1,'2026-08-26','Enrolled'),(177,4479104,108,1,'2026-08-25','Enrolled'),(178,4470318,109,1,'2026-08-25','Enrolled'),(179,4470547,104,2,'2027-01-11','Enrolled'),(180,4454725,115,1,'2026-08-25','Enrolled'),(181,4444508,110,1,'2026-08-25','Enrolled'),(182,4445957,118,2,'2027-01-11','Enrolled'),(183,4464867,109,2,'2027-01-11','Enrolled'),(184,4483891,116,2,'2027-01-11','Enrolled'),(185,4484699,111,2,'2027-01-11','Enrolled'),(186,4443901,105,1,'2026-08-27','Enrolled'),(187,4484348,118,1,'2026-08-24','Enrolled'),(188,4451850,118,1,'2026-08-26','Enrolled'),(189,4468493,113,2,'2027-01-11','Completed'),(190,4445250,122,1,'2026-08-28','Enrolled'),(191,4456028,120,1,'2026-08-27','Enrolled'),(192,4486723,123,1,'2026-08-25','Enrolled'),(193,4442082,102,1,'2026-08-24','Enrolled'),(194,4450899,118,1,'2026-08-28','Enrolled'),(195,4460812,119,1,'2026-08-27','Enrolled'),(196,4472021,104,2,'2027-01-11','Enrolled'),(197,4453934,102,1,'2026-08-27','Enrolled'),(198,4450899,112,1,'2026-08-28','Enrolled'),(199,4486389,121,1,'2026-08-25','Enrolled'),(200,4445928,115,1,'2026-08-28','Enrolled'),(201,4440610,102,1,'2026-08-25','Enrolled'),(202,4479753,119,1,'2026-08-28','Enrolled'),(203,4449363,119,1,'2026-08-26','Completed'),(204,4479104,105,1,'2026-08-26','Enrolled'),(205,4484583,105,2,'2027-01-11','Enrolled'),(206,4480979,106,1,'2026-08-25','Completed'),(207,4440512,112,1,'2026-08-26','Enrolled'),(208,4440610,106,1,'2026-08-27','Enrolled'),(209,4465683,104,1,'2026-08-26','Enrolled'),(210,4465070,119,1,'2026-08-28','Enrolled'),(211,4442082,124,1,'2026-08-28','Completed'),(212,4454119,115,1,'2026-08-27','Enrolled'),(213,4484348,113,1,'2026-08-27','Enrolled'),(214,4443901,103,1,'2026-08-25','Enrolled'),(215,4466632,123,1,'2026-08-28','Dropped'),(216,4454040,115,1,'2026-08-24','Enrolled'),(217,4484583,121,1,'2026-08-25','Enrolled'),(218,4461859,115,2,'2027-01-11','Enrolled'),(219,4483891,115,1,'2026-08-26','Enrolled'),(220,4461654,111,1,'2026-08-25','Enrolled'),(221,4475091,116,1,'2026-08-24','Enrolled'),(222,4461859,104,1,'2026-08-25','Enrolled'),(223,4466982,102,1,'2026-08-26','Enrolled'),(224,4473118,104,1,'2026-08-27','Completed'),(225,4484699,124,1,'2026-08-26','Enrolled'),(226,4449462,105,1,'2026-08-24','Enrolled'),(227,4478618,109,1,'2026-08-28','Enrolled'),(228,4479052,120,1,'2026-08-24','Enrolled'),(229,4469400,122,2,'2027-01-11','Enrolled'),(230,4448577,109,1,'2026-08-26','Enrolled'),(231,4457118,101,1,'2026-08-27','Enrolled'),(232,4443665,105,1,'2026-08-24','Dropped'),(233,4478231,117,1,'2026-08-26','Enrolled'),(234,4447161,112,1,'2026-08-28','Enrolled'),(235,4468716,103,2,'2027-01-11','Enrolled'),(236,4478245,120,1,'2026-08-27','Enrolled'),(237,4472137,114,1,'2026-08-26','Enrolled'),(238,4449462,125,1,'2026-08-24','Enrolled'),(239,4453969,122,1,'2026-08-26','Enrolled'),(240,4442082,108,1,'2026-08-24','Enrolled'),(241,4449363,110,2,'2027-01-11','Enrolled'),(242,4445928,101,1,'2026-08-25','Enrolled'),(243,4458291,118,1,'2026-08-26','Enrolled'),(244,4443901,113,2,'2027-01-11','Enrolled'),(245,4440610,115,2,'2027-01-11','Completed'),(246,4467474,114,1,'2026-08-27','Enrolled'),(247,4454040,104,1,'2026-08-25','Dropped'),(248,4480979,120,1,'2026-08-26','Enrolled'),(249,4444508,114,2,'2027-01-11','Enrolled'),(250,4468711,113,1,'2026-08-26','Enrolled'),(251,4478231,111,1,'2026-08-24','Enrolled'),(252,4465070,121,1,'2026-08-26','Enrolled'),(253,4457118,124,2,'2027-01-11','Enrolled'),(254,4446698,108,1,'2026-08-25','Enrolled'),(255,4469400,105,1,'2026-08-25','Enrolled'),(256,4479052,121,1,'2026-08-28','Enrolled'),(257,4462541,122,2,'2027-01-11','Enrolled'),(258,4471246,120,1,'2026-08-26','Dropped'),(259,4446832,115,1,'2026-08-26','Enrolled'),(260,4479920,109,1,'2026-08-24','Enrolled'),(261,4443184,112,2,'2027-01-11','Enrolled'),(262,4484596,103,1,'2026-08-27','Enrolled'),(263,4468493,118,2,'2027-01-11','Enrolled'),(264,4442082,115,2,'2027-01-11','Enrolled'),(265,4448800,111,1,'2026-08-24','Enrolled'),(266,4462541,104,2,'2027-01-11','Enrolled'),(267,4476210,103,1,'2026-08-25','Enrolled'),(268,4476154,115,2,'2027-01-11','Enrolled'),(269,4470166,106,1,'2026-08-27','Completed'),(270,4460202,125,1,'2026-08-26','Enrolled'),(271,4443665,111,1,'2026-08-26','Enrolled'),(272,4451603,124,2,'2027-01-11','Dropped'),(273,4457118,110,2,'2027-01-11','Enrolled'),(274,4459213,105,1,'2026-08-26','Completed'),(275,4466982,113,1,'2026-08-25','Enrolled'),(276,4473118,123,2,'2027-01-11','Enrolled'),(277,4475091,117,1,'2026-08-28','Enrolled'),(278,4457546,101,1,'2026-08-25','Enrolled'),(279,4456135,125,1,'2026-08-25','Enrolled'),(280,4446832,103,1,'2026-08-28','Enrolled'),(281,4479052,118,2,'2027-01-11','Completed'),(282,4441594,122,1,'2026-08-25','Enrolled'),(283,4468716,113,1,'2026-08-28','Enrolled'),(284,4481568,106,1,'2026-08-26','Enrolled'),(285,4473122,124,1,'2026-08-26','Enrolled'),(286,4478245,124,1,'2026-08-25','Enrolled'),(287,4454725,116,2,'2027-01-11','Enrolled'),(288,4473122,119,2,'2027-01-11','Enrolled'),(289,4453969,125,1,'2026-08-25','Enrolled'),(290,4481905,107,2,'2027-01-11','Enrolled'),(291,4484699,112,1,'2026-08-28','Enrolled'),(292,4484348,104,1,'2026-08-26','Enrolled'),(293,4462541,117,1,'2026-08-25','Enrolled'),(294,4481905,115,2,'2027-01-11','Completed'),(295,4460812,102,1,'2026-08-27','Enrolled'),(296,4443994,112,1,'2026-08-24','Enrolled'),(297,4484250,123,1,'2026-08-25','Enrolled'),(298,4441594,110,2,'2027-01-11','Enrolled'),(299,4484129,105,1,'2026-08-28','Enrolled'),(300,4440212,103,1,'2026-08-25','Enrolled');
/*!40000 ALTER TABLE `enrollment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exam`
--

DROP TABLE IF EXISTS `exam`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exam` (
  `ExamID` int NOT NULL,
  `CourseID` int DEFAULT NULL,
  `ExamDate` date DEFAULT NULL,
  `ExamType` varchar(30) DEFAULT NULL,
  `TotalMarks` int DEFAULT NULL,
  PRIMARY KEY (`ExamID`),
  KEY `CourseID` (`CourseID`),
  CONSTRAINT `exam_ibfk_1` FOREIGN KEY (`CourseID`) REFERENCES `course` (`CourseID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exam`
--

LOCK TABLES `exam` WRITE;
/*!40000 ALTER TABLE `exam` DISABLE KEYS */;
INSERT INTO `exam` VALUES (201,101,'2026-10-18','Midterm',30),(202,102,'2026-10-19','Midterm',30),(203,103,'2026-10-20','Midterm',30),(204,104,'2026-10-21','Midterm',30),(205,105,'2026-10-22','Midterm',30),(206,106,'2026-10-25','Midterm',30),(207,107,'2026-10-26','Midterm',30),(208,108,'2026-10-27','Midterm',30),(209,109,'2026-10-28','Midterm',30),(210,110,'2026-10-29','Midterm',30),(211,111,'2026-11-10','Midterm',30),(212,112,'2026-11-11','Midterm',30),(213,113,'2026-11-12','Midterm',30),(214,114,'2026-11-13','Midterm',30),(215,115,'2026-11-14','Midterm',30),(216,116,'2026-11-15','Midterm',30),(217,117,'2026-11-16','Midterm',30),(218,118,'2026-11-17','Midterm',30),(219,119,'2026-11-18','Midterm',30),(220,120,'2026-11-19','Midterm',30),(221,121,'2026-11-20','Midterm',30),(222,122,'2026-11-21','Midterm',30),(223,123,'2026-11-22','Midterm',30),(224,124,'2026-11-23','Midterm',30),(225,125,'2026-11-24','Midterm',30),(226,101,'2026-12-06','Final',40),(227,102,'2026-12-07','Final',40),(228,103,'2026-12-08','Final',40),(229,104,'2026-12-09','Final',40),(230,105,'2026-12-10','Final',40);
/*!40000 ALTER TABLE `exam` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `grade`
--

DROP TABLE IF EXISTS `grade`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `grade` (
  `GradeID` int NOT NULL AUTO_INCREMENT,
  `StudentID` int NOT NULL,
  `ExamID` int NOT NULL,
  `Score` decimal(5,2) DEFAULT NULL,
  PRIMARY KEY (`GradeID`),
  UNIQUE KEY `Grade_index_1` (`StudentID`,`ExamID`),
  KEY `ExamID` (`ExamID`),
  CONSTRAINT `grade_ibfk_1` FOREIGN KEY (`StudentID`) REFERENCES `student` (`StudentID`),
  CONSTRAINT `grade_ibfk_2` FOREIGN KEY (`ExamID`) REFERENCES `exam` (`ExamID`)
) ENGINE=InnoDB AUTO_INCREMENT=251 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grade`
--

LOCK TABLES `grade` WRITE;
/*!40000 ALTER TABLE `grade` DISABLE KEYS */;
INSERT INTO `grade` VALUES (1,4441594,201,92.50),(2,4442465,201,85.00),(3,4443184,201,88.75),(4,4443901,201,79.00),(5,4445928,201,95.00),(6,4446832,201,84.50),(7,4449275,201,89.00),(8,4449462,201,76.25),(9,4450372,201,87.50),(10,4451048,201,83.00),(11,4451850,201,81.50),(12,4454119,201,91.00),(13,4463219,218,86.33),(14,4454725,209,75.49),(15,4485286,216,79.48),(16,4480979,224,79.61),(17,4484250,211,96.29),(18,4458217,211,77.52),(19,4467326,228,70.30),(20,4446698,201,71.78),(21,4489971,219,83.72),(22,4460812,210,67.72),(23,4456049,208,76.24),(24,4484129,208,80.72),(25,4472021,222,74.66),(26,4478618,227,80.32),(27,4476301,221,89.73),(28,4462905,206,89.48),(29,4457356,206,67.25),(30,4466282,216,68.90),(31,4485651,218,99.14),(32,4443184,217,63.27),(33,4484348,203,97.44),(34,4473118,202,90.66),(35,4460202,205,93.60),(36,4450372,203,88.52),(37,4440512,207,80.96),(38,4458217,202,85.17),(39,4473118,230,85.12),(40,4463718,222,80.29),(41,4440212,218,82.69),(42,4440512,201,81.85),(43,4453934,218,98.66),(44,4440610,217,92.49),(45,4473122,214,92.23),(46,4486723,206,66.01),(47,4444549,217,67.58),(48,4448800,220,81.74),(49,4481905,212,72.02),(50,4459213,203,75.99),(51,4459445,215,83.19),(52,4475322,208,73.25),(53,4483891,228,65.02),(54,4484583,221,90.48),(55,4444508,213,76.22),(56,4466632,216,64.10),(57,4440512,223,68.43),(58,4463912,228,78.27),(59,4479753,211,83.22),(60,4484583,204,95.55),(61,4486925,202,70.62),(62,4486389,228,87.96),(63,4467326,216,72.17),(64,4487029,203,87.67),(65,4453934,229,82.36),(66,4472137,202,68.73),(67,4484348,211,62.59),(68,4449363,219,67.41),(69,4483891,223,92.78),(70,4454119,206,83.15),(71,4467326,227,93.85),(72,4473122,229,82.27),(73,4458965,225,89.74),(74,4479920,223,89.16),(75,4464867,224,98.54),(76,4442465,204,78.39),(77,4484250,203,74.77),(78,4479052,220,97.81),(79,4459213,225,74.24),(80,4471246,209,91.38),(81,4462541,216,70.56),(82,4466632,213,78.19),(83,4475091,219,86.78),(84,4443994,225,85.20),(85,4480979,208,88.74),(86,4443994,209,67.78),(87,4476210,226,85.77),(88,4477762,213,73.88),(89,4445250,203,62.19),(90,4454725,215,75.50),(91,4452478,204,66.97),(92,4448577,214,78.83),(93,4466982,217,77.30),(94,4441550,203,75.27),(95,4444508,220,84.43),(96,4456028,228,76.45),(97,4454040,214,76.54),(98,4443994,224,95.79),(99,4486389,208,83.45),(100,4447310,222,76.28),(101,4446416,209,73.29),(102,4463912,205,64.37),(103,4461859,209,77.79),(104,4463718,226,64.88),(105,4451603,208,89.03),(106,4463912,220,85.13),(107,4462905,204,67.08),(108,4440212,213,74.46),(109,4470318,213,92.15),(110,4456049,215,74.55),(111,4481905,227,94.23),(112,4468716,205,73.27),(113,4469400,223,69.53),(114,4455692,206,98.17),(115,4455692,210,89.56),(116,4471246,216,98.29),(117,4479753,208,74.22),(118,4453934,227,91.47),(119,4457546,204,96.95),(120,4449275,219,99.40),(121,4448577,222,90.79),(122,4441550,224,79.31),(123,4476154,207,78.44),(124,4454040,227,87.98),(125,4481905,228,91.84),(126,4460202,222,80.72),(127,4471246,210,71.08),(128,4472137,205,88.82),(129,4479920,213,64.77),(130,4468716,216,83.83),(131,4466193,217,96.63),(132,4484699,223,77.69),(133,4441594,226,98.32),(134,4475322,229,92.46),(135,4468716,221,96.29),(136,4445250,225,71.31),(137,4473118,212,68.24),(138,4470166,202,83.12),(139,4471469,222,86.25),(140,4478245,211,98.21),(141,4461859,204,62.40),(142,4451850,208,81.15),(143,4465586,218,83.77),(144,4467474,208,78.72),(145,4459213,215,90.96),(146,4468711,223,80.77),(147,4457118,201,80.10),(148,4486925,203,66.35),(149,4477381,205,75.06),(150,4456135,215,91.41),(151,4465586,216,75.06),(152,4444549,215,89.07),(153,4462541,211,64.52),(154,4442082,226,88.65),(155,4440610,228,74.87),(156,4445250,222,92.00),(157,4489971,224,71.15),(158,4448414,218,68.01),(159,4466982,214,97.94),(160,4450372,226,77.19),(161,4448577,206,86.02),(162,4461859,213,63.09),(163,4470166,229,69.40),(164,4468711,214,76.58),(165,4449363,209,90.21),(166,4481568,226,64.35),(167,4445250,226,94.70),(168,4448577,212,74.22),(169,4451850,222,94.35),(170,4465683,221,73.75),(171,4458965,220,76.72),(172,4445613,212,75.20),(173,4462905,220,68.47),(174,4473122,223,92.02),(175,4486925,220,84.13),(176,4473122,205,73.74),(177,4450899,210,66.39),(178,4458217,223,67.30),(179,4458965,214,84.37),(180,4467474,213,77.86),(181,4463723,221,82.15),(182,4486925,221,96.90),(183,4447310,216,72.83),(184,4448577,211,93.57),(185,4470318,202,94.46),(186,4440512,216,67.12),(187,4481905,213,98.14),(188,4464867,221,80.56),(189,4475091,216,77.59),(190,4484250,215,80.33),(191,4443994,219,63.16),(192,4478618,208,72.95),(193,4453934,208,82.16),(194,4447310,225,79.15),(195,4478231,225,90.72),(196,4466632,217,66.25),(197,4445613,209,91.07),(198,4483891,212,82.33),(199,4478245,202,90.50),(200,4462298,218,70.20),(201,4461654,204,89.60),(202,4472021,225,71.28),(203,4484699,202,78.86),(204,4457118,228,92.63),(205,4462298,228,99.27),(206,4479104,226,70.89),(207,4481568,224,84.05),(208,4476154,220,85.73),(209,4447310,220,67.22),(210,4449363,227,69.76),(211,4443184,219,75.16),(212,4453934,220,82.20),(213,4456028,223,72.97),(214,4467474,209,97.71),(215,4465070,229,87.47),(216,4444549,205,98.10),(217,4479753,214,96.45),(218,4453934,228,86.60),(219,4475322,228,66.98),(220,4446698,223,74.08),(221,4451048,225,93.63),(222,4459213,216,67.33),(223,4470547,209,85.54),(224,4458291,215,64.83),(225,4479920,229,90.83),(226,4459445,217,90.12),(227,4475142,230,94.90),(228,4462905,216,74.27),(229,4440212,228,91.03),(230,4477381,203,89.41),(231,4462905,221,86.91),(232,4457356,228,64.37),(233,4466193,213,70.17),(234,4461654,227,69.94),(235,4452478,211,93.06),(236,4456135,218,83.67),(237,4463723,226,74.89),(238,4475091,225,63.82),(239,4444549,221,91.40),(240,4462905,201,66.66),(241,4484583,206,78.55),(242,4440212,214,69.59),(243,4445957,229,86.37),(244,4447161,228,96.98),(245,4453934,203,86.55),(246,4451603,203,75.94),(247,4486389,221,68.21),(248,4459213,221,73.46),(249,4475322,225,70.78),(250,4472021,203,88.39);
/*!40000 ALTER TABLE `grade` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `instructor`
--

DROP TABLE IF EXISTS `instructor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `instructor` (
  `InstructorID` int NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `DepartmentID` int DEFAULT NULL,
  `UserID` int DEFAULT NULL,
  PRIMARY KEY (`InstructorID`),
  UNIQUE KEY `Email` (`Email`),
  UNIQUE KEY `UserID` (`UserID`),
  KEY `DepartmentID` (`DepartmentID`),
  CONSTRAINT `fk_instructor_user` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `instructor_ibfk_1` FOREIGN KEY (`DepartmentID`) REFERENCES `department` (`DepartmentID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `instructor`
--

LOCK TABLES `instructor` WRITE;
/*!40000 ALTER TABLE `instructor` DISABLE KEYS */;
INSERT INTO `instructor` VALUES (1,'Murdi Ghurmallah Hasan Al-Zahrani','mgzahrani@uqu.edu.sa',1,31),(2,'Mohammed Juraif Awadh Al-Sulami','mjasulami@uqu.edu.sa',2,32),(3,'Ashraf Mohammed Salih Eid','amsaleid@uqu.edu.sa',3,33),(4,'Turki Ali Hasin Al-Ghamdi','taghamdi@uqu.edu.sa',4,34),(5,'Jumana Mohammed Faraj Al-Wafi','jmalwafi@uqu.edu.sa',5,35),(6,'Raed Nabil Saeed Ghazawi','rnghazawi@uqu.edu.sa',1,36),(7,'Khalid Ibrahim Mansour Al-Harbi','kimalharbi@uqu.edu.sa',1,38),(8,'Sami Abdullah Nasser Al-Otaibi','sanaotaibi@uqu.edu.sa',2,39),(9,'Noura Fahad Abdulaziz Al-Qahtani','nfaqahtani@uqu.edu.sa',3,40),(10,'Reem Saad Mohammed Al-Ghamdi','rsmghamdi@uqu.edu.sa',4,41),(11,'Tariq Abdulrahman Saleh Al-Zahrani','taszahrani@uqu.edu.sa',5,42),(12,'Maha Omar Hassan Al-Subaie','mohsubaie@uqu.edu.sa',1,43),(13,'Majed Yousef Ali Al-Malki','myamalki@uqu.edu.sa',2,44),(14,'Huda Salman Rashid Al-Shahrani','hsrshahrani@uqu.edu.sa',3,45),(15,'Waleed Hamad Majed Al-Dosari','whmdosari@uqu.edu.sa',4,46);
/*!40000 ALTER TABLE `instructor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `schedule`
--

DROP TABLE IF EXISTS `schedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `schedule` (
  `ScheduleID` int NOT NULL,
  `CourseID` int DEFAULT NULL,
  `ClassID` int DEFAULT NULL,
  `SemesterID` int DEFAULT NULL,
  `Day` varchar(15) DEFAULT NULL,
  `StartTime` time DEFAULT NULL,
  `EndTime` time DEFAULT NULL,
  PRIMARY KEY (`ScheduleID`),
  KEY `CourseID` (`CourseID`),
  KEY `ClassID` (`ClassID`),
  KEY `SemesterID` (`SemesterID`),
  CONSTRAINT `schedule_ibfk_1` FOREIGN KEY (`CourseID`) REFERENCES `course` (`CourseID`),
  CONSTRAINT `schedule_ibfk_2` FOREIGN KEY (`ClassID`) REFERENCES `class` (`ClassID`),
  CONSTRAINT `schedule_ibfk_3` FOREIGN KEY (`SemesterID`) REFERENCES `semester` (`SemesterID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `schedule`
--

LOCK TABLES `schedule` WRITE;
/*!40000 ALTER TABLE `schedule` DISABLE KEYS */;
INSERT INTO `schedule` VALUES (1,101,1,1,'Sunday','08:00:00','09:30:00'),(2,102,2,1,'Sunday','10:00:00','11:30:00'),(3,103,3,1,'Monday','08:00:00','09:30:00'),(4,104,4,1,'Monday','10:00:00','11:30:00'),(5,105,5,1,'Tuesday','08:00:00','09:30:00'),(6,106,6,1,'Tuesday','10:00:00','11:30:00'),(7,107,7,1,'Wednesday','08:00:00','09:30:00'),(8,108,8,1,'Wednesday','10:00:00','11:30:00'),(9,109,1,2,'Thursday','08:00:00','09:30:00'),(10,110,2,2,'Thursday','10:00:00','11:30:00'),(11,111,11,1,'Monday','13:00:00','14:30:00'),(12,112,12,1,'Tuesday','08:00:00','09:30:00'),(13,113,13,1,'Wednesday','10:00:00','11:30:00'),(14,114,14,1,'Thursday','13:00:00','14:30:00'),(15,115,15,1,'Sunday','08:00:00','09:30:00'),(16,116,16,1,'Monday','10:00:00','11:30:00'),(17,117,17,1,'Tuesday','13:00:00','14:30:00'),(18,118,18,1,'Wednesday','08:00:00','09:30:00'),(19,119,19,1,'Thursday','10:00:00','11:30:00'),(20,120,20,1,'Sunday','13:00:00','14:30:00'),(21,121,1,2,'Monday','08:00:00','09:30:00'),(22,122,2,2,'Tuesday','10:00:00','11:30:00'),(23,123,3,2,'Wednesday','13:00:00','14:30:00'),(24,124,4,2,'Thursday','08:00:00','09:30:00'),(25,125,5,2,'Sunday','10:00:00','11:30:00'),(26,101,6,2,'Monday','13:00:00','14:30:00'),(27,102,7,2,'Tuesday','13:00:00','14:30:00'),(28,103,8,2,'Wednesday','13:00:00','14:30:00'),(29,104,9,2,'Thursday','13:00:00','14:30:00'),(30,105,10,2,'Sunday','13:00:00','14:30:00');
/*!40000 ALTER TABLE `schedule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `semester`
--

DROP TABLE IF EXISTS `semester`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `semester` (
  `SemesterID` int NOT NULL,
  `SemesterName` varchar(50) DEFAULT NULL,
  `StartDate` date DEFAULT NULL,
  `EndDate` date DEFAULT NULL,
  PRIMARY KEY (`SemesterID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `semester`
--

LOCK TABLES `semester` WRITE;
/*!40000 ALTER TABLE `semester` DISABLE KEYS */;
INSERT INTO `semester` VALUES (1,'First Semester 2026','2026-08-23','2026-12-17'),(2,'Second Semester 2027','2027-01-10','2027-05-20'),(3,'Summer Semester 2027','2027-06-06','2027-08-05'),(4,'First Semester 2027','2027-08-29','2027-12-23');
/*!40000 ALTER TABLE `semester` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student`
--

DROP TABLE IF EXISTS `student`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student` (
  `StudentID` int NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `DepartmentID` int DEFAULT NULL,
  `ClubID` int DEFAULT NULL,
  `UserID` int DEFAULT NULL,
  PRIMARY KEY (`StudentID`),
  UNIQUE KEY `Email` (`Email`),
  UNIQUE KEY `UserID` (`UserID`),
  KEY `DepartmentID` (`DepartmentID`),
  KEY `ClubID` (`ClubID`),
  CONSTRAINT `fk_student_user` FOREIGN KEY (`UserID`) REFERENCES `users` (`UserID`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `student_ibfk_1` FOREIGN KEY (`DepartmentID`) REFERENCES `department` (`DepartmentID`),
  CONSTRAINT `student_ibfk_2` FOREIGN KEY (`ClubID`) REFERENCES `club` (`ClubID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student`
--

LOCK TABLES `student` WRITE;
/*!40000 ALTER TABLE `student` DISABLE KEYS */;
INSERT INTO `student` VALUES (4440212,'Ibrahim Khalid Al-Shahrani','s4440212@uqu.edu.sa',5,2,76),(4440512,'Emad Abdulrahman Al-Malki','s4440512@uqu.edu.sa',5,2,116),(4440610,'Mazen Saad Al-Harbi','s4440610@uqu.edu.sa',1,NULL,112),(4441550,'Omar Nasser Al-Mutrafi','s4441550@uqu.edu.sa',2,5,133),(4441594,'Raad Saud Al-Omairi','s4441594@uqu.edu.sa',3,1,13),(4442082,'Mohammed Ali Al-Sulami','s4442082@uqu.edu.sa',4,4,50),(4442465,'Munther Abdulrahman Al-Hudhali','s4442465@uqu.edu.sa',4,1,21),(4443184,'Azzam Thabit Al-Luqmani','s4443184@uqu.edu.sa',1,1,5),(4443665,'Hassan Abdullah Al-Mutrafi','s4443665@uqu.edu.sa',4,7,65),(4443901,'Mohammed Eid Al-Otaibi','s4443901@uqu.edu.sa',5,2,29),(4443994,'Nasser Abdullah Al-Ghamdi','s4443994@uqu.edu.sa',3,NULL,104),(4444508,'Hussein Omar Al-Thaqafi','s4444508@uqu.edu.sa',3,3,114),(4444549,'Yousef Omar Al-Khedhidi','s4444549@uqu.edu.sa',3,NULL,134),(4445250,'Fahad Ali Al-Luqmani','s4445250@uqu.edu.sa',5,2,106),(4445613,'Adel Ali Al-Omairi','s4445613@uqu.edu.sa',5,3,81),(4445928,'Mohammed Adnan Al-Sulimani','s4445928@uqu.edu.sa',5,2,25),(4445957,'Abdullah Saad Al-Qahtani','s4445957@uqu.edu.sa',5,3,71),(4446416,'Abdullah Mohammed Al-Harbi','s4446416@uqu.edu.sa',2,4,98),(4446698,'Faisal Nasser Al-Otaibi','s4446698@uqu.edu.sa',4,6,55),(4446832,'Faisal Salih Al-Qurashi','s4446832@uqu.edu.sa',3,2,17),(4447161,'Hussein Salman Al-Sulami','s4447161@uqu.edu.sa',4,NULL,95),(4447310,'Tariq Hassan Al-Maliki','s4447310@uqu.edu.sa',4,8,75),(4448414,'Waleed Khalid Al-Qurashi','s4448414@uqu.edu.sa',1,NULL,82),(4448577,'Majed Turki Al-Mutrafi','s4448577@uqu.edu.sa',5,2,111),(4448800,'Ibrahim Saad Al-Otaibi','s4448800@uqu.edu.sa',1,NULL,117),(4449275,'Yazeed Turki Al-Sharif','s4449275@uqu.edu.sa',1,3,4),(4449363,'Ibrahim Fahad Al-Sharif','s4449363@uqu.edu.sa',2,NULL,68),(4449462,'Abdulsamad Khalid Khan','s4449462@uqu.edu.sa',2,3,9),(4450187,'Yousef Abdulrahman Al-Luqmani','s4450187@uqu.edu.sa',2,4,118),(4450372,'Mohammed Abdulmonem Al-Harbi','s4450372@uqu.edu.sa',4,3,24),(4450899,'Badr Mansour Al-Dosari','s4450899@uqu.edu.sa',3,4,99),(4451048,'Abdulrahman Ahmed Sumait','s4451048@uqu.edu.sa',1,4,3),(4451603,'Badr Mohammed Al-Maliki','s4451603@uqu.edu.sa',3,6,129),(4451850,'Abdullah Hasan Al-Asmari','s4451850@uqu.edu.sa',2,4,8),(4452478,'Turki Saad Al-Malki','s4452478@uqu.edu.sa',1,7,92),(4453934,'Adel Nasser Al-Khedhidi','s4453934@uqu.edu.sa',1,8,67),(4453969,'Sami Saleh Al-Qahtani','s4453969@uqu.edu.sa',2,6,113),(4454040,'Hisham Fahad Al-Balawi','s4454040@uqu.edu.sa',4,NULL,90),(4454119,'Hatim Salih Al-Khedhidi','s4454119@uqu.edu.sa',3,4,16),(4454725,'Saud Ahmed Al-Zahrani','s4454725@uqu.edu.sa',5,NULL,86),(4455692,'Abdullah Ibrahim Al-Hudhali','s4455692@uqu.edu.sa',4,2,80),(4456028,'Abdulhadi Saad Al-Otaibi','s4456028@uqu.edu.sa',2,NULL,12),(4456049,'Hassan Fahad Al-Balawi','s4456049@uqu.edu.sa',2,2,48),(4456135,'Ammar Abdullah Al-Luqmani','s4456135@uqu.edu.sa',2,2,108),(4457118,'Fahad Saleh Al-Ghamdi','s4457118@uqu.edu.sa',5,2,136),(4457356,'Attiah Awadh Al-Thaqafi','s4457356@uqu.edu.sa',5,NULL,28),(4457546,'Saud Salman Al-Hudhali','s4457546@uqu.edu.sa',5,6,66),(4458217,'Mazen Omar Al-Maliki','s4458217@uqu.edu.sa',5,6,61),(4458291,'Abdulkarim Abdulrahman Al-Rubaian','s4458291@uqu.edu.sa',4,NULL,20),(4458965,'Faisal Ibrahim Al-Otaibi','s4458965@uqu.edu.sa',4,7,60),(4459213,'Qusai Omar Al-Hudhali','s4459213@uqu.edu.sa',2,4,58),(4459445,'Ali Abdullah Al-Hudhali','s4459445@uqu.edu.sa',2,NULL,103),(4460202,'Rayan Abdullah Al-Hazmi','s4460202@uqu.edu.sa',5,4,126),(4460812,'Muhannad Omar Al-Sharif','s4460812@uqu.edu.sa',5,NULL,27),(4461654,'Saud Ibrahim Al-Qurashi','s4461654@uqu.edu.sa',3,8,89),(4461859,'Sultan Saleh Al-Maliki','s4461859@uqu.edu.sa',1,8,122),(4462298,'Yousef Fahad Al-Sulami','s4462298@uqu.edu.sa',3,6,54),(4462541,'Eyad Saleh Al-Ghamdi','s4462541@uqu.edu.sa',5,8,56),(4462905,'Nawaf Shakir Al-Omairi','s4462905@uqu.edu.sa',3,NULL,15),(4463219,'Hamad Hassan Al-Subaie','s4463219@uqu.edu.sa',2,1,93),(4463283,'Ali Saleh Al-Juhani','s4463283@uqu.edu.sa',1,2,62),(4463718,'Nader Talal Al-Mutrafi','s4463718@uqu.edu.sa',4,NULL,19),(4463723,'Hassan Fahad Al-Shahrani','s4463723@uqu.edu.sa',4,8,70),(4463912,'Osama Ahmed Al-Khairi','s4463912@uqu.edu.sa',1,NULL,2),(4464867,'Yousef Ibrahim Al-Malki','s4464867@uqu.edu.sa',3,6,64),(4465070,'Abdulaziz Mansour Al-Sharif','s4465070@uqu.edu.sa',5,4,131),(4465586,'Ibrahim Turki Al-Thaqafi','s4465586@uqu.edu.sa',5,7,101),(4465683,'Muhalhal Abdullah Al-Zahrani','s4465683@uqu.edu.sa',4,NULL,23),(4466193,'Hisham Ahmed Al-Zahrani','s4466193@uqu.edu.sa',4,2,135),(4466282,'Abdullah Khalid Al-Asmari','s4466282@uqu.edu.sa',4,1,100),(4466632,'Qusai Fahad Al-Sharif','s4466632@uqu.edu.sa',2,3,128),(4466982,'Hussein Saleh Al-Maliki','s4466982@uqu.edu.sa',4,2,130),(4467326,'Khalid Hatim Al-Zahrani','s4467326@uqu.edu.sa',2,NULL,7),(4467474,'Ammar Ahmed Al-Qurashi','s4467474@uqu.edu.sa',3,4,109),(4468493,'Ghassan Sami Al-Hazmi','s4468493@uqu.edu.sa',2,NULL,11),(4468711,'Rami Turki Al-Otaibi','s4468711@uqu.edu.sa',4,4,85),(4468716,'Hisham Abdulrahman Al-Luqmani','s4468716@uqu.edu.sa',4,NULL,115),(4469400,'Sultan Hassan Al-Maliki','s4469400@uqu.edu.sa',5,5,96),(4470166,'Mansour Abdulrahman Al-Sharif','s4470166@uqu.edu.sa',1,4,132),(4470318,'Hussein Ali Al-Subaie','s4470318@uqu.edu.sa',1,NULL,97),(4470547,'Ammar Salah Badri','s4470547@uqu.edu.sa',3,NULL,18),(4471246,'Sami Khalid Al-Ghamdi','s4471246@uqu.edu.sa',4,NULL,105),(4471469,'Abdulrahman Ali Al-Zahrani','s4471469@uqu.edu.sa',5,NULL,26),(4472021,'Mohammed Saad Al-Hazmi','s4472021@uqu.edu.sa',3,5,79),(4472137,'Abdullah Redah Al-Maliki','s4472137@uqu.edu.sa',2,NULL,10),(4473118,'Eyad Mohammed Al-Omairi','s4473118@uqu.edu.sa',5,4,51),(4473122,'Adel Saleh Al-Ghamdi','s4473122@uqu.edu.sa',4,2,120),(4475091,'Moayad Jalal Ashi','s4475091@uqu.edu.sa',1,NULL,6),(4475142,'Bandar Nasser Al-Harbi','s4475142@uqu.edu.sa',1,NULL,57),(4475322,'Ibrahim Hassan Al-Hudhali','s4475322@uqu.edu.sa',3,7,69),(4476154,'Hamad Mohammed Al-Otaibi','s4476154@uqu.edu.sa',2,2,123),(4476210,'Khalid Hassan Al-Qahtani','s4476210@uqu.edu.sa',4,1,125),(4476301,'Hassan Ibrahim Al-Zahrani','s4476301@uqu.edu.sa',1,2,87),(4477381,'Amer Saeed Al-Qahtani','s4477381@uqu.edu.sa',3,NULL,14),(4477762,'Waleed Ibrahim Al-Dosari','s4477762@uqu.edu.sa',5,7,91),(4478231,'Nawaf Ahmed Al-Zahrani','s4478231@uqu.edu.sa',1,NULL,1),(4478245,'Hattan Eid Al-Sulami','s4478245@uqu.edu.sa',5,NULL,30),(4478618,'Yousef Mohammed Al-Maliki','s4478618@uqu.edu.sa',2,7,53),(4479052,'Mazen Saleh Al-Omairi','s4479052@uqu.edu.sa',2,1,73),(4479104,'Fahad Abdullah Al-Mutrafi','s4479104@uqu.edu.sa',4,NULL,22),(4479753,'Hamad Salman Al-Omairi','s4479753@uqu.edu.sa',2,4,83),(4479920,'Salman Ibrahim Al-Maliki','s4479920@uqu.edu.sa',2,8,63),(4480979,'Majed Salman Al-Qahtani','s4480979@uqu.edu.sa',1,6,77),(4481568,'Hamad Saleh Al-Ghamdi','s4481568@uqu.edu.sa',5,1,121),(4481905,'Bandar Mohammed Al-Balawi','s4481905@uqu.edu.sa',1,5,47),(4483891,'Nasser Ibrahim Al-Qurashi','s4483891@uqu.edu.sa',4,7,110),(4484129,'Turki Abdullah Al-Asmari','s4484129@uqu.edu.sa',3,6,94),(4484250,'Hussein Nasser Al-Otaibi','s4484250@uqu.edu.sa',1,NULL,107),(4484348,'Hisham Ali Al-Hudhali','s4484348@uqu.edu.sa',3,7,49),(4484583,'Bandar Saleh Al-Khedhidi','s4484583@uqu.edu.sa',3,6,74),(4484596,'Hamad Ali Al-Asmari','s4484596@uqu.edu.sa',1,7,72),(4484699,'Hussein Saad Al-Hazmi','s4484699@uqu.edu.sa',1,NULL,127),(4485286,'Khalid Abdullah Al-Hazmi','s4485286@uqu.edu.sa',3,NULL,124),(4485651,'Emad Mansour Al-Qahtani','s4485651@uqu.edu.sa',1,4,102),(4486174,'Saud Abdullah Al-Malki','s4486174@uqu.edu.sa',3,4,59),(4486389,'Abdullah Ibrahim Al-Harbi','s4486389@uqu.edu.sa',2,1,88),(4486723,'Majed Nasser Al-Malki','s4486723@uqu.edu.sa',3,6,84),(4486925,'Hisham Hassan Al-Sharif','s4486925@uqu.edu.sa',1,8,52),(4487029,'Saad Salman Al-Malki','s4487029@uqu.edu.sa',3,5,119),(4489971,'Salman Mohammed Al-Luqmani','s4489971@uqu.edu.sa',2,6,78);
/*!40000 ALTER TABLE `student` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `UserID` int NOT NULL AUTO_INCREMENT,
  `Email` varchar(100) NOT NULL,
  `Password` varchar(255) NOT NULL,
  `Role` varchar(20) NOT NULL,
  PRIMARY KEY (`UserID`),
  UNIQUE KEY `Email` (`Email`)
) ENGINE=InnoDB AUTO_INCREMENT=137 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'s4478231@uqu.edu.sa','pbkdf2:sha256:600000$2184e86c62d2e74f86c192a87c75fd40$cff3f82a0eae32a22961f4b8e952fe730de58536875b989ad8cf9f33db2294d8','Student'),(2,'s4463912@uqu.edu.sa','pbkdf2:sha256:600000$9cda1f43d7001f005f848b088985ac76$5b9bc6428c2ef35262a188fc16077d8f236d40775076b2af3cc0ac5ac5c10b7a','Student'),(3,'s4451048@uqu.edu.sa','pbkdf2:sha256:600000$0b01f7b69dc92eb84a0902aa7e8a81e6$16770e7c9320004a628d45f091c14b0f90f8c1dcb19b05ed51a3f7c19e309162','Student'),(4,'s4449275@uqu.edu.sa','pbkdf2:sha256:600000$1c236dd1d90bf1227aea39c7fd373590$b24d094ae962500b6d07c3dee8bcf84badbd7252b24e6568ddf84ab3fdbfb4f9','Student'),(5,'s4443184@uqu.edu.sa','pbkdf2:sha256:600000$9407bb72f7c2516fd4fc8c4b536097a9$e97fae81f81f54ef98a6c398402486e5de8f3287b28a370a300e37a3022f1f02','Student'),(6,'s4475091@uqu.edu.sa','pbkdf2:sha256:600000$7b4a5d4acc47e367c6978ebb9c0bb076$9ff9989b6d02c4ea4ce4c0ba6caa8934ea978afe8acdfcebf58de61a1c5903de','Student'),(7,'s4467326@uqu.edu.sa','pbkdf2:sha256:600000$40f4dfdced61682fd8ebdff96c3f6dc1$831243ee17e516fa397816d89a4c9ae5bcc17b55fa02e01e1ee93308f083541d','Student'),(8,'s4451850@uqu.edu.sa','pbkdf2:sha256:600000$ad251558e4d49b7acb792f4e86ef6e4d$66714e1501f2ac98e4d99f50ea17bdecfc16195cd746fea713f9fe0767ba4905','Student'),(9,'s4449462@uqu.edu.sa','pbkdf2:sha256:600000$96dc9450e3319d92ad98a74bae0129e7$c93ab0adbcd49bc075647fa238547546e9369aaf5b02129bd6fc5f78ea6ba58f','Student'),(10,'s4472137@uqu.edu.sa','pbkdf2:sha256:600000$d1e18457bef0828818e5aeab7b84e055$3dc68b43cf47a1ad0395069999ae5e80504c7a4ca3160dec77ecdb38ee60cadc','Student'),(11,'s4468493@uqu.edu.sa','pbkdf2:sha256:600000$2662334f133bc618012fa08d2a46d181$2380c7eb64d7470f95376ceb9d4b5da60fe9b3f95dd8f0e418e5052f6f2a40c5','Student'),(12,'s4456028@uqu.edu.sa','pbkdf2:sha256:600000$7cb6191b29b3c4c644df4ca2c423d4be$956d9b3f17a328dd58ac572ff4f12a86cb41d3917943b3887a92f23480d04198','Student'),(13,'s4441594@uqu.edu.sa','pbkdf2:sha256:600000$a106b7dfec788f8099042cffa98dc28b$803210ccad8ae9373e64315f3c1429f2f891001cfcdaead39b4b053e0fa8414e','Student'),(14,'s4477381@uqu.edu.sa','pbkdf2:sha256:600000$eb35d8d3bcb136171d7349bc8d6632b1$6cc79e615e73e995c74b3b6dc7c421dd696b851173288fae5f4c99b5734e0e1b','Student'),(15,'s4462905@uqu.edu.sa','pbkdf2:sha256:600000$8db5368221c5e7efc394efbf94d54b00$89d1f66ee8cc70ba37dad1f20afe248bc4607ce364d2e5e9d408fa91111028c3','Student'),(16,'s4454119@uqu.edu.sa','pbkdf2:sha256:600000$d286e5eca6d177e04a3514160c9e93e9$dac2395e8e2f492ac31f7ec512d557ebfd2be0026f6e428debeff164ba7be53c','Student'),(17,'s4446832@uqu.edu.sa','pbkdf2:sha256:600000$33abc136aec13cbc6e2802320df60c5e$77d8f1e2e8f013aa19cfa5cc88b5d912a68808ed03aec6c2af8bbe7bdade0bed','Student'),(18,'s4470547@uqu.edu.sa','pbkdf2:sha256:600000$89f9f90eecc545e6c9bf5554f14f7d99$38b3014ef2be8a5b84b7afb9c8430e69348a19d63bfd024647f36c23d9e87a6a','Student'),(19,'s4463718@uqu.edu.sa','pbkdf2:sha256:600000$7fb687a5e26c63e310795e558924d84b$d14be07143b8c7b79f1e2cf736048be2fe5a68da7fac682342fe6be7958023a5','Student'),(20,'s4458291@uqu.edu.sa','pbkdf2:sha256:600000$103f0fd1aba8960b041754c23ab5f765$64d292f76689273177eca1e4ee117117eb49bf2041f106a8aabc807e77325da4','Student'),(21,'s4442465@uqu.edu.sa','pbkdf2:sha256:600000$28c9b0debde6d65e4be7a4ca24d649de$926d93754cb75e8c85b1a5d36c50728c2efa358c11fcb94cd55c7a43c50f58e2','Student'),(22,'s4479104@uqu.edu.sa','pbkdf2:sha256:600000$d1ffc96627dc46f2c0828f6962235a31$ecd084f2dfe85de8dd2f2c8b5ae1b50525d15045fe06dbc19f44f952faa23c7a','Student'),(23,'s4465683@uqu.edu.sa','pbkdf2:sha256:600000$1de7b918012d626cf4b69cc5e95f81b2$35ce851591877b6f8f69d50bb39401702ade93068b2db203d9ce823ba7a849a0','Student'),(24,'s4450372@uqu.edu.sa','pbkdf2:sha256:600000$490f4e4b1a0b906e4cb64e2f435597ff$64c9b45a93588a97d4131e306f5c1fae14d28c6c554f4f29b00c2461a6297317','Student'),(25,'s4445928@uqu.edu.sa','pbkdf2:sha256:600000$43fe221d2cbbf79535a7544fcd28a998$7bfd8d9eac1f35df5205bc1e1722d56b7f5555368b046adcbf9e0158222c9848','Student'),(26,'s4471469@uqu.edu.sa','pbkdf2:sha256:600000$5f174c4ba58fb127498e68d6c89e32d1$8800b1eefb6ed585e5f935d93909f2f63ccd528d7cf37b20a1295b9aeacfb436','Student'),(27,'s4460812@uqu.edu.sa','pbkdf2:sha256:600000$e2acd8f02023163367aca38c69dcaac6$a018e08b08ad8191b7cf5a9cf9f40c970c11cfc2ed825bdb5a1d6ae05cb3bc3f','Student'),(28,'s4457356@uqu.edu.sa','pbkdf2:sha256:600000$c66083d02880bbfb55ef098e5f1ace7b$c5a81cf33c7a6f6be2a5dea3d0298de833e590e61eb8aa7f92c443929d7b3b59','Student'),(29,'s4443901@uqu.edu.sa','pbkdf2:sha256:600000$164e2062c551716b7831c1dfe75c5646$8f3289a9611f243b1922ab62b8c56c2ddaedab8e7ea970c427f64c41c7f854ec','Student'),(30,'s4478245@uqu.edu.sa','pbkdf2:sha256:600000$91ab71130cd01f8286afa3886e8d073c$9ede7dcc18af2b08bdd34fe974b208d448caa422d1b09722a9abab8c1573192d','Student'),(31,'mgzahrani@uqu.edu.sa','pbkdf2:sha256:600000$2d2910f37dd406e903660dbab7dcf21b$8171f4aafb6fddedfdbd69d91c06df64ce2ddc974ac24628a1a6ca14af3b164b','Instructor'),(32,'mjasulami@uqu.edu.sa','pbkdf2:sha256:600000$228e0e70b6692ecf4ef987ccfbc0367f$bde1b81c55f81247256ce62b2d07e43cb9d21d6d86fddd2d1b58c70967bc7f6a','Instructor'),(33,'amsaleid@uqu.edu.sa','pbkdf2:sha256:600000$f29826b8cb6bcddb4b40c3b18facc652$893673eade3c525a3e3165121c1ca13efa0385707988e9799ef89be57e5bffd4','Instructor'),(34,'taghamdi@uqu.edu.sa','pbkdf2:sha256:600000$5b7682fb1f55c249a8ece5ff1829cf59$ef828cf3eaa7f54dc23e0730fb0a373349744b22dc700f4aa2c4f738ed4b2c78','Instructor'),(35,'jmalwafi@uqu.edu.sa','pbkdf2:sha256:600000$85164d4838fe262baaa57639f644c2e3$4d0c7854bf6ef06c84658995760c2b62825f87acd86349a3770f4e40f6d31390','Instructor'),(36,'rnghazawi@uqu.edu.sa','pbkdf2:sha256:600000$1bd91bb05c41729b29a343f75ef8e594$e95ee974652f5ca02ef6ac9e71ab4700130d15cba2df724d1b8cbcb80fe0c2f3','Instructor'),(37,'admin@university.edu','pbkdf2:sha256:600000$7f7d28823a3be5cf2b7501ca5f771f59$dcb14ab19daa420e6b9b8146072290020163f66fbd3ddce1833aaca0dca79d28','Admin'),(38,'kimalharbi@uqu.edu.sa','pbkdf2:sha256:600000$d3fa4564a6ce7d229649aca3fbc25f98$fbf863ee53be1b8e26a179f00c8ad3f9ab6a62c10f6e7023347dfc0cdd2c95d1','Instructor'),(39,'sanaotaibi@uqu.edu.sa','pbkdf2:sha256:600000$0983280b1d98233c818fd15c6fdcb44c$858404eb5793ed4e0a5754556f3a6376bb91f026356387f7013307fa535806a2','Instructor'),(40,'nfaqahtani@uqu.edu.sa','pbkdf2:sha256:600000$59f0fb83890a650fb11265253cd9936a$c6841a811ea2daed5774c87283c05b318d83057aafa2e14bda0d6c5d99e8611e','Instructor'),(41,'rsmghamdi@uqu.edu.sa','pbkdf2:sha256:600000$aebd1e5b6c3ffe867748d95ecd538896$d03ba8a6202fb87464d39559c932935c1e587fcdff4420d329c9564656d584ca','Instructor'),(42,'taszahrani@uqu.edu.sa','pbkdf2:sha256:600000$f552a4ec9dfa6addf7a14d5cc11b68ee$3c0f0473444794344191b8f5c14f0df271692b1c9b8fea37de23cfba26304348','Instructor'),(43,'mohsubaie@uqu.edu.sa','pbkdf2:sha256:600000$4a5b9af80b971ec5de2ab48dae0d0b52$ced966b415fba6a452d9542bde26a25556f7a69eac02c4641513d38aac930f7d','Instructor'),(44,'myamalki@uqu.edu.sa','pbkdf2:sha256:600000$3ae3cbaf17f204a575f11a0a51042bc9$26f893fda0c1c2123e506591916c80c438b59f6897263bf7615e45ebc2e65879','Instructor'),(45,'hsrshahrani@uqu.edu.sa','pbkdf2:sha256:600000$4cfff160b87d80e5fcfaaacc80f1a7b4$fc5fc0fa0c59b4e645aa7f08d5c11181a4bc42adf86b185e52226808e2646551','Instructor'),(46,'whmdosari@uqu.edu.sa','pbkdf2:sha256:600000$e7e506c35fc0fcd2b5b1494806519875$d09920c421839bc5129b871ffdb85192f3dc3b1e4038a0f1c634f32b0472fcc3','Instructor'),(47,'s4481905@uqu.edu.sa','pbkdf2:sha256:600000$ddc7bda32d557e154fc4b283597399b2$9fb2493c501c5a84db1e913d3a86db5d86ff4013380f7a9130916a0be2da3c2a','Student'),(48,'s4456049@uqu.edu.sa','pbkdf2:sha256:600000$4cbdb8f293c37267a5be031f3680077e$394a479379c9449172c8b4b5f0b1254a40849dc7b8e99b23419db06ff83d01a3','Student'),(49,'s4484348@uqu.edu.sa','pbkdf2:sha256:600000$ffe1bff06f510e5371c5aa5b09184615$2a46d860a237a323af9aa2da4ef2bd99dc18db04c6feea525cacaeb4d550e425','Student'),(50,'s4442082@uqu.edu.sa','pbkdf2:sha256:600000$48e0dbaf69cda9a290a014c54ea24885$8cdeac2ca3869a59eceb42f7c6a7533f6e80a621d7329ef4b4fcabb0f2bc247c','Student'),(51,'s4473118@uqu.edu.sa','pbkdf2:sha256:600000$c98a99638c450d8feac166103097511c$4099fff3705f766b52e8d153ae4ea199264ee9d6f4f2e817788e38b7cb93379c','Student'),(52,'s4486925@uqu.edu.sa','pbkdf2:sha256:600000$03ee8b7143bb9ed3345106c271de6974$d6f37da2882b5d47ad9ac5764ec8d5cd54e2c7e4a4f95f581171e45547d62e18','Student'),(53,'s4478618@uqu.edu.sa','pbkdf2:sha256:600000$132eeff1958e688f1a6ce8c6851ef57b$5ae7e13168ec58a692d4bd3e729f1b80341f0a967b40a55469888ea1fd0be54f','Student'),(54,'s4462298@uqu.edu.sa','pbkdf2:sha256:600000$32a2e6d43c8ae3498fd4ee3b54eb4394$94bf9d363323c4845582e51142b3b097e639e4e33b82dbf044b50b18539401c2','Student'),(55,'s4446698@uqu.edu.sa','pbkdf2:sha256:600000$288ec17a75f8a7c55bcd3e5de587cbfe$0e40f4daa62d889b86bd7bc66134f06b894f775c8da80c8cdf8f095eaf4a791a','Student'),(56,'s4462541@uqu.edu.sa','pbkdf2:sha256:600000$ab1c2ab4ce8dbd933af760c587289c06$8511a5958e64845be848fe0082eb7ba533d45e30aed2515697d2cd14726c7b4e','Student'),(57,'s4475142@uqu.edu.sa','pbkdf2:sha256:600000$3574faa155454ac01c4bc4fa6fa50d75$6983ab756437de44a793eb78914e359750a1ac2c41d8365cea958f1f991d14ca','Student'),(58,'s4459213@uqu.edu.sa','pbkdf2:sha256:600000$859a392a1bc5ba3b4c20c1cd959ff238$e7c5863c5ad043c9eda7a4d0ebbe21dd92ef804ca6af35e587dad4c2f8119336','Student'),(59,'s4486174@uqu.edu.sa','pbkdf2:sha256:600000$d6ccde98d3ea061146f887ee4bbdb142$03cb0d6992c368789c0cde15dfd0fdfa838526ca28738b49f35503528c4c241e','Student'),(60,'s4458965@uqu.edu.sa','pbkdf2:sha256:600000$63d31f34c16627f0a4b2b7bad7b9dc2b$d8029c3c937872563be27660195eda8fec17f81fba1239e558171c5a08c45bd7','Student'),(61,'s4458217@uqu.edu.sa','pbkdf2:sha256:600000$8b573e9d72b71415e775ab6720908ac3$3daef81e1d6a492280799305d804278ad33ca655acb6e213f8ff4035f0643f27','Student'),(62,'s4463283@uqu.edu.sa','pbkdf2:sha256:600000$507e7368f5d614a69ef37ea9298b72eb$da4ca51c6702d1f7cf63b475b5570276d89bb3b66493cbc13b3cfc32004d4913','Student'),(63,'s4479920@uqu.edu.sa','pbkdf2:sha256:600000$ed653825e169c26c2f20cf57c26ae01c$7707fff4451787f8bca19dd524972b35e9ea41ec4de0028ee93b93f8e9191184','Student'),(64,'s4464867@uqu.edu.sa','pbkdf2:sha256:600000$f9b11cb449440a4476037c912240d14d$820a678d90d0138b0bd7c1443b73148a298a8850d6333277b9031d1eb4c03b80','Student'),(65,'s4443665@uqu.edu.sa','pbkdf2:sha256:600000$479d813b45529667cf39d951cdff821c$09c2a7411ca6b10e4602ba2b6847f76c7f7b8ff047b9c1c8d1401d04c7551453','Student'),(66,'s4457546@uqu.edu.sa','pbkdf2:sha256:600000$db2ef9e5bd3f68a1579f0a8618f5d6d4$a5adf36218673d78409309fa0d190f57aa65cdd58f448c5efcfffc3d51539ded','Student'),(67,'s4453934@uqu.edu.sa','pbkdf2:sha256:600000$b57fe5f01b9a24aae2d5dc939a62936c$5379339c666a115f4fca5290b9082a21d19b4cd5a1274e3ca63b2c0836ab35dc','Student'),(68,'s4449363@uqu.edu.sa','pbkdf2:sha256:600000$4eeef86b55634bfb7581e5d08499cd48$f20748266b9a6b7ea28573a839a50cfc50f366ce501e547d16aff4736ea615b3','Student'),(69,'s4475322@uqu.edu.sa','pbkdf2:sha256:600000$31bf750d8c1e423408eb35f71f38ae8b$92516df31529b3b3ec240e0f4e8aba6df49d87b45fa69c5e7d201ce3ebe26256','Student'),(70,'s4463723@uqu.edu.sa','pbkdf2:sha256:600000$c693bb50456d880cd44814988a3f9658$2b6d3832cb78477d4b9d3ade839ef390f8dac3d14fc7556b6911aaedfee63de8','Student'),(71,'s4445957@uqu.edu.sa','pbkdf2:sha256:600000$b89a632f66ce7a967d37b1978cf47b75$2958b671c37fdff6898064bf1d059265fa99ab91cbb9ebc27189989cf61adce9','Student'),(72,'s4484596@uqu.edu.sa','pbkdf2:sha256:600000$71801fbb2c778864843eec1f17a5f726$ce296f69728f71e1c8f116da594a4bb48e6020c510bac9b3185d0b51891103eb','Student'),(73,'s4479052@uqu.edu.sa','pbkdf2:sha256:600000$cba36b2f6cf23fe7a99b07de99cd23d7$8d4c834c81e69c29494d63f25075b14ced592787af80da54fe353a6997e8d1c3','Student'),(74,'s4484583@uqu.edu.sa','pbkdf2:sha256:600000$d0a43b90089eb840e7e53695c4249704$180c868731fe75cf06e3ec5ca114760279d7227c34b80168c9aab6b3cf9d4df9','Student'),(75,'s4447310@uqu.edu.sa','pbkdf2:sha256:600000$639283386352317605cd295c69fc43f6$50d08f1418963485a68b032e86dc32f365caa02947c977672c4e3fffc738fa2d','Student'),(76,'s4440212@uqu.edu.sa','pbkdf2:sha256:600000$b80bd76d3e263743fe62cfeb45001f87$cfa67b3f001679652b6ba2674e3d301bfa4c5046a17782b445f04abc270bcdd5','Student'),(77,'s4480979@uqu.edu.sa','pbkdf2:sha256:600000$c5dbf313d4d915c83de544086e3cdf56$988e79523b84552f47294beb012f8050c8391f5295c5783e46b32fcd673872b4','Student'),(78,'s4489971@uqu.edu.sa','pbkdf2:sha256:600000$1e25edf43335505d1e192a228f5b5092$a338485aaf7fbb7c7bbc329ad71818b881709c4dda1b83fadea0e2965cf7dac6','Student'),(79,'s4472021@uqu.edu.sa','pbkdf2:sha256:600000$c6d54ab39fb3dccb9bfd85bd4fc8148b$a1c54b8d1dbc47f30b0356dd79a8ee54df0b11f056b301dff09175d7bb4ecfa7','Student'),(80,'s4455692@uqu.edu.sa','pbkdf2:sha256:600000$88dd33d0d5f615b0467cf09dd458001a$0182625dcf7c7f32ca7cc3d712e9115361e5344add37f93b13bfa4e691860635','Student'),(81,'s4445613@uqu.edu.sa','pbkdf2:sha256:600000$b38deaff8a1a19e63cbf176d7c843085$ca20e7f4e16c077c402fef8811fa8ebddbad05562ec59f73f57e2831271b1f08','Student'),(82,'s4448414@uqu.edu.sa','pbkdf2:sha256:600000$f2f253af94e34289b67aa1443e3561a3$b4edc50d93bca1c9b9b7a0b628c328a81f860c3411cbaf6990ef2b1817dad103','Student'),(83,'s4479753@uqu.edu.sa','pbkdf2:sha256:600000$196bcbb6baaf8fd9302812c32f7c3113$8b1923b1774043a5b1114b060346ab3a3c9137bc66b87ff3d56d92ae61951dec','Student'),(84,'s4486723@uqu.edu.sa','pbkdf2:sha256:600000$ceaa47656dbd18064b22c0394ec134c3$9dc0e95869e449dbe55ded9b8c6344a91a60ba0a094975794bd32d256b5dc512','Student'),(85,'s4468711@uqu.edu.sa','pbkdf2:sha256:600000$00ca9e41da1195a2c3b047aceeea77c5$8d4a46a840eeb3af4a28e3fbb439bc4efb13e900ef1f4763fe3fd368e213c8e2','Student'),(86,'s4454725@uqu.edu.sa','pbkdf2:sha256:600000$28355a40d3361447d2fb824d3e235be5$f5d7a9d8cd272a46b07df8365a657a6b320896781951477cdd5e59938febf3d4','Student'),(87,'s4476301@uqu.edu.sa','pbkdf2:sha256:600000$4c3191f4d3e750572e34b47617dc0eb8$4764369861c06c9bf9a3b971a0c671b3a0348dc4f2e82149eb5feefee1d3e02c','Student'),(88,'s4486389@uqu.edu.sa','pbkdf2:sha256:600000$204e7f5c6ca6fc0f121a31dff27c0aa3$922f15d3a5ec79b95ec801d3e57dfa322532b6ca33baa1fac4f37c5a1cb33fb0','Student'),(89,'s4461654@uqu.edu.sa','pbkdf2:sha256:600000$b187e7333cde32049b4a68d4802a9aeb$ade03cb5e4053b639fa098867771f1f6c2af2f249ec135570eaea9742c99ce0a','Student'),(90,'s4454040@uqu.edu.sa','pbkdf2:sha256:600000$ff9d4206ec08e1eff98db602a755fc68$c67d59c959e89a06c1b53b3019662b377b30f5bb5677aa49ffb9c3171cd708f3','Student'),(91,'s4477762@uqu.edu.sa','pbkdf2:sha256:600000$a983d51c80adc52a0a219c962b113c3a$77545563d5235d9bf75b669b9e8e020dffda4ec8cbcded09024859e9e4d6a96a','Student'),(92,'s4452478@uqu.edu.sa','pbkdf2:sha256:600000$ef75569ce002ef1710b1a76d96810f17$5129ba4cd15eb051f95ac108892350930a26e4ce96bbf75f469ba990c70e0ab9','Student'),(93,'s4463219@uqu.edu.sa','pbkdf2:sha256:600000$765d74a0acc8d201240611d5a9dc1eeb$37ca65b48f928a1a0f2646b9e037c656670c06d0643b59664e5b7562c4c39e6a','Student'),(94,'s4484129@uqu.edu.sa','pbkdf2:sha256:600000$a7e3e6f5d247c32c083fe65a03244a3b$fdef56aa099ddeffb587da06c9f4816be21d847a9b7c22f2282b74bf374b49cb','Student'),(95,'s4447161@uqu.edu.sa','pbkdf2:sha256:600000$f30d4fdae79a441d22078e9baccb681d$d31cadeab78e93e42e6fb73ae7d4a3ab05aad56b89d5bbd90b6fce5a228cbb3d','Student'),(96,'s4469400@uqu.edu.sa','pbkdf2:sha256:600000$6c33a0efa7db664d4879d6a1a2d7f4c7$93014c8f8aa476c8f21e98649a3de82701fc73b97f2a2fd20bb9257f761c2212','Student'),(97,'s4470318@uqu.edu.sa','pbkdf2:sha256:600000$ad75fd0576832cb603dd6fbcaeb84807$fdc7f3cc570e8469401eacaba73197dafb829fa4ce104fd95a574b3b867e1833','Student'),(98,'s4446416@uqu.edu.sa','pbkdf2:sha256:600000$e7336b92bb8453e5577ac8fd17038714$3b9e68c412092c17dae52b328b6bd0f9cb8d2d940c6aa97f3f230c313e61ca65','Student'),(99,'s4450899@uqu.edu.sa','pbkdf2:sha256:600000$2844b8133b3606a0fe86764eb36b66ef$5073e8ce2ad1562b932c6f128122b52cf32d11419cc965790d9bdd210b06fdc1','Student'),(100,'s4466282@uqu.edu.sa','pbkdf2:sha256:600000$4ed9940e8f2ffe2624900e605654e603$f2ada1f6b042468d014d29ba2a42832f17bc747f560f04e411ebdae6abef9fd9','Student'),(101,'s4465586@uqu.edu.sa','pbkdf2:sha256:600000$d2c332f319b66c1f25e19a945a15a735$8888964ed77621d496cf30792aebba2aab2a16574a1fc95a213e6aeb84d93303','Student'),(102,'s4485651@uqu.edu.sa','pbkdf2:sha256:600000$6fb65b59be27436b5026ccf18668e20b$2793e23fffef08ff9fffa7c52d1b52ca83a543090a857b9432744f6bf1fedd03','Student'),(103,'s4459445@uqu.edu.sa','pbkdf2:sha256:600000$8823df5bb87c75686bc14324fdd64844$14898fb1c5046f2b9a5a9e3e1499003a517c55e26dbf61b4dbe01b716d5c6dde','Student'),(104,'s4443994@uqu.edu.sa','pbkdf2:sha256:600000$5aa04a97b8b6f9c0178d7ca2a10ead51$5f631c0706a617bafec3b97a09e027fa7719ee895fa8de99451d20cfdc67d6d4','Student'),(105,'s4471246@uqu.edu.sa','pbkdf2:sha256:600000$ee3fb286bab386f9517ecce2b597c755$f3b3a8c95065a73944f559ce4403de997e3f7e385c8248c4acea1fba9a009a12','Student'),(106,'s4445250@uqu.edu.sa','pbkdf2:sha256:600000$f47675e974142a0182414c290c6f1580$00098ab3f311049034e480eab0566fbfec1ef04a788c272113379357bca3db6e','Student'),(107,'s4484250@uqu.edu.sa','pbkdf2:sha256:600000$32e9016ce47ba1da78645f31f971fa6a$4c964095cf36abed566a421c80290af37d75fd4793c545f60fef0ead3dba0f32','Student'),(108,'s4456135@uqu.edu.sa','pbkdf2:sha256:600000$6258bef65fc24450871a50577332d124$3be0ff3cf09122738e952089e530fa9fa8858a36bad4472d21daf352ff5c060c','Student'),(109,'s4467474@uqu.edu.sa','pbkdf2:sha256:600000$b60cad69e538ec0ac064301787f2f961$111bb8f371960d114d9129fbdfe4f1e99cd572df84d9ec6091bb9ef006ddb8e4','Student'),(110,'s4483891@uqu.edu.sa','pbkdf2:sha256:600000$e24441358969d3c91bf515dbaccdffbf$8528a01202407fa20a55b6a52dae96f23a1ed9a663fad94ae25a68ace7696ecb','Student'),(111,'s4448577@uqu.edu.sa','pbkdf2:sha256:600000$fd90101ac3062ba88745ac1d45f03754$65b4475d488924c297c755638a601cb7dff774dfb1edde66951a239a30afd275','Student'),(112,'s4440610@uqu.edu.sa','pbkdf2:sha256:600000$808a786f946cf26f8749ebb1abbb6fa3$0aec6ecf7a0c6dd200044b6dc49b3cdd6d088897bf6ba358793491b15969e621','Student'),(113,'s4453969@uqu.edu.sa','pbkdf2:sha256:600000$9b0723c39f32d7d547059cdd771b9693$81838c7afcb420649250d494554a25fbb53baa61ffb6151737fde67b177aca28','Student'),(114,'s4444508@uqu.edu.sa','pbkdf2:sha256:600000$42c9a43f71091746a45af2a42f4c6456$bc4adb8ef61ebc2005acfce8ecbd5e8184c52aa9c80badf0d92f55233095803e','Student'),(115,'s4468716@uqu.edu.sa','pbkdf2:sha256:600000$86a62cede78dba6c4d2424a5d00c7e59$c92a5418eefbcab20db8df068ba3d39c1721f6d15ca8433a7d755ec92a945c35','Student'),(116,'s4440512@uqu.edu.sa','pbkdf2:sha256:600000$5900a862f7aeaf1a1d3937c82cf45f6c$2d8c629c46f62f6276a43b8fd61b30fdc6d68e18f54af07a15d334a457b22615','Student'),(117,'s4448800@uqu.edu.sa','pbkdf2:sha256:600000$d4303079121f6eb894bc37d0ee5197c9$3ed31b12643489710c7a564b82f22eb36d01e61c5d80611393235fdd1092e729','Student'),(118,'s4450187@uqu.edu.sa','pbkdf2:sha256:600000$52836ecbacc29a0967ef8f0e75ee325c$6fd9dabac418533b00a21093c93194470ca5298987e185190d5dba85167f2443','Student'),(119,'s4487029@uqu.edu.sa','pbkdf2:sha256:600000$d11a2520ad57e5aa2484ef5c05529e0a$fbca6ed160d9728d49c3543e70837fdc9672e725468008f717caeb7e01b47545','Student'),(120,'s4473122@uqu.edu.sa','pbkdf2:sha256:600000$391b3eb079565220a54797f736145d7e$83e9b7ab9e6458d38437defd8d9ca559c03158e41d2559a10a9e91b771e45269','Student'),(121,'s4481568@uqu.edu.sa','pbkdf2:sha256:600000$3bb2cd62e264ecf8feed0b9a647f3fde$81d74fb6018e05e1c2706431e9db78e404b6a2cae34f0df597d8d82989d7c26e','Student'),(122,'s4461859@uqu.edu.sa','pbkdf2:sha256:600000$b94a2825b81016b2fe37898ac94f81a1$f1749569cd681490a3996428646699d384e625947320b50729cd168f598a50c3','Student'),(123,'s4476154@uqu.edu.sa','pbkdf2:sha256:600000$6ef79333473110dc6e041142dba0a1cc$6f59c09af43aa8c515e893f22cedbbad1a3fdb896914749dc9f77beac87c506f','Student'),(124,'s4485286@uqu.edu.sa','pbkdf2:sha256:600000$62b24e04955cd6dd56eb24e166c05ebc$340972ea011c83f4e28fb6375a29182ae9552aa9b10ec978c187f6b87f77ef4f','Student'),(125,'s4476210@uqu.edu.sa','pbkdf2:sha256:600000$6c94c43bc40abaf53370402b07ddd756$7922c05040499e0e0d4d831ecf8108e3451dbd36602020c9b6cd72ab9ba004ef','Student'),(126,'s4460202@uqu.edu.sa','pbkdf2:sha256:600000$7df90d6ac39ae0f5400f989b5bb095cc$2fa9db60948bb5293c7c4b7a4148077216ccc1a2a92e653eda9c32aee84c8107','Student'),(127,'s4484699@uqu.edu.sa','pbkdf2:sha256:600000$03fb43b736019ba96ee489beb0267225$e0ef70cba62b9150a3eb0c034b3f90b1ebbdd10f28bf2ca021a8d5cbf72f3f67','Student'),(128,'s4466632@uqu.edu.sa','pbkdf2:sha256:600000$672d53faff1e934152c56d1bfeca6dbf$d585a55007df26610c799bb2e9d47888dd4b61f02c43f1b31d1cd9666915d018','Student'),(129,'s4451603@uqu.edu.sa','pbkdf2:sha256:600000$30a08e1d6380abbe76b44b2a56411b2d$4bb08cf9f05b4c9c948272095893420ff332bb492421bbf114014839d6af8514','Student'),(130,'s4466982@uqu.edu.sa','pbkdf2:sha256:600000$be207f0a43d473e4a54eeeb4d02dab85$55979d07873d9a64c7260ca15d1644fbb7988ef2f4f2e3ef04aa3fbfbd31445d','Student'),(131,'s4465070@uqu.edu.sa','pbkdf2:sha256:600000$016054adacc2a729572e9339e8b0f02f$01d226388765771344174ef05b44ea3123f615af8d5833bdd7d46ac87848b738','Student'),(132,'s4470166@uqu.edu.sa','pbkdf2:sha256:600000$b502ab1837a5004717d96ff54fada5ee$671d413cbeeba90279156a7ab0c504f49410970e2b4734de9a8e6d23ae8aa004','Student'),(133,'s4441550@uqu.edu.sa','pbkdf2:sha256:600000$f4834465289c2a1ec45f8d90b493ed57$0a1a54eb1ec70a73d147f0f48543a75aa73c462d3be1b16140b79cb6d93b6cfe','Student'),(134,'s4444549@uqu.edu.sa','pbkdf2:sha256:600000$b4cd89cb1fc6e16014b69c3e1fa73651$a3048f63b0492f10a5f6b47f1775c4bf8a2c2e64293dafa3c6612757f1ce6b88','Student'),(135,'s4466193@uqu.edu.sa','pbkdf2:sha256:600000$594c2cbf39a2fc3b145fc3fdfbe1586b$4d166bb0bcb08b2b83ecdc865c1893515e5fe52332080855a8a66def30803ca4','Student'),(136,'s4457118@uqu.edu.sa','pbkdf2:sha256:600000$82d8688ac311d46fb4c765e36760d811$95803dff736a25e5cdf8a928ef18e63e28c30bd38b3bffadfcc9f94400b09314','Student');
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

-- Dump completed on 2026-12-11 14:20:08
