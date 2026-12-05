-- MySQL dump 10.13  Distrib 8.4.13, for Linux (x86_64)
--
-- Host: localhost    Database: library_management
-- ------------------------------------------------------
-- Server version	8.4.13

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
-- Table structure for table `AUTHOR`
--

DROP TABLE IF EXISTS `AUTHOR`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AUTHOR` (
  `AUTHOR_ID` int NOT NULL,
  `AUTHOR_NAME` varchar(100) NOT NULL,
  `AUTHOR_DOB` date DEFAULT NULL,
  PRIMARY KEY (`AUTHOR_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `AUTHOR`
--

LOCK TABLES `AUTHOR` WRITE;
/*!40000 ALTER TABLE `AUTHOR` DISABLE KEYS */;
INSERT INTO `AUTHOR` VALUES (101,'J.K. Rowling','1965-07-31'),(102,'George Orwell','1903-06-25'),(103,'J.R.R. Tolkien','1892-01-03'),(104,'Agatha Christie','1890-09-15'),(105,'Dan Brown','1964-06-22'),(106,'Stephen King','1947-09-21'),(107,'Paulo Coelho','1947-08-24'),(108,'Khaled Hosseini','1965-03-04'),(109,'Humayun Ahmed','1948-11-13'),(110,'Zafar Iqbal','1952-12-23'),(111,'Rabindranath Tagore','1861-05-07'),(112,'Kazi Nazrul Islam','1899-05-24'),(113,'Jane Austen','1775-12-16'),(114,'Charles Dickens','1812-02-07'),(115,'Fyodor Dostoevsky','1821-11-11');
/*!40000 ALTER TABLE `AUTHOR` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `BOOKS`
--

DROP TABLE IF EXISTS `BOOKS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BOOKS` (
  `ISBN` varchar(20) NOT NULL,
  `Title` varchar(200) NOT NULL,
  `Genre` varchar(50) NOT NULL,
  `Published_Year` int NOT NULL,
  `PUBLISHER_ID` int NOT NULL,
  `cover` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`ISBN`),
  UNIQUE KEY `uq_books_title` (`Title`),
  KEY `fk_books_publisher` (`PUBLISHER_ID`),
  CONSTRAINT `fk_books_publisher` FOREIGN KEY (`PUBLISHER_ID`) REFERENCES `PUBLISHER` (`PUBLISHER_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `BOOKS`
--

LOCK TABLES `BOOKS` WRITE;
/*!40000 ALTER TABLE `BOOKS` DISABLE KEYS */;
INSERT INTO `BOOKS` VALUES ('9780000000001','Harry Potter and the Philosopher Stone','Fantasy',1997,210,'gatsby'),('9780000000002','1984','Dystopian',1949,201,'1984'),('9780000000003','The Hobbit','Fantasy',1937,202,'hobbit'),('9780000000004','Murder on the Orient Express','Mystery',1934,203,'orientexpress'),('9780000000005','The Da Vinci Code','Thriller',2003,204,'davinci'),('9780000000006','The Shining','Horror',1977,205,'shining'),('9780000000007','The Alchemist','Fiction',1988,201,'alchemist'),('9780000000008','The Kite Runner','Drama',2003,206,'kite'),('9780000000009','Nondito Noroke','Fiction',1972,211,'noroke'),('9780000000010','Ami Topu','Science Fiction',1990,212,'topu'),('9780000000011','Gitanjali','Poetry',1910,213,'gitanjali'),('9780000000012','Agnibeena','Poetry',1922,214,'agnibeena'),('9780000000013','Pride and Prejudice','Romance',1813,207,'pride'),('9780000000014','Oliver Twist','Classic',1838,208,'oliver'),('9780000000015','Crime and Punishment','Philosophical',1866,209,'crime'),('9780000000016','The Great Collaboration','Fiction',2024,201,'collaboration');
/*!40000 ALTER TABLE `BOOKS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `BOOKS_STOCK`
--

DROP TABLE IF EXISTS `BOOKS_STOCK`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BOOKS_STOCK` (
  `BOOK_ID` int NOT NULL,
  `ISBN` varchar(20) NOT NULL,
  PRIMARY KEY (`BOOK_ID`),
  KEY `fk_stock_book` (`ISBN`),
  CONSTRAINT `fk_stock_book` FOREIGN KEY (`ISBN`) REFERENCES `BOOKS` (`ISBN`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `BOOKS_STOCK`
--

LOCK TABLES `BOOKS_STOCK` WRITE;
/*!40000 ALTER TABLE `BOOKS_STOCK` DISABLE KEYS */;
INSERT INTO `BOOKS_STOCK` VALUES (1,'9780000000001'),(17,'9780000000001'),(33,'9780000000001'),(2,'9780000000002'),(18,'9780000000002'),(3,'9780000000003'),(19,'9780000000003'),(4,'9780000000004'),(20,'9780000000004'),(5,'9780000000005'),(21,'9780000000005'),(34,'9780000000005'),(6,'9780000000006'),(22,'9780000000006'),(7,'9780000000007'),(23,'9780000000007'),(8,'9780000000008'),(24,'9780000000008'),(9,'9780000000009'),(25,'9780000000009'),(10,'9780000000010'),(26,'9780000000010'),(35,'9780000000010'),(11,'9780000000011'),(27,'9780000000011'),(12,'9780000000012'),(28,'9780000000012'),(13,'9780000000013'),(29,'9780000000013'),(14,'9780000000014'),(30,'9780000000014'),(15,'9780000000015'),(31,'9780000000015'),(16,'9780000000016'),(32,'9780000000016'),(36,'9780000000016');
/*!40000 ALTER TABLE `BOOKS_STOCK` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `BOOK_AUTHOR`
--

DROP TABLE IF EXISTS `BOOK_AUTHOR`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BOOK_AUTHOR` (
  `ISBN` varchar(20) NOT NULL,
  `Author_ID` int NOT NULL,
  PRIMARY KEY (`ISBN`,`Author_ID`),
  KEY `fk_author` (`Author_ID`),
  CONSTRAINT `fk_author` FOREIGN KEY (`Author_ID`) REFERENCES `AUTHOR` (`AUTHOR_ID`) ON DELETE CASCADE,
  CONSTRAINT `fk_book` FOREIGN KEY (`ISBN`) REFERENCES `BOOKS` (`ISBN`) ON DELETE CASCADE,
  CONSTRAINT `fk_book_author_author` FOREIGN KEY (`Author_ID`) REFERENCES `AUTHOR` (`AUTHOR_ID`),
  CONSTRAINT `fk_book_author_book` FOREIGN KEY (`ISBN`) REFERENCES `BOOKS` (`ISBN`),
  CONSTRAINT `fk_book_author_isbn` FOREIGN KEY (`ISBN`) REFERENCES `BOOKS` (`ISBN`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `BOOK_AUTHOR`
--

LOCK TABLES `BOOK_AUTHOR` WRITE;
/*!40000 ALTER TABLE `BOOK_AUTHOR` DISABLE KEYS */;
INSERT INTO `BOOK_AUTHOR` VALUES ('9780000000001',101),('9780000000016',101),('9780000000002',102),('9780000000016',102),('9780000000003',103),('9780000000016',103),('9780000000004',104),('9780000000005',105),('9780000000006',106),('9780000000007',107),('9780000000008',108),('9780000000009',109),('9780000000010',110),('9780000000011',111),('9780000000012',112),('9780000000013',113),('9780000000014',114),('9780000000015',115);
/*!40000 ALTER TABLE `BOOK_AUTHOR` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `BOOK_AVAILABILITY`
--

DROP TABLE IF EXISTS `BOOK_AVAILABILITY`;
/*!50001 DROP VIEW IF EXISTS `BOOK_AVAILABILITY`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `BOOK_AVAILABILITY` AS SELECT 
 1 AS `ISBN`,
 1 AS `TITLE`,
 1 AS `AVAILABLE_COPIES`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `PUBLISHER`
--

DROP TABLE IF EXISTS `PUBLISHER`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PUBLISHER` (
  `PUBLISHER_ID` int NOT NULL,
  `Publisher_NAME` varchar(100) NOT NULL,
  `PUBLISHER_JOIN_DATE` date NOT NULL,
  PRIMARY KEY (`PUBLISHER_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PUBLISHER`
--

LOCK TABLES `PUBLISHER` WRITE;
/*!40000 ALTER TABLE `PUBLISHER` DISABLE KEYS */;
INSERT INTO `PUBLISHER` VALUES (201,'Penguin Random House','2015-07-01'),(202,'HarperCollins','2018-03-12'),(203,'Simon & Schuster','2019-06-20'),(204,'Macmillan Publishers','2020-01-15'),(205,'Hachette Book Group','2017-09-10'),(206,'Oxford University Press','2016-04-22'),(207,'Cambridge University Press','2021-02-18'),(208,'Pearson Education','2022-08-05'),(209,'Scholastic','2023-05-14'),(210,'Bloomsbury Publishing','2014-11-25'),(211,'Ananda Publishers','2020-07-19'),(212,'Prothoma Prokashon','2021-03-08'),(213,'Bangla Academy','2018-12-16'),(214,'Pathak Shamabesh','2022-06-11'),(215,'University Press Limited','2019-10-30');
/*!40000 ALTER TABLE `PUBLISHER` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Transaction`
--

DROP TABLE IF EXISTS `Transaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Transaction` (
  `Transaction_ID` int NOT NULL AUTO_INCREMENT,
  `BOOK_ID` int NOT NULL,
  `USER_ID` int NOT NULL,
  `Borrowed_Date` date NOT NULL,
  `Return_by_date` date NOT NULL,
  `Return_date` date DEFAULT NULL,
  PRIMARY KEY (`Transaction_ID`),
  KEY `fk_transaction_user` (`USER_ID`),
  KEY `fk_transaction_book` (`BOOK_ID`),
  CONSTRAINT `fk_transaction_book` FOREIGN KEY (`BOOK_ID`) REFERENCES `BOOKS_STOCK` (`BOOK_ID`),
  CONSTRAINT `fk_transaction_book_stock` FOREIGN KEY (`BOOK_ID`) REFERENCES `BOOKS_STOCK` (`BOOK_ID`),
  CONSTRAINT `fk_transaction_user` FOREIGN KEY (`USER_ID`) REFERENCES `USERS` (`USER_ID`),
  CONSTRAINT `chk_due_after_borrow` CHECK ((`Return_by_date` >= `Borrowed_Date`))
) ENGINE=InnoDB AUTO_INCREMENT=68 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Transaction`
--

LOCK TABLES `Transaction` WRITE;
/*!40000 ALTER TABLE `Transaction` DISABLE KEYS */;
INSERT INTO `Transaction` VALUES (1,1,2019234,'2026-01-05','2026-01-19','2026-01-17'),(2,2,2020092,'2026-01-07','2026-01-21','2026-01-20'),(3,3,2020178,'2026-01-10','2026-01-24','2026-01-22'),(4,4,2021193,'2026-01-12','2026-01-26',NULL),(5,5,2021345,'2026-01-15','2026-01-29','2026-01-28'),(6,1,2022076,'2026-01-18','2026-02-01','2026-01-30'),(7,2,2022184,'2026-01-20','2026-02-03','2026-02-02'),(8,3,2023156,'2026-01-22','2026-02-05',NULL),(9,7,2023289,'2026-01-25','2026-02-08','2026-02-06'),(10,10,2024115,'2026-01-28','2026-02-11',NULL),(11,1,2024298,'2026-02-03','2026-02-17','2026-02-15'),(12,2,2024394,'2026-02-05','2026-02-19','2026-02-18'),(13,3,2025123,'2026-02-07','2026-02-21','2026-02-20'),(14,5,2025187,'2026-02-09','2026-02-23',NULL),(15,7,2019234,'2026-02-11','2026-02-25','2026-02-24'),(16,1,2020092,'2026-02-13','2026-02-27','2026-02-26'),(17,2,2020178,'2026-02-15','2026-03-01',NULL),(18,10,2021193,'2026-02-17','2026-03-03','2026-03-02'),(19,3,2021345,'2026-02-19','2026-03-05','2026-03-04'),(20,1,2022076,'2026-02-21','2026-03-07',NULL),(21,2,2022184,'2026-02-23','2026-03-09','2026-03-08'),(22,5,2023156,'2026-02-25','2026-03-11',NULL),(23,7,2023289,'2026-02-27','2026-03-13','2026-03-12'),(24,3,2024115,'2026-03-01','2026-03-15',NULL),(25,1,2024298,'2026-03-03','2026-03-17','2026-03-16'),(26,4,2024394,'2026-03-05','2026-03-19','2026-12-05'),(27,2,2025123,'2026-03-07','2026-03-21','2026-03-20'),(28,6,2025187,'2026-03-09','2026-03-23',NULL),(29,1,2019234,'2026-03-11','2026-03-25',NULL),(30,8,2020092,'2026-03-13','2026-03-27','2026-03-26'),(31,3,2020178,'2026-03-15','2026-03-29',NULL),(32,9,2021193,'2026-03-17','2026-03-31','2026-03-30'),(33,2,2021345,'2026-03-19','2026-04-02',NULL),(34,5,2022076,'2026-03-21','2026-04-04','2026-04-03'),(35,1,2022184,'2026-03-23','2026-04-06',NULL),(36,10,2023156,'2026-03-25','2026-04-08',NULL),(37,21,2024394,'2026-12-05','2026-12-26','2026-12-05'),(38,7,2024394,'2026-12-05','2026-12-26','2026-12-05'),(39,11,2024394,'2026-12-05','2026-12-26','2026-12-05'),(40,12,2024394,'2026-12-05','2026-12-26','2026-12-05'),(41,28,2024394,'2026-12-05','2026-12-26','2026-12-05'),(42,14,2024394,'2026-12-05','2026-12-26','2026-12-05'),(43,30,2024394,'2026-12-05','2026-12-26','2026-12-05'),(44,13,2024394,'2026-12-05','2026-12-26','2026-12-05'),(45,29,2024394,'2026-12-05','2026-12-26','2026-12-05'),(46,16,2024394,'2026-12-05','2026-12-26','2026-12-05'),(47,32,2024394,'2026-12-05','2026-12-26','2026-12-05'),(48,36,2024394,'2026-12-05','2026-12-26','2026-12-05'),(49,15,2024394,'2026-12-05','2026-12-26','2026-12-05'),(50,31,2024394,'2026-12-05','2026-12-26','2026-12-05'),(51,9,2024394,'2026-12-05','2026-12-26','2026-12-05'),(52,25,2024394,'2026-12-05','2026-12-26','2026-12-05'),(53,8,2024394,'2026-12-05','2026-12-26','2026-12-05'),(54,24,2024394,'2026-12-05','2026-12-26','2026-12-05'),(55,21,2024394,'2026-12-05','2026-12-26','2026-12-05'),(56,7,2024394,'2026-12-05','2026-12-26','2026-12-05'),(57,7,2024394,'2026-12-05','2026-12-26',NULL),(58,23,2024394,'2026-12-05','2026-12-26',NULL),(59,8,2024394,'2026-12-05','2026-12-26',NULL),(60,24,2024394,'2026-12-05','2026-12-26',NULL),(61,16,2024394,'2026-12-05','2026-12-26',NULL),(62,32,2024394,'2026-12-05','2026-12-26',NULL),(63,36,2024394,'2026-12-05','2026-12-26',NULL),(64,26,2024394,'2026-12-05','2026-12-26',NULL),(65,9,2024394,'2026-12-05','2026-12-26',NULL),(66,25,2024394,'2026-12-05','2026-12-26',NULL),(67,12,2024394,'2026-12-05','2026-12-26',NULL);
/*!40000 ALTER TABLE `Transaction` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `USERS`
--

DROP TABLE IF EXISTS `USERS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `USERS` (
  `USER_ID` int NOT NULL,
  `First_Name` varchar(50) NOT NULL,
  `Middle_Name` varchar(50) DEFAULT NULL,
  `Last_Name` varchar(50) NOT NULL,
  `Password` varchar(255) NOT NULL,
  `Join_date` date NOT NULL,
  PRIMARY KEY (`USER_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `USERS`
--

LOCK TABLES `USERS` WRITE;
/*!40000 ALTER TABLE `USERS` DISABLE KEYS */;
INSERT INTO `USERS` VALUES (2019234,'Adnan','Karim','Ahmed','hashed_pass_15','2019-08-09'),(2020092,'Faria',NULL,'Sultana','hashed_pass_14','2020-12-20'),(2020178,'Mahin','Islam','Rafi','hashed_pass_13','2020-03-16'),(2021193,'Sumaiya','Akter','Khan','hashed_pass_11','2021-07-30'),(2021345,'Imran',NULL,'Hossain','hashed_pass_12','2021-10-05'),(2022076,'Tanjim','Rahman','Siddique','hashed_pass_10','2022-02-14'),(2022184,'Mehedi',NULL,'Hasan','hashed_pass_09','2022-06-19'),(2023156,'Arif','Hossain','Sarker','hashed_pass_07','2023-04-11'),(2023289,'Nabila','Tasnim','Ahmed','hashed_pass_08','2023-11-25'),(2024115,'Farhan','Mahmud','Chowdhury','hashed_pass_05','2024-01-08'),(2024298,'Sadia',NULL,'Islam','hashed_pass_06','2024-09-17'),(2024394,'Shikdar Sabab','Al','Ahsan','$2b$12$cIGypHp/AAjd/4KLdCXOsOT6HoFo8cDmr3$2b$12$cIGypHp/AAjd/4KLdCXOsOT6HoFo8cDmr3L3/tuUxRwQwtdqgRhBiL3/tuUxRwQwtdqgRhBi','2024-10-15'),(2025123,'Nusrat','Jahan','Akter','hashed_pass_03','2025-03-21'),(2025187,'Tanvir',NULL,'Rahman','hashed_pass_04','2025-05-12'),(2026239,'Rahim','Ahmed','Khan','hashed_pass_01','2026-01-15'),(2026240,'Sabbir',NULL,'Hossain','hashed_pass_02','2026-02-10');
UPDATE `USERS`
SET `Password` = '$2b$12$cIGypHp/AAjd/4KLdCXOsOT6HoFo8cDmr3L3/tuUxRwQwtdqgRhBi'
WHERE `USER_ID` IN (2019234,2020092,2020178,2021193,2021345,2022076,2022184,2023156,2023289,2024115,2024298,2024394,2025123,2025187,2026239,2026240);
/*!40000 ALTER TABLE `USERS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `USER_BORROWED_BOOKS`
--

DROP TABLE IF EXISTS `USER_BORROWED_BOOKS`;
/*!50001 DROP VIEW IF EXISTS `USER_BORROWED_BOOKS`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `USER_BORROWED_BOOKS` AS SELECT 
 1 AS `USER_ID`,
 1 AS `Transaction_ID`,
 1 AS `BOOK_ID`,
 1 AS `Borrowed_Date`,
 1 AS `Return_by_date`,
 1 AS `Return_date`,
 1 AS `LATE_FEE`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'library_management'
--

--
-- Dumping routines for database 'library_management'
--

--
-- Final view structure for view `BOOK_AVAILABILITY`
--

/*!50001 DROP VIEW IF EXISTS `BOOK_AVAILABILITY`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = latin1 */;
/*!50001 SET character_set_results     = latin1 */;
/*!50001 SET collation_connection      = latin1_swedish_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `BOOK_AVAILABILITY` AS select `B`.`ISBN` AS `ISBN`,`B`.`Title` AS `TITLE`,(count(`BS`.`BOOK_ID`) - count(`T`.`BOOK_ID`)) AS `AVAILABLE_COPIES` from ((`BOOKS` `B` left join `BOOKS_STOCK` `BS` on((`BS`.`ISBN` = `B`.`ISBN`))) left join `Transaction` `T` on(((`BS`.`BOOK_ID` = `T`.`BOOK_ID`) and (`T`.`Return_date` is null)))) group by `B`.`ISBN`,`B`.`Title` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `USER_BORROWED_BOOKS`
--

/*!50001 DROP VIEW IF EXISTS `USER_BORROWED_BOOKS`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = latin1 */;
/*!50001 SET character_set_results     = latin1 */;
/*!50001 SET collation_connection      = latin1_swedish_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `USER_BORROWED_BOOKS` AS select `T`.`USER_ID` AS `USER_ID`,`T`.`Transaction_ID` AS `Transaction_ID`,`T`.`BOOK_ID` AS `BOOK_ID`,`T`.`Borrowed_Date` AS `Borrowed_Date`,`T`.`Return_by_date` AS `Return_by_date`,`T`.`Return_date` AS `Return_date`,(case when (`T`.`Return_date` is not null) then 0 else (greatest((to_days(curdate()) - to_days(`T`.`Return_by_date`)),0) * 20) end) AS `LATE_FEE` from `Transaction` `T` */;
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

-- Dump completed on 2026-12-05 10:32:51
