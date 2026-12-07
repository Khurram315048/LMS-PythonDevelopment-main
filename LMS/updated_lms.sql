-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: lms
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
-- Table structure for table `admins`
--

DROP TABLE IF EXISTS `admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admins` (
  `admin_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `first_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `last_name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `contact` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`admin_id`),
  UNIQUE KEY `email` (`email`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `admins_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admins`
--

LOCK TABLES `admins` WRITE;
/*!40000 ALTER TABLE `admins` DISABLE KEYS */;
INSERT INTO `admins` VALUES (1,8,'Muhammad','Khurram','923150484043','saleemkhurram420@gmail.com',0);
/*!40000 ALTER TABLE `admins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `attendance`
--

DROP TABLE IF EXISTS `attendance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attendance` (
  `attendance_id` int NOT NULL AUTO_INCREMENT,
  `student_course_id` int NOT NULL,
  `course_schedule_id` int NOT NULL,
  `attendance_date` date NOT NULL,
  `attendance_status` enum('Present','Absent') COLLATE utf8mb4_general_ci DEFAULT 'Absent',
  `student_id` int DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`attendance_id`),
  UNIQUE KEY `uq_att` (`student_course_id`,`course_schedule_id`,`attendance_date`),
  KEY `student_course_id` (`student_course_id`),
  KEY `course_schedule_id` (`course_schedule_id`),
  KEY `fk_attendance_student` (`student_id`),
  KEY `idx_attendance_date` (`attendance_date`),
  CONSTRAINT `attendance_ibfk_1` FOREIGN KEY (`student_course_id`) REFERENCES `student_course` (`student_course_id`),
  CONSTRAINT `attendance_ibfk_2` FOREIGN KEY (`course_schedule_id`) REFERENCES `course_schedule` (`course_schedule_id`),
  CONSTRAINT `fk_attendance_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attendance`
--

LOCK TABLES `attendance` WRITE;
/*!40000 ALTER TABLE `attendance` DISABLE KEYS */;
INSERT INTO `attendance` VALUES (1,2,3,'2025-12-31','Absent',3,0),(2,3,4,'2025-12-31','Absent',4,0),(4,2,3,'2026-02-04','Present',3,0),(5,3,4,'2026-02-04','Present',4,0),(6,2,3,'2026-03-04','Present',3,0),(7,3,4,'2026-03-04','Present',4,0),(10,2,3,'2026-03-11','Present',3,0),(11,3,4,'2026-03-11','Present',4,0),(12,2,3,'2026-03-13','Present',3,0),(13,3,4,'2026-03-19','Present',4,0),(14,2,3,'2026-09-17','Present',3,0),(15,1,4,'2026-09-16','Absent',2,0),(16,3,4,'2026-09-16','Absent',4,0),(17,1,4,'2026-09-17','Present',2,0),(18,3,4,'2026-09-17','Present',4,0),(19,4,2,'2026-09-18','Present',5,0),(20,4,2,'2026-09-17','Present',5,0),(21,1,1,'2026-10-06','Absent',2,0),(22,1,1,'2026-10-05','Absent',2,0),(23,2,3,'2026-10-05','Absent',3,0),(24,2,3,'2026-10-08','Present',3,0),(25,4,2,'2026-10-08','Present',5,0),(26,2,3,'2026-10-16','Present',3,0),(27,2,3,'2026-10-19','Present',3,0),(28,2,3,'2026-10-23','Present',3,0),(29,2,3,'2026-11-06','Present',3,0),(30,1,1,'2026-11-09','Present',2,0),(31,2,3,'2026-11-09','Present',3,0),(32,1,1,'2026-11-16','Present',2,0),(33,2,3,'2026-11-16','Present',3,0),(34,10,9,'2026-10-05','Present',5,0),(35,10,9,'2026-10-12','Absent',5,0),(36,10,9,'2026-10-19','Absent',5,0),(37,10,9,'2026-10-26','Absent',5,0),(38,11,10,'2026-10-05','Present',7,0),(39,11,10,'2026-10-12','Absent',7,0),(40,11,10,'2026-10-19','Absent',7,0),(41,11,10,'2026-10-26','Absent',7,0),(42,12,5,'2026-10-05','Present',9,0),(43,12,5,'2026-10-12','Absent',9,0),(44,12,5,'2026-10-19','Absent',9,0),(45,12,5,'2026-10-26','Absent',9,0),(46,13,10,'2026-10-05','Present',10,0),(47,13,10,'2026-10-12','Absent',10,0),(48,13,10,'2026-10-19','Absent',10,0),(49,13,10,'2026-10-26','Absent',10,0),(50,14,1,'2026-10-05','Present',11,0),(51,14,1,'2026-10-12','Absent',11,0),(52,14,1,'2026-10-19','Absent',11,0),(53,14,1,'2026-10-26','Absent',11,0),(54,15,9,'2026-10-05','Present',12,0),(55,15,9,'2026-10-12','Present',12,0),(56,15,9,'2026-10-19','Present',12,0),(57,15,9,'2026-10-26','Present',12,0),(58,16,9,'2026-10-05','Present',13,0),(59,16,9,'2026-10-12','Present',13,0),(60,16,9,'2026-10-19','Present',13,0),(61,16,9,'2026-10-26','Present',13,0),(62,2,3,'2026-12-04','Present',3,0),(63,2,3,'2026-12-07','Present',3,0);
/*!40000 ALTER TABLE `attendance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `complaint_suggestion`
--

DROP TABLE IF EXISTS `complaint_suggestion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `complaint_suggestion` (
  `complt_sugst_id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_general_ci,
  `image_name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `is_status` enum('Pending','Solved','Rejected') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Pending',
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`complt_sugst_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `complaint_suggestion_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `complaint_suggestion`
--

LOCK TABLES `complaint_suggestion` WRITE;
/*!40000 ALTER TABLE `complaint_suggestion` DISABLE KEYS */;
INSERT INTO `complaint_suggestion` VALUES (1,'Result','check my result',NULL,3,'Solved',1),(2,'Finance_Department','Give my salary\r\n',NULL,4,'Solved',0),(3,'Exam_Department','Where is my shedule??',NULL,3,'Solved',1),(4,'Finance_Department','hy testing fastapi teacher routes',NULL,11,'Pending',0),(5,'Library','checking again teacher fastapi route ',NULL,11,'Pending',0),(6,'Exam_Department','checking the flash message',NULL,11,'Pending',0),(7,'Finance_Department','checking the fastapi student module ',NULL,3,'Pending',0),(8,'Result','checking apirouter',NULL,3,'Pending',0),(9,'Library','checking again apirouter\r\n',NULL,3,'Pending',0),(10,'Hostel','checking service type fastapi',NULL,3,'Pending',0),(11,'Library','checking the service fastapi new student route',NULL,10,'Rejected',0),(12,'Exam_Department','checking teacher fastapi service based',NULL,4,'Solved',0),(13,'Exam_Department','chking the orm based fastapi',NULL,3,'Rejected',0),(14,'Library','I am checking the email method functionality let me test',NULL,28,'Rejected',0),(15,'Library','i am checking the send email method ',NULL,28,'Pending',0),(16,'Exam_Department','i am testing the email has been send to you or not',NULL,28,'Pending',0),(17,'Hostel','i am checking if the email method works or not',NULL,3,'Rejected',1),(18,'Exam_Department','testing kr rha hun email template ksa hta ha show ',NULL,3,'Pending',0),(19,'Library','checking orm based student module',NULL,3,'Pending',0),(20,'Library','ofnoaj\'fqan;vnrjfv vicr',NULL,4,'Pending',0),(21,'Exam_Department','checking new project tree',NULL,3,'Pending',0);
/*!40000 ALTER TABLE `complaint_suggestion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `course_attendance_log`
--

DROP TABLE IF EXISTS `course_attendance_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course_attendance_log` (
  `log_id` int NOT NULL AUTO_INCREMENT,
  `teacher_id` int NOT NULL,
  `course_id` int NOT NULL,
  `course_schedule_id` int NOT NULL,
  `attendance_date` date NOT NULL,
  `total_students` int DEFAULT '0',
  `total_present` int DEFAULT '0',
  `total_absent` int DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  `semester` int DEFAULT NULL,
  PRIMARY KEY (`log_id`),
  KEY `teacher_id` (`teacher_id`),
  KEY `course_id` (`course_id`),
  KEY `course_schedule_id` (`course_schedule_id`),
  CONSTRAINT `cal_ibfk_1` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`teacher_id`),
  CONSTRAINT `cal_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`),
  CONSTRAINT `cal_ibfk_3` FOREIGN KEY (`course_schedule_id`) REFERENCES `course_schedule` (`course_schedule_id`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course_attendance_log`
--

LOCK TABLES `course_attendance_log` WRITE;
/*!40000 ALTER TABLE `course_attendance_log` DISABLE KEYS */;
INSERT INTO `course_attendance_log` VALUES (3,1,1,3,'2026-03-11',91,41,50,'2026-03-11 07:37:21',0,5),(4,1,1,4,'2026-03-11',1,1,0,'2026-03-11 07:37:26',0,5),(5,1,1,3,'2026-03-13',1,1,0,'2026-03-13 06:38:50',0,5),(6,1,1,4,'2026-03-19',1,1,0,'2026-03-19 05:57:07',0,5),(7,5,6,4,'2026-03-26',15,10,5,'2026-03-25 13:34:10',0,5),(8,1,1,4,'2026-09-16',2,0,2,'2026-09-17 17:59:38',0,5),(9,1,1,4,'2026-09-17',2,0,2,'2026-09-17 18:04:13',0,5),(10,1,1,2,'2026-09-18',1,1,0,'2026-09-17 18:08:00',0,5),(11,1,1,2,'2026-09-17',1,1,0,'2026-09-17 18:28:14',0,5),(12,1,1,1,'2026-10-06',1,0,1,'2026-10-05 15:07:04',0,5),(13,1,1,1,'2026-10-05',1,1,0,'2026-10-05 15:07:50',0,5),(14,1,1,3,'2026-10-05',1,0,1,'2026-10-05 15:08:01',0,5),(15,1,1,3,'2026-10-08',1,1,0,'2026-10-08 11:15:12',0,5),(16,1,1,2,'2026-10-08',1,1,0,'2026-10-08 11:15:27',0,5),(17,1,1,3,'2026-10-16',1,1,0,'2026-10-16 06:33:43',0,5),(18,1,1,3,'2026-10-19',1,1,0,'2026-10-19 12:11:22',0,5),(19,1,1,3,'2026-10-23',1,1,0,'2026-10-23 06:18:07',0,5),(20,1,1,3,'2026-11-06',1,1,0,'2026-11-06 13:10:04',0,5),(21,1,1,1,'2026-11-09',1,1,0,'2026-11-09 06:08:05',0,5),(22,1,1,3,'2026-11-09',1,1,0,'2026-11-09 06:08:10',0,5),(23,1,1,1,'2026-11-16',1,1,0,'2026-11-16 07:56:34',0,5),(24,1,1,3,'2026-11-16',1,1,0,'2026-11-16 07:56:39',0,5),(25,1,1,3,'2026-12-04',1,1,0,'2026-12-04 07:38:54',0,5),(26,1,1,3,'2026-12-07',1,1,0,'2026-12-07 09:14:39',0,5);
/*!40000 ALTER TABLE `course_attendance_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `course_schedule`
--

DROP TABLE IF EXISTS `course_schedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course_schedule` (
  `course_schedule_id` int NOT NULL AUTO_INCREMENT,
  `day_of_week` enum('Monday','Tuesday','Wednesday','Thursday','Friday') COLLATE utf8mb4_general_ci DEFAULT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `location` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `course_id` int NOT NULL,
  `section_id` int DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`course_schedule_id`),
  KEY `course_id` (`course_id`),
  KEY `section_id` (`section_id`),
  CONSTRAINT `course_schedule_ibfk_1` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`),
  CONSTRAINT `course_schedule_ibfk_2` FOREIGN KEY (`section_id`) REFERENCES `sections` (`section_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course_schedule`
--

LOCK TABLES `course_schedule` WRITE;
/*!40000 ALTER TABLE `course_schedule` DISABLE KEYS */;
INSERT INTO `course_schedule` VALUES (1,'Monday','09:00:00','11:00:00','Class Room',1,1,0),(2,'Thursday','11:00:00','17:36:00','BTF-8',1,2,0),(3,'Friday','15:00:00','17:00:00','B-Lab-1',1,3,0),(4,'Wednesday','11:00:00','03:00:00','Lab 02',1,4,0),(5,'Monday','18:25:00','20:25:00','BTF-10',3,3,0),(6,'Thursday','09:00:00','12:00:00','BTF-11',5,4,0),(7,'Friday','06:36:00','20:36:00','BTF-09',6,4,0),(8,'Thursday','06:35:00','18:35:00','BTF-11',2,3,0),(9,'Monday','10:00:00','12:00:00','Room 101',5,8,0),(10,'Tuesday','14:00:00','16:00:00','Room 102',6,9,0);
/*!40000 ALTER TABLE `course_schedule` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `courses`
--

DROP TABLE IF EXISTS `courses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `courses` (
  `course_id` int NOT NULL AUTO_INCREMENT,
  `course_name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `course_type` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `program_id` int NOT NULL,
  `credit_hours` int DEFAULT NULL,
  `no_of_lectures` int DEFAULT NULL,
  `assignments_enabled` tinyint(1) DEFAULT '1',
  `quizzes_enabled` tinyint(1) DEFAULT '1',
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`course_id`),
  KEY `program_id` (`program_id`),
  CONSTRAINT `courses_ibfk_1` FOREIGN KEY (`program_id`) REFERENCES `programs` (`program_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courses`
--

LOCK TABLES `courses` WRITE;
/*!40000 ALTER TABLE `courses` DISABLE KEYS */;
INSERT INTO `courses` VALUES (1,'Introduction to Computing','Regular',1,3,17,1,1,0),(2,'Programming Fundamentals','Regular',1,4,19,1,1,0),(3,'IT Infrastructure','Regular',2,3,12,1,1,0),(4,'Network Administration','Regular',2,3,19,1,1,0),(5,'Introduction to AI','Regular',3,3,22,1,1,0),(6,'Machine Learning','Regular',3,4,20,1,1,0);
/*!40000 ALTER TABLE `courses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exam_papers`
--

DROP TABLE IF EXISTS `exam_papers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exam_papers` (
  `paper_id` int NOT NULL AUTO_INCREMENT,
  `teacher_id` int NOT NULL,
  `course_id` int NOT NULL,
  `exam_id` int NOT NULL,
  `total_questions` int NOT NULL,
  `total_marks` float NOT NULL,
  `questions_json` json NOT NULL,
  `status` enum('Pending','Approved','Rejected') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Pending',
  `admin_remarks` text COLLATE utf8mb4_general_ci,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`paper_id`),
  UNIQUE KEY `uq_paper_teacher_course_exam` (`teacher_id`,`course_id`,`exam_id`),
  KEY `idx_exam_papers_status` (`status`),
  KEY `idx_ep_teacher` (`teacher_id`),
  KEY `idx_ep_course` (`course_id`),
  KEY `idx_ep_exam` (`exam_id`),
  CONSTRAINT `fk_ep_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`),
  CONSTRAINT `fk_ep_exam` FOREIGN KEY (`exam_id`) REFERENCES `exams` (`exam_id`),
  CONSTRAINT `fk_ep_teacher` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`teacher_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exam_papers`
--

LOCK TABLES `exam_papers` WRITE;
/*!40000 ALTER TABLE `exam_papers` DISABLE KEYS */;
INSERT INTO `exam_papers` VALUES (1,1,1,1,3,25,'[{\"clo\": \"CLO-2\", \"q_no\": 1, \"text\": \"What is computing?\", \"marks\": 8.0, \"parts\": []}, {\"clo\": \"CLO-1\", \"q_no\": 2, \"text\": \"What is programming?\", \"marks\": 9.0, \"parts\": [{\"part\": \"a\", \"text\": \"One line definition with example\", \"marks\": 3.0}, {\"part\": \"b\", \"text\": \"One scenerio based with example\", \"marks\": 3.0}, {\"part\": \"c\", \"text\": \"One coding example\", \"marks\": 3.0}]}, {\"clo\": \"CLO-1\", \"q_no\": 3, \"text\": \"Develop a complete Banking system in coding langugae python\", \"marks\": 8.0, \"parts\": []}]','Pending',NULL,'2026-12-07 13:00:42',0);
/*!40000 ALTER TABLE `exam_papers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exams`
--

DROP TABLE IF EXISTS `exams`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exams` (
  `exam_id` int NOT NULL AUTO_INCREMENT,
  `program_id` int NOT NULL,
  `exam_category` enum('Mid','Final') COLLATE utf8mb4_general_ci NOT NULL,
  `exam_date` date NOT NULL,
  `exam_semester` tinyint unsigned NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `location` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `mode` enum('Online','On Campus') COLLATE utf8mb4_general_ci NOT NULL,
  `status` enum('Concluded','Ongoing') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Ongoing',
  `is_deleted` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`exam_id`),
  KEY `fk_exam_program` (`program_id`),
  CONSTRAINT `fk_exam_program` FOREIGN KEY (`program_id`) REFERENCES `programs` (`program_id`),
  CONSTRAINT `exams_chk_1` CHECK ((`exam_semester` between 1 and 8))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exams`
--

LOCK TABLES `exams` WRITE;
/*!40000 ALTER TABLE `exams` DISABLE KEYS */;
INSERT INTO `exams` VALUES (1,1,'Mid','2026-09-30',5,'10:00:00','12:00:00','BTF-11','On Campus','Ongoing',0),(2,2,'Mid','2026-03-17',3,'11:30:00','12:33:00','B-Lab-11','Online','Concluded',0),(3,3,'Final','2026-03-27',3,'13:00:00','15:00:00','BTF-09','On Campus','Concluded',0),(4,4,'Final','2026-03-20',3,'17:37:00','19:37:00','Lahore','Online','Ongoing',0),(5,4,'Final','2026-03-26',4,'10:00:00','12:00:00','BTF-03','On Campus','Ongoing',0);
/*!40000 ALTER TABLE `exams` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fyp_groups`
--

DROP TABLE IF EXISTS `fyp_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fyp_groups` (
  `fyp_id` int NOT NULL AUTO_INCREMENT,
  `project_title` text COLLATE utf8mb4_general_ci NOT NULL,
  `description` text COLLATE utf8mb4_general_ci,
  `teacher_id` int DEFAULT NULL,
  `student_id` int NOT NULL,
  `status` enum('In Progress','Approved','Completed','Rejected') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'In Progress',
  `progress` int DEFAULT '0',
  `last_submission` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`fyp_id`),
  KEY `teacher_id` (`teacher_id`),
  KEY `student_id` (`student_id`),
  CONSTRAINT `fyp_groups_ibfk_1` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`teacher_id`),
  CONSTRAINT `fyp_groups_ibfk_2` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fyp_groups`
--

LOCK TABLES `fyp_groups` WRITE;
/*!40000 ALTER TABLE `fyp_groups` DISABLE KEYS */;
INSERT INTO `fyp_groups` VALUES (1,'checking new tree','aaaabscs',1,2,'Approved',50,'students_fyp_proposal/SID_2_20261107_131656_Week_3_Asymptotic_Notations_Student_Notes.pdf','2026-01-27 06:49:29',0),(2,'Huzaifa Title pr','i am again checking the project ',1,3,'Completed',0,'students_fyp_proposal/SID_3_portfolio-cv.pdf','2026-01-27 08:44:04',0),(3,'Developing LMS -Python-Flask-SQL','I want to develop the LMS of my University but with python flask and sqlalchemy.',4,5,'Completed',0,'students_fyp_proposal/SID_5_COA_CCP_sol.pdf','2026-03-05 06:19:33',0),(5,'finally working admin supervisor','chkng admin',4,4,'Approved',10,'students_fyp_proposal/SID_4_Organizational_Structure_and_Design.pdf','2026-03-13 11:01:22',0),(6,'checking new tree','',NULL,2,'In Progress',50,'students_fyp_proposal/SID_2_20261107_131656_Week_3_Asymptotic_Notations_Student_Notes.pdf','2026-10-02 07:00:16',0),(7,'testing service type fyp api route update','checking the fastapi route submit proposal',3,7,'Approved',10,'students_fyp_proposal/SID_7_20261002_140309_fine_report.pdf','2026-10-02 08:53:35',0);
/*!40000 ALTER TABLE `fyp_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fyp_messages`
--

DROP TABLE IF EXISTS `fyp_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fyp_messages` (
  `message_id` int NOT NULL AUTO_INCREMENT,
  `fyp_id` int NOT NULL,
  `teacher_id` int NOT NULL,
  `student_id` int NOT NULL,
  `sender_role` enum('teacher','student') COLLATE utf8mb4_general_ci NOT NULL,
  `message` text COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`message_id`),
  KEY `fyp_id` (`fyp_id`),
  CONSTRAINT `fyp_messages_ibfk_1` FOREIGN KEY (`fyp_id`) REFERENCES `fyp_groups` (`fyp_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fyp_messages`
--

LOCK TABLES `fyp_messages` WRITE;
/*!40000 ALTER TABLE `fyp_messages` DISABLE KEYS */;
INSERT INTO `fyp_messages` VALUES (1,1,1,2,'teacher','hy','2026-02-24 11:21:54',0),(2,2,1,3,'teacher','hy','2026-02-24 11:22:04',0),(3,1,1,2,'student','ji','2026-03-13 09:45:29',0),(4,5,4,4,'student','hi guys','2026-03-13 11:11:25',0),(5,1,1,2,'teacher','checking fastapi send message route','2026-09-17 16:33:28',0),(6,2,1,3,'teacher','also you checking','2026-09-17 16:34:03',0),(7,1,1,2,'student','hy i am testing fastapi response','2026-09-23 11:00:55',0),(8,1,1,2,'student','checking apirouter','2026-09-27 13:16:49',0),(9,7,3,7,'student','hi i am testing the fyp send message service based fastapi','2026-10-02 09:03:38',0),(10,1,1,2,'teacher','hecking the tchr fastapi service based api','2026-10-05 15:19:55',0),(11,2,1,3,'teacher','you didn\'t reply i am checking the fastapi servie based api','2026-10-05 15:20:27',0),(12,1,1,2,'teacher','so you didn\'t ans','2026-10-06 08:49:44',0),(13,1,1,2,'teacher','again checking','2026-10-07 10:44:06',0),(14,2,1,3,'teacher','checking again','2026-10-07 10:44:16',0),(15,1,1,2,'student','i am checking the orm based fastapi','2026-10-08 11:08:57',0),(16,1,1,2,'teacher','ok it is working','2026-10-08 11:39:54',0),(17,1,1,0,'student','hi checking the websocket message api','2026-10-23 06:12:17',0),(18,1,1,2,'student','again testing websocket msg api to verify student id is inserting or not','2026-10-23 06:17:06',0),(19,1,1,2,'teacher','ok good i also got the message from you','2026-10-23 06:18:24',0),(20,2,1,3,'teacher','can i check you to','2026-10-23 06:18:59',0),(21,2,1,3,'teacher','chk again tchr side error resolve','2026-10-23 06:34:33',0),(22,1,1,2,'teacher','chk the websocket route is working or not','2026-10-23 06:36:17',0),(23,1,1,2,'student','yes sir it is working','2026-10-23 06:36:47',0),(24,1,1,2,'teacher','good','2026-10-23 06:36:52',0),(25,1,1,2,'teacher','checking new method rpotected','2026-10-23 11:27:48',0),(26,1,1,2,'teacher','checking again','2026-10-23 11:27:55',0),(27,1,1,2,'teacher','now again','2026-10-23 11:28:33',0),(28,1,1,2,'student','yes it is working on my side too','2026-10-23 11:29:16',0),(29,1,1,2,'student','yes testing the db method','2026-10-23 11:29:48',0),(30,1,1,2,'teacher','ok let me check my side','2026-10-23 11:31:01',0),(31,1,1,2,'student','agan why db is not insertig the msg','2026-10-23 11:34:21',0),(32,1,1,2,'student','debug the db insertion','2026-10-23 11:37:43',0),(33,1,1,2,'teacher','i am getting msgs','2026-10-23 11:38:15',0),(34,1,1,2,'student','i was confuse','2026-10-23 11:41:53',0),(35,1,1,2,'student','29n40 d-ENDOENFDQNCL4U903[2\'N3','2026-10-23 11:42:14',0),(36,1,1,2,'teacher','yes good','2026-10-23 11:42:48',0),(37,1,1,2,'student','checking orm based fastapi','2026-11-06 12:59:33',0),(38,1,1,2,'teacher','yes it is working','2026-11-06 13:16:55',0),(39,1,1,2,'student','hy i am testing new project tree testing','2026-11-07 08:15:34',0),(40,1,1,2,'teacher','hi','2026-11-16 05:59:02',0);
/*!40000 ALTER TABLE `fyp_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` int NOT NULL AUTO_INCREMENT,
  `sender_id` int NOT NULL,
  `sender_role` enum('student','teacher','admin') COLLATE utf8mb4_general_ci NOT NULL,
  `receiver_id` int DEFAULT NULL,
  `receiver_role` enum('student','teacher','admin') COLLATE utf8mb4_general_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `description` text COLLATE utf8mb4_general_ci NOT NULL,
  `related_course_id` int DEFAULT NULL,
  `status` enum('Pending','Resolved','Rejected') COLLATE utf8mb4_general_ci DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `related_course_id` (`related_course_id`),
  KEY `sender_id` (`sender_id`),
  CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`related_course_id`) REFERENCES `courses` (`course_id`) ON DELETE SET NULL,
  CONSTRAINT `notifications_ibfk_2` FOREIGN KEY (`sender_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (1,8,'admin',NULL,'student','Notification checking','checking the method of notification',1,'Rejected','2026-03-13 06:21:45',1),(2,8,'admin',NULL,'teacher','checking the teacher  notify','i am just checking it.',NULL,'Rejected','2026-03-13 06:38:10',1),(3,8,'admin',5,'student','Assigning the Course','this course has been assigned to you kindly visit my office.',5,'Pending','2026-03-13 06:44:07',0),(4,8,'admin',8,'admin','hhhhhh','mjhvyufdzay',1,'Pending','2026-03-25 13:38:54',0),(5,3,'student',NULL,'admin','Improvement Subject Selected','Student 2 select course 1 for improvement',1,'Pending','2026-09-14 13:57:44',0),(6,3,'student',NULL,'admin','Improvement Subject Selected','Student 2 select course 1 for improvement',1,'Pending','2026-09-23 10:59:45',0),(7,3,'student',NULL,'admin','Improvement Subject Selected','Student 2 select course 1 for improvement',1,'Pending','2026-09-27 13:14:55',0),(8,3,'student',NULL,'admin','Improvement Subject Selected','Student 2 select course 1 for improvement',1,'Pending','2026-09-27 13:31:38',0),(9,3,'student',NULL,'admin','Improvement Subject Selected','Student 2 select course 1 for improvement',1,'Pending','2026-09-27 14:41:44',0),(10,3,'student',NULL,'admin','Improvement Subject Selected','Student 2 select course 1 for improvement',1,'Pending','2026-10-02 06:59:01',0),(11,3,'student',NULL,'admin','Improvement Subject Selected','Student 2 select course 1 for improvement',1,'Pending','2026-10-02 06:59:10',0),(12,3,'student',NULL,'admin','Improvement Subject Selected','Student 2 select course 1 for improvement',1,'Pending','2026-10-02 14:35:42',0),(13,3,'student',NULL,'admin','Improvement Subject Selected','Student 2 select course 1 for improvement',1,'Pending','2026-10-03 10:44:43',0),(14,3,'student',NULL,'admin','Improvement Subject Selected','Student 2 select course 1 for improvement',1,'Pending','2026-10-03 10:45:41',0),(15,3,'student',NULL,'admin','Improvement Subject Selected','Student 2 select course 1 for improvement',1,'Pending','2026-10-03 10:50:41',0),(16,3,'student',NULL,'admin','Improvement Subject Selected','Student 2 select course 1 for improvement',1,'Pending','2026-10-08 11:05:28',0),(17,3,'student',NULL,'admin','Improvement Subject Selected','Student 2 select course 1 for improvement',1,'Pending','2026-10-08 11:05:45',0),(18,3,'student',NULL,'admin','Improvement Subject Selected','Student 2 select course 1 for improvement',1,'Pending','2026-10-08 11:46:54',0),(19,8,'admin',NULL,'student','fastapi testing','i am checking the fastapi methods are working or not ',NULL,'Pending','2026-10-24 07:02:44',0),(20,3,'student',NULL,'admin','Improvement Subject Selected','Student 2 select course 1 for improvement',1,'Pending','2026-11-06 12:58:37',0),(21,3,'student',NULL,'admin','Improvement Subject Selected','Student 2 select course 1 for improvement',1,'Pending','2026-11-07 08:15:00',0);
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pdf_configurations`
--

DROP TABLE IF EXISTS `pdf_configurations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pdf_configurations` (
  `pdf_id` int NOT NULL AUTO_INCREMENT,
  `pdf_name` varchar(100) NOT NULL,
  `pdf_type` enum('exam','fee') DEFAULT NULL,
  `pdf_status` enum('active','not_active') DEFAULT 'active',
  `total_no` int DEFAULT NULL,
  `program_id` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `expire_at` timestamp NULL DEFAULT NULL,
  `is_deleted` int DEFAULT '0',
  PRIMARY KEY (`pdf_id`),
  KEY `program_id` (`program_id`),
  CONSTRAINT `pdf_configurations_ibfk_1` FOREIGN KEY (`program_id`) REFERENCES `programs` (`program_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pdf_configurations`
--

LOCK TABLES `pdf_configurations` WRITE;
/*!40000 ALTER TABLE `pdf_configurations` DISABLE KEYS */;
INSERT INTO `pdf_configurations` VALUES (1,'Mids Fall 2026','exam','active',0,1,'2026-10-25 09:37:11','2026-11-15 18:59:00',0),(2,'Fee Voucher November 2026','fee','active',0,1,'2026-10-25 09:37:11','2026-11-10 07:00:00',0),(3,'Mids November 2026','exam','active',NULL,1,'2026-10-25 05:00:00','2026-10-31 07:00:00',0);
/*!40000 ALTER TABLE `pdf_configurations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `programs`
--

DROP TABLE IF EXISTS `programs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `programs` (
  `program_id` int NOT NULL AUTO_INCREMENT,
  `program_name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `program_coordinator` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`program_id`),
  UNIQUE KEY `program_name` (`program_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `programs`
--

LOCK TABLES `programs` WRITE;
/*!40000 ALTER TABLE `programs` DISABLE KEYS */;
INSERT INTO `programs` VALUES (1,'BS Computer Science','Zeeshan Haider',0),(2,'BS Information Technology','Ansar Muneer',0),(3,'BS Artificial Intelligence','Shakeeb Ali',0),(4,'BS Data Science','Zohair Haider',0);
/*!40000 ALTER TABLE `programs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reset_otps`
--

DROP TABLE IF EXISTS `reset_otps`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reset_otps` (
  `otp_id` int NOT NULL AUTO_INCREMENT,
  `otp_num` int DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `otp_expire` datetime DEFAULT NULL,
  `otp_attempts` int DEFAULT '0',
  `otp_used` int DEFAULT '0',
  `create_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`otp_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `reset_otps_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reset_otps`
--

LOCK TABLES `reset_otps` WRITE;
/*!40000 ALTER TABLE `reset_otps` DISABLE KEYS */;
INSERT INTO `reset_otps` VALUES (6,379576,4,'2026-10-24 15:54:21',0,1,'2026-10-24 15:44:21'),(10,215706,3,'2026-11-08 19:20:45',0,0,'2026-11-08 19:10:44');
/*!40000 ALTER TABLE `reset_otps` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `risk_interventions`
--

DROP TABLE IF EXISTS `risk_interventions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `risk_interventions` (
  `intervention_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `created_by_user_id` int NOT NULL,
  `created_by_role` enum('teacher','admin') NOT NULL,
  `action_type` enum('Spoke','Warning','Counseling','Referred','Other') NOT NULL DEFAULT 'Spoke',
  `note` varchar(500) NOT NULL,
  `follow_up_date` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`intervention_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `risk_interventions`
--

LOCK TABLES `risk_interventions` WRITE;
/*!40000 ALTER TABLE `risk_interventions` DISABLE KEYS */;
INSERT INTO `risk_interventions` VALUES (1,2,4,'teacher','Counseling','Meet me in the office','2026-11-16','2026-11-16 07:01:44',0),(2,2,4,'teacher','Counseling','checking the error resolved','2026-11-17','2026-11-16 07:57:06',0),(3,9,4,'teacher','Spoke','good work doing',NULL,'2026-11-16 07:57:15',0),(4,11,4,'teacher','Warning','speak with me urgent','2026-11-16','2026-11-16 12:07:35',0),(5,5,4,'teacher','Referred','go to admin urgent','2026-11-17','2026-11-16 12:07:51',0);
/*!40000 ALTER TABLE `risk_interventions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sections`
--

DROP TABLE IF EXISTS `sections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sections` (
  `section_id` int NOT NULL AUTO_INCREMENT,
  `course_id` int NOT NULL,
  `section_name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `program_id` int NOT NULL,
  `semester` int NOT NULL,
  `assignments_enabled` tinyint(1) DEFAULT '1',
  `quizzes_enabled` tinyint(1) DEFAULT '1',
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`section_id`),
  KEY `course_id` (`course_id`),
  KEY `program_id` (`program_id`),
  CONSTRAINT `sections_ibfk_1` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`),
  CONSTRAINT `sections_ibfk_2` FOREIGN KEY (`program_id`) REFERENCES `programs` (`program_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sections`
--

LOCK TABLES `sections` WRITE;
/*!40000 ALTER TABLE `sections` DISABLE KEYS */;
INSERT INTO `sections` VALUES (1,1,'Blue',1,5,0,0,0),(2,1,'Green',1,5,0,0,0),(3,1,'Red',1,5,1,1,0),(4,1,'Orange',1,5,0,1,0),(5,2,'Blue',1,5,1,1,0),(6,3,'Blue',2,5,1,1,0),(7,4,'Blue',2,5,1,1,0),(8,5,'Blue',3,5,1,1,0),(9,6,'Blue',4,5,1,1,0);
/*!40000 ALTER TABLE `sections` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `semester`
--

DROP TABLE IF EXISTS `semester`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `semester` (
  `semester_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `year` year NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`semester_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `semester`
--

LOCK TABLES `semester` WRITE;
/*!40000 ALTER TABLE `semester` DISABLE KEYS */;
INSERT INTO `semester` VALUES (1,'Fall',2026,'2026-04-05','2026-06-03','2026-03-19 10:21:52',1),(2,'Spring',2026,'2026-03-04','2026-04-03','2026-03-04 11:02:43',1),(3,'Spring',2026,'2026-01-03','2026-04-03','2026-03-19 10:22:20',1),(4,'Spring',2027,'2026-03-19','2026-10-25','2026-11-07 05:07:00',0),(5,'Spring',2028,'2026-11-07','2026-11-03','2026-11-07 05:07:15',0);
/*!40000 ALTER TABLE `semester` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `semester_freeze_students`
--

DROP TABLE IF EXISTS `semester_freeze_students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `semester_freeze_students` (
  `freeze_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `semester` int NOT NULL,
  `reason` text COLLATE utf8mb4_general_ci NOT NULL,
  `status` enum('Pending','Approved','Rejected') COLLATE utf8mb4_general_ci DEFAULT 'Pending',
  `applied_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`freeze_id`),
  KEY `student_id` (`student_id`),
  CONSTRAINT `semester_freeze_students_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `semester_freeze_students`
--

LOCK TABLES `semester_freeze_students` WRITE;
/*!40000 ALTER TABLE `semester_freeze_students` DISABLE KEYS */;
INSERT INTO `semester_freeze_students` VALUES (1,3,5,'I am checking the semester freeze routes and methods for admin','Rejected','2026-03-05 13:36:02',0),(2,2,5,'checking the fastapi freeze request','Rejected','2026-09-23 16:00:25',0);
/*!40000 ALTER TABLE `semester_freeze_students` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_course`
--

DROP TABLE IF EXISTS `student_course`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_course` (
  `student_course_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `course_id` int NOT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`student_course_id`),
  UNIQUE KEY `unique_student_course` (`student_id`,`course_id`),
  KEY `student_id` (`student_id`),
  KEY `course_id` (`course_id`),
  CONSTRAINT `student_course_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  CONSTRAINT `student_course_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_course`
--

LOCK TABLES `student_course` WRITE;
/*!40000 ALTER TABLE `student_course` DISABLE KEYS */;
INSERT INTO `student_course` VALUES (1,2,1,0,'2026-03-16 08:16:08'),(2,3,1,1,'2026-03-16 08:16:08'),(3,4,1,1,'2026-03-16 08:16:08'),(4,5,1,0,'2026-03-16 08:16:08'),(5,7,3,0,'2026-03-16 08:16:08'),(6,9,4,0,'2026-03-19 10:25:35'),(7,2,2,0,'2026-03-25 13:31:14'),(8,4,3,0,'2026-10-24 06:54:52'),(9,13,4,0,'2026-11-07 05:10:27'),(10,5,5,0,'2026-11-16 12:04:09'),(11,7,6,0,'2026-11-16 12:04:09'),(12,9,3,0,'2026-11-16 12:04:09'),(13,10,6,0,'2026-11-16 12:04:09'),(14,11,1,0,'2026-11-16 12:04:09'),(15,12,5,0,'2026-11-16 12:04:09'),(16,13,5,0,'2026-11-16 12:04:09');
/*!40000 ALTER TABLE `student_course` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_fail_subjects`
--

DROP TABLE IF EXISTS `student_fail_subjects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_fail_subjects` (
  `student_fail_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `course_id` int NOT NULL,
  `status` enum('Pending','Approved','Rejected') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Pending',
  `create_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`student_fail_id`),
  KEY `student_id` (`student_id`),
  KEY `course_id` (`course_id`),
  CONSTRAINT `student_fail_subjects_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  CONSTRAINT `student_fail_subjects_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_fail_subjects`
--

LOCK TABLES `student_fail_subjects` WRITE;
/*!40000 ALTER TABLE `student_fail_subjects` DISABLE KEYS */;
/*!40000 ALTER TABLE `student_fail_subjects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_fees`
--

DROP TABLE IF EXISTS `student_fees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_fees` (
  `student_fees_id` int NOT NULL AUTO_INCREMENT,
  `fee_amount` decimal(10,2) NOT NULL,
  `fee_status` enum('paid','due') COLLATE utf8mb4_general_ci DEFAULT 'due',
  `update_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `voucher_front_pic` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `voucher_back_pic` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `program_id` int NOT NULL,
  `fee_month` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `student_id` int NOT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`student_fees_id`),
  KEY `program_id` (`program_id`),
  KEY `student_id` (`student_id`),
  CONSTRAINT `student_fees_ibfk_1` FOREIGN KEY (`program_id`) REFERENCES `programs` (`program_id`),
  CONSTRAINT `student_fees_ibfk_2` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_fees`
--

LOCK TABLES `student_fees` WRITE;
/*!40000 ALTER TABLE `student_fees` DISABLE KEYS */;
INSERT INTO `student_fees` VALUES (1,18708.00,'paid','2026-11-07 08:03:35','voucher_pics/student_4_front_contact.PNG','voucher_pics/student_4_back_prj.PNG',1,'December',4,0),(2,68102.00,'paid','2026-11-07 08:03:35','voucher_pics/student_2_front_dep_view.PNG','voucher_pics/student_2_back_students_view.PNG',1,'January',2,0),(3,18708.00,'due','2026-03-25 13:21:57',NULL,NULL,4,'December',5,0),(4,19644.00,'paid','2026-03-19 10:25:10',NULL,NULL,4,'December',9,0),(5,12000.00,'paid','2026-11-11 04:57:08',NULL,NULL,3,'December',8,0),(6,12345.00,'paid','2026-11-16 04:41:35','voucher_pics/student_2_front_Screenshot_2026-09-14_184408.png','voucher_pics/student_2_back_Screenshot_2026-09-14_184408.png',1,'February',2,0),(7,19000.00,'paid','2026-11-16 04:41:44','voucher_pics/student_2_front_Screenshot_2026-09-16_175618.png','voucher_pics/student_2_back_Screenshot_2026-09-16_175806.png',1,'September',2,0),(8,12345.00,'paid','2026-11-07 08:03:35','voucher_pics/student_2_front_map_visualization.png','voucher_pics/student_2_back_project_tree.png',1,'July',2,0),(9,30000.00,'paid','2026-11-07 08:03:35','voucher_pics/student_2_front_test4.jpg','voucher_pics/student_2_back_test5.jpg',1,'October',2,0),(10,123455.00,'paid','2026-11-16 04:41:49','voucher_pics/student_2_front_test8.jpg','voucher_pics/student_2_back_test6.jpg',1,'July',2,0),(11,30000.00,'paid','2026-11-16 04:41:53','voucher_pics/student_2_front_map_visualization.png','voucher_pics/student_2_back_analyze_api_response.png',1,'August',2,0),(12,87655.00,'paid','2026-11-16 04:41:57','voucher_pics/student_2_front_Screenshot_2026-09-14_190312.png','voucher_pics/student_2_back_Screenshot_2026-09-14_184408.png',1,'February',2,0),(13,1267.00,'paid','2026-11-16 04:42:01','voucher_pics/student_2_front_Screenshot_2026-09-16_175618.png','voucher_pics/student_2_back_Screenshot_2026-09-16_175806.png',1,'February',2,0),(14,12453.00,'paid','2026-10-24 06:48:40',NULL,NULL,1,'November',8,0),(15,1248953.00,'paid','2026-11-07 08:03:35','voucher_pics/student_13_front_project_tree.png','voucher_pics/student_13_back_analyze_api_response.png',3,'October',13,0),(16,1090933.00,'paid','2026-11-16 04:42:05','voucher_pics/student_2_front_Screenshot_2026-09-16_175618.png','voucher_pics/student_2_back_Screenshot_2026-09-16_181442.png',1,'November',2,0),(17,456.00,'paid','2026-11-16 04:42:10','voucher_pics/student_2_front_analyze_api_response.png','voucher_pics/student_2_back_geojson_api_response.png',1,'May',2,0),(18,465902.00,'paid','2026-11-07 05:05:37',NULL,NULL,3,'November',12,0),(19,1255.00,'paid','2026-11-16 04:53:01','voucher_pics/student_2_front_Screenshot_2026-09-17_203316.png','voucher_pics/student_2_back_Screenshot_2026-09-16_181159.png',1,'March',2,0),(20,19999.00,'paid','2026-11-16 04:53:05','voucher_pics/student_2_front_Screenshot_2026-09-18_190813.png','voucher_pics/student_2_back_Screenshot_2026-09-16_181442.png',1,'June',2,0),(21,1111.00,'paid','2026-11-07 08:14:23','voucher_pics/student_2_front_Capture001.png','voucher_pics/student_2_back_Capture001.png',1,'December',2,0),(22,12345.00,'paid','2026-11-16 04:53:09','voucher_pics/student_2_front_Screenshot_2026-09-18_190813.png','voucher_pics/student_2_back_map_visualization.png',1,'July',2,0),(23,766.00,'paid','2026-11-11 04:57:16','voucher_pics/student_2_front_Screenshot_2026-09-20_130413.png','voucher_pics/student_2_back_Screenshot_2026-09-19_203515.png',1,'July',2,0),(24,15000.00,'due','2026-11-16 12:04:10',NULL,NULL,4,'September',7,0),(25,15000.00,'due','2026-11-16 12:04:10',NULL,NULL,4,'October',7,0),(26,15000.00,'due','2026-11-16 12:04:10',NULL,NULL,2,'September',9,0),(27,15000.00,'due','2026-11-16 12:04:10',NULL,NULL,4,'September',10,0),(28,15000.00,'due','2026-11-16 12:04:10',NULL,NULL,4,'October',10,0),(29,15000.00,'due','2026-11-16 12:04:10',NULL,NULL,4,'November',10,0),(30,15000.00,'due','2026-11-16 12:04:10',NULL,NULL,1,'September',11,0),(31,15000.00,'due','2026-11-16 12:04:10',NULL,NULL,1,'October',11,0);
/*!40000 ALTER TABLE `student_fees` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_improvement`
--

DROP TABLE IF EXISTS `student_improvement`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_improvement` (
  `improvement_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `course_id` int NOT NULL,
  `status` enum('Pending','Approved','Rejected') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Pending',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`improvement_id`),
  UNIQUE KEY `unique_student_improvement` (`student_id`),
  KEY `student_id` (`student_id`),
  KEY `course_id` (`course_id`),
  CONSTRAINT `student_improvement_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  CONSTRAINT `student_improvement_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_improvement`
--

LOCK TABLES `student_improvement` WRITE;
/*!40000 ALTER TABLE `student_improvement` DISABLE KEYS */;
/*!40000 ALTER TABLE `student_improvement` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_result_marks`
--

DROP TABLE IF EXISTS `student_result_marks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_result_marks` (
  `marks_id` int NOT NULL AUTO_INCREMENT,
  `student_course_id` int NOT NULL,
  `student_result_id` int NOT NULL,
  `total_marks` int DEFAULT '0',
  `student_grade` varchar(10) COLLATE utf8mb4_general_ci NOT NULL,
  `status` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `student_semester` int DEFAULT NULL,
  `sessional_marks` int DEFAULT '0',
  `mid_marks` int DEFAULT '0',
  `final_marks` int DEFAULT '0',
  `subject_gpa` decimal(3,2) DEFAULT '0.00',
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`marks_id`),
  UNIQUE KEY `uq_scm` (`student_course_id`),
  KEY `student_course_id` (`student_course_id`),
  KEY `student_result_id` (`student_result_id`),
  CONSTRAINT `student_result_marks_ibfk_1` FOREIGN KEY (`student_course_id`) REFERENCES `student_course` (`student_course_id`),
  CONSTRAINT `student_result_marks_ibfk_2` FOREIGN KEY (`student_result_id`) REFERENCES `student_results` (`student_result_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_result_marks`
--

LOCK TABLES `student_result_marks` WRITE;
/*!40000 ALTER TABLE `student_result_marks` DISABLE KEYS */;
INSERT INTO `student_result_marks` VALUES (1,1,1,89,'A','Pass',5,18,28,43,4.00,0),(2,3,2,75,'B+','Pass',5,18,23,34,3.30,0),(3,2,3,80,'A-','Pass',5,12,23,45,3.70,0),(4,4,4,82,'A-','Pass',5,18,23,41,3.70,0),(5,10,4,40,'F','Fail',5,8,12,20,0.00,0),(6,11,5,34,'F','Fail',5,6,10,18,0.00,0),(7,12,6,42,'F','Fail',5,9,11,22,0.00,0),(8,13,7,29,'F','Fail',5,5,9,15,0.00,0),(9,14,8,46,'F','Fail',5,10,12,24,0.00,0),(10,15,9,82,'B+','Pass',5,18,24,40,3.30,0),(11,16,10,75,'B','Pass',5,15,22,38,3.00,0);
/*!40000 ALTER TABLE `student_result_marks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_results`
--

DROP TABLE IF EXISTS `student_results`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_results` (
  `student_result_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `student_semester` int NOT NULL,
  `overall_gpa` decimal(3,2) NOT NULL,
  `result_status` enum('Pass','Fail') COLLATE utf8mb4_general_ci NOT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`student_result_id`),
  UNIQUE KEY `unique_student_semester` (`student_id`,`student_semester`),
  KEY `student_id` (`student_id`),
  KEY `idx_student_semester` (`student_id`,`student_semester`),
  CONSTRAINT `student_results_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`),
  CONSTRAINT `student_results_chk_1` CHECK ((`overall_gpa` between 0.00 and 4.00))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_results`
--

LOCK TABLES `student_results` WRITE;
/*!40000 ALTER TABLE `student_results` DISABLE KEYS */;
INSERT INTO `student_results` VALUES (1,2,5,4.00,'Pass',0,'2026-10-06 10:05:39'),(2,4,5,3.30,'Pass',0,'2026-10-07 10:39:35'),(3,3,5,3.70,'Pass',0,'2026-10-08 11:38:40'),(4,5,5,1.20,'Fail',0,'2026-10-08 11:39:19'),(5,7,5,1.10,'Fail',0,'2026-11-16 12:04:09'),(6,9,5,1.40,'Fail',0,'2026-11-16 12:04:09'),(7,10,5,0.90,'Fail',0,'2026-11-16 12:04:09'),(8,11,5,1.60,'Fail',0,'2026-11-16 12:04:09'),(9,12,5,3.50,'Pass',0,'2026-11-16 12:04:09'),(10,13,5,3.00,'Pass',0,'2026-11-16 12:04:09');
/*!40000 ALTER TABLE `student_results` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_risk_history`
--

DROP TABLE IF EXISTS `student_risk_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_risk_history` (
  `history_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `snapshot_date` date NOT NULL,
  `semester` int NOT NULL,
  `risk_score` decimal(4,3) NOT NULL,
  `risk_level` enum('Low','Medium','High') NOT NULL,
  PRIMARY KEY (`history_id`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_risk_history`
--

LOCK TABLES `student_risk_history` WRITE;
/*!40000 ALTER TABLE `student_risk_history` DISABLE KEYS */;
INSERT INTO `student_risk_history` VALUES (1,2,'2026-11-15',7,0.525,'Medium'),(2,3,'2026-11-15',6,0.000,'Low'),(3,4,'2026-11-15',6,0.038,'Low'),(4,7,'2026-11-15',1,0.000,'Low'),(5,9,'2026-11-15',7,0.000,'Low'),(6,10,'2026-11-15',1,0.000,'Low'),(7,11,'2026-11-15',1,0.000,'Low'),(8,12,'2026-11-15',7,0.000,'Low'),(9,13,'2026-11-15',4,0.000,'Low'),(10,2,'2026-11-16',7,0.378,'Medium'),(11,3,'2026-11-16',6,0.075,'Low'),(12,4,'2026-11-16',6,0.122,'Low'),(13,7,'2026-11-16',1,0.885,'High'),(14,9,'2026-11-16',7,0.761,'High'),(15,10,'2026-11-16',1,0.940,'High'),(16,11,'2026-11-16',1,0.836,'High'),(17,12,'2026-11-16',7,0.035,'Low'),(18,13,'2026-11-16',4,0.042,'Low'),(19,5,'2026-11-16',3,0.756,'High'),(20,2,'2026-12-04',7,0.378,'Medium'),(21,3,'2026-12-04',6,0.075,'Low'),(22,4,'2026-12-04',6,0.122,'Low'),(23,5,'2026-12-04',3,0.756,'High'),(24,7,'2026-12-04',1,0.885,'High'),(25,9,'2026-12-04',7,0.761,'High'),(26,10,'2026-12-04',1,0.940,'High'),(27,11,'2026-12-04',1,0.836,'High'),(28,12,'2026-12-04',7,0.035,'Low'),(29,13,'2026-12-04',4,0.042,'Low'),(30,2,'2026-12-07',7,0.378,'Medium'),(31,3,'2026-12-07',6,0.075,'Low'),(32,4,'2026-12-07',6,0.122,'Low'),(33,5,'2026-12-07',3,0.756,'High'),(34,7,'2026-12-07',1,0.885,'High'),(35,9,'2026-12-07',7,0.761,'High'),(36,10,'2026-12-07',1,0.940,'High'),(37,11,'2026-12-07',1,0.836,'High'),(38,12,'2026-12-07',7,0.035,'Low'),(39,13,'2026-12-07',4,0.042,'Low');
/*!40000 ALTER TABLE `student_risk_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_risk_scores`
--

DROP TABLE IF EXISTS `student_risk_scores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_risk_scores` (
  `risk_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `semester` int NOT NULL,
  `risk_score` decimal(4,3) NOT NULL,
  `risk_level` enum('Low','Medium','High') NOT NULL,
  `factors` json DEFAULT NULL,
  `model_version` varchar(30) DEFAULT 'rules-v1',
  `computed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`risk_id`),
  UNIQUE KEY `uq_risk_student_sem` (`student_id`,`semester`),
  KEY `idx_risk_student` (`student_id`),
  CONSTRAINT `fk_risk_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_risk_scores`
--

LOCK TABLES `student_risk_scores` WRITE;
/*!40000 ALTER TABLE `student_risk_scores` DISABLE KEYS */;
INSERT INTO `student_risk_scores` VALUES (1,2,7,0.378,'Medium','[\"Low attendance (50.0%)\", \"Weak assignments/quizzes (40.0%)\"]','hybrid-v1','2026-12-07 09:18:01',0),(2,3,6,0.075,'Low','[]','hybrid-v1','2026-12-07 09:18:01',0),(3,4,6,0.122,'Low','[]','hybrid-v1','2026-12-07 09:18:01',0),(4,7,1,0.885,'High','[\"Low attendance (25.0%)\", \"Low GPA last semester (1.1)\", \"1 failed subject(s)\", \"2 unpaid fee(s)\", \"Weak assignments/quizzes (20.0%)\"]','hybrid-v1','2026-12-07 09:18:01',0),(5,9,7,0.761,'High','[\"Low attendance (25.0%)\", \"Low GPA last semester (1.4)\", \"1 failed subject(s)\", \"1 unpaid fee(s)\", \"Weak assignments/quizzes (30.0%)\"]','hybrid-v1','2026-12-07 09:18:01',0),(6,10,1,0.940,'High','[\"Low attendance (25.0%)\", \"Low GPA last semester (0.9)\", \"1 failed subject(s)\", \"3 unpaid fee(s)\", \"Weak assignments/quizzes (5.0%)\"]','hybrid-v1','2026-12-07 09:18:01',0),(7,11,1,0.836,'High','[\"Low attendance (25.0%)\", \"Low GPA last semester (1.6)\", \"1 failed subject(s)\", \"2 unpaid fee(s)\", \"Weak assignments/quizzes (35.0%)\"]','hybrid-v1','2026-12-07 09:18:01',0),(8,12,7,0.035,'Low','[]','hybrid-v1','2026-12-07 09:18:01',0),(9,13,4,0.042,'Low','[]','hybrid-v1','2026-12-07 09:18:01',0),(10,5,3,0.756,'High','[\"Low attendance (57.1%)\", \"Low GPA last semester (1.2)\", \"1 failed subject(s)\", \"1 unpaid fee(s)\", \"Weak assignments/quizzes (20.0%)\"]','hybrid-v1','2026-12-07 09:18:01',0);
/*!40000 ALTER TABLE `student_risk_scores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_section`
--

DROP TABLE IF EXISTS `student_section`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_section` (
  `student_section_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `section_id` int NOT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`student_section_id`),
  UNIQUE KEY `unique_student_section` (`student_id`,`section_id`),
  KEY `fk_ss_student` (`student_id`),
  KEY `fk_ss_section` (`section_id`),
  CONSTRAINT `fk_ss_section` FOREIGN KEY (`section_id`) REFERENCES `sections` (`section_id`),
  CONSTRAINT `fk_ss_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_section`
--

LOCK TABLES `student_section` WRITE;
/*!40000 ALTER TABLE `student_section` DISABLE KEYS */;
INSERT INTO `student_section` VALUES (1,2,1,0,'2026-03-16 08:16:08'),(2,3,3,1,'2026-03-16 08:16:08'),(3,4,4,0,'2026-03-16 08:16:08'),(4,5,2,0,'2026-03-16 08:16:08'),(5,9,5,0,'2026-03-19 10:25:35'),(6,2,4,0,'2026-03-25 13:31:14'),(7,13,4,0,'2026-11-07 05:10:27'),(8,5,8,0,'2026-11-16 12:04:09'),(9,7,9,0,'2026-11-16 12:04:09'),(10,9,6,0,'2026-11-16 12:04:09'),(11,10,9,0,'2026-11-16 12:04:09'),(12,11,1,0,'2026-11-16 12:04:09'),(13,12,8,0,'2026-11-16 12:04:09'),(14,13,8,0,'2026-11-16 12:04:09');
/*!40000 ALTER TABLE `student_section` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_submissions`
--

DROP TABLE IF EXISTS `student_submissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_submissions` (
  `submission_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int DEFAULT NULL,
  `course_id` int DEFAULT NULL,
  `section_id` int DEFAULT NULL,
  `file_path` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `submission_type` enum('assignment','quiz') COLLATE utf8mb4_general_ci DEFAULT NULL,
  `upload_date` datetime DEFAULT CURRENT_TIMESTAMP,
  `submission_status` enum('Best','Average','Worst','Pending') COLLATE utf8mb4_general_ci DEFAULT 'Pending',
  `marks` int DEFAULT NULL,
  `total_marks` int DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`submission_id`),
  KEY `fk_sub_student` (`student_id`),
  KEY `fk_sub_course` (`course_id`),
  KEY `fk_sub_section` (`section_id`),
  CONSTRAINT `fk_sub_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`),
  CONSTRAINT `fk_sub_section` FOREIGN KEY (`section_id`) REFERENCES `sections` (`section_id`),
  CONSTRAINT `fk_sub_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_submissions`
--

LOCK TABLES `student_submissions` WRITE;
/*!40000 ALTER TABLE `student_submissions` DISABLE KEYS */;
INSERT INTO `student_submissions` VALUES (1,3,1,3,'students_assignments/SID3_20260204_120727_new_cover.docx','assignment','2026-02-04 12:07:27','Best',5,5,0),(2,3,1,3,'students_quizes/SID3_20260204_121554_Student_Management_System_Report_Project.docx','quiz','2026-02-04 12:15:54','Best',2,5,0),(4,4,1,4,'students_assignments/SID4_20260204_135820_add_view_st.PNG','assignment','2026-02-04 13:58:20','Best',3,5,0),(5,4,1,4,'students_quizes/SID4_20260204_135954_home_view.PNG','quiz','2026-02-04 13:59:54','Best',3,5,0),(7,2,1,1,'students_assignments/SID_2_20261008_161308_Python_AI_ML_Developer.pdf','assignment','2026-10-08 16:13:08','Worst',4,5,0),(8,2,1,1,'students_quizes/SID_2_20261008_161413_InfinityWave_internship_certificate.pdf','quiz','2026-10-08 16:14:13','Average',0,5,0),(9,5,5,8,'students_assignments/test_seed_s5_a.pdf','assignment','2026-11-16 17:04:09','Worst',1,5,0),(10,5,5,8,'students_quizes/test_seed_s5_q.pdf','quiz','2026-11-16 17:04:09','Worst',1,5,0),(11,7,6,9,'students_assignments/test_seed_s7_a.pdf','assignment','2026-11-16 17:04:09','Worst',2,10,0),(12,7,6,9,'students_quizes/test_seed_s7_q.pdf','quiz','2026-11-16 17:04:09','Worst',1,5,0),(13,9,3,6,'students_assignments/test_seed_s9_a.pdf','assignment','2026-11-16 17:04:09','Worst',2,10,0),(14,9,3,6,'students_quizes/test_seed_s9_q.pdf','quiz','2026-11-16 17:04:09','Worst',2,5,0),(15,10,6,9,'students_assignments/test_seed_s10_a.pdf','assignment','2026-11-16 17:04:09','Worst',1,10,0),(16,10,6,9,'students_quizes/test_seed_s10_q.pdf','quiz','2026-11-16 17:04:09','Worst',0,5,0),(17,11,1,1,'students_assignments/test_seed_s11_a.pdf','assignment','2026-11-16 17:04:09','Worst',3,10,0),(18,11,1,1,'students_quizes/test_seed_s11_q.pdf','quiz','2026-11-16 17:04:09','Worst',2,5,0),(19,12,5,8,'students_assignments/test_seed_s12_a.pdf','assignment','2026-11-16 17:04:09','Best',9,10,0),(20,12,5,8,'students_quizes/test_seed_s12_q.pdf','quiz','2026-11-16 17:04:10','Best',4,5,0),(21,13,5,8,'students_assignments/test_seed_s13_a.pdf','assignment','2026-11-16 17:04:10','Best',8,10,0),(22,13,5,8,'students_quizes/test_seed_s13_q.pdf','quiz','2026-11-16 17:04:10','Best',4,5,0);
/*!40000 ALTER TABLE `student_submissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `students` (
  `student_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `first_name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `last_name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `contact` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `last_qualification` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `program_id` int NOT NULL,
  `admission_session` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `admission_date` date DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  `current_semester` int DEFAULT '1',
  PRIMARY KEY (`student_id`),
  UNIQUE KEY `user_id` (`user_id`),
  KEY `program_id` (`program_id`),
  CONSTRAINT `students_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `students_ibfk_2` FOREIGN KEY (`program_id`) REFERENCES `programs` (`program_id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students`
--

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
INSERT INTO `students` VALUES (2,3,'Umair','Ullah','923150484043','cashquick449@gmail.com','FSC-PreMedical',1,'Fall-2023','2024-01-10',0,7),(3,5,'Muhammad','Huzaifa','923047698099','centralstate123@gmail.com','ICS',1,'Fall-2023','2025-12-31',0,6),(4,6,'Muhammad','Hammad','923047698098','hammadcentral123@gmail.com','FSC-PreMedical',1,'Fall-2023','2025-12-31',0,6),(5,7,'Mubeen','khurram','923057698092','mubeenmuzaffar123@gmail.com','ICS',3,'Fall-2026','2026-03-04',0,3),(6,9,'Haris','Rizwan','03047698099','hariscentral123@gmail.com','Intermediate',4,'Spring 2026','2026-03-04',1,1),(7,10,'Aiman','Rizwan','923047698099','aiman123@gmail.com','FSC-Engrineering',4,'Spring 2026','2026-04-03',0,1),(8,15,'New ','student','923047698091','newstudent@gmail.com','Intermediate',3,'Spring 2026','2026-03-17',1,2),(9,16,'check','model','03047598091','model@gmail.com','Intermediate',2,'Fall-2026','2026-03-02',0,7),(10,17,'Checking','Model','923047698098','modal@gmail.com','FSC-Engrineering',4,'Spring 2026','2026-03-20',0,1),(11,23,'main fastapi','checking','3150484045','checkmain123@gmail.com',NULL,1,NULL,'2026-09-22',0,1),(12,26,'Fast','Api','3150484041','fastapistudent@gmail.com','FSC',3,'Fall-2026','2002-10-01',0,7),(13,28,'Email','send','3150484040','sendemail123@gmail.com','FSC',3,'Fall-2026','2026-10-01',0,4),(14,29,'orm','student','3150484040','ormcentral@gmail.com','FSC',2,'Fall-2026','2026-11-07',1,1);
/*!40000 ALTER TABLE `students` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `summer_registration`
--

DROP TABLE IF EXISTS `summer_registration`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `summer_registration` (
  `registration_id` int NOT NULL AUTO_INCREMENT,
  `student_id` int NOT NULL,
  `course_id` int NOT NULL,
  `summer_semesters_id` int NOT NULL,
  `registration_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`registration_id`),
  KEY `fk_summer_student` (`student_id`),
  KEY `fk_summer_course` (`course_id`),
  KEY `fk_summer_semester` (`summer_semesters_id`),
  CONSTRAINT `fk_summer_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_summer_semester` FOREIGN KEY (`summer_semesters_id`) REFERENCES `summer_semesters` (`summer_semesters_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_summer_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`student_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `summer_registration`
--

LOCK TABLES `summer_registration` WRITE;
/*!40000 ALTER TABLE `summer_registration` DISABLE KEYS */;
INSERT INTO `summer_registration` VALUES (2,3,4,2,'2026-03-05 11:02:18',0);
/*!40000 ALTER TABLE `summer_registration` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `summer_semesters`
--

DROP TABLE IF EXISTS `summer_semesters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `summer_semesters` (
  `summer_semesters_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `year` year DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `previous_semester_id` int DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` enum('Open','Closed') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Open',
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`summer_semesters_id`),
  KEY `previous_semester_id` (`previous_semester_id`),
  CONSTRAINT `summer_semesters_ibfk_1` FOREIGN KEY (`previous_semester_id`) REFERENCES `semester` (`semester_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `summer_semesters`
--

LOCK TABLES `summer_semesters` WRITE;
/*!40000 ALTER TABLE `summer_semesters` DISABLE KEYS */;
INSERT INTO `summer_semesters` VALUES (1,'Winter',2026,'2026-03-05','2026-03-06',1,'2026-03-05 10:22:54','Open',0),(2,'Summer',2026,'2026-04-05','2026-07-05',1,'2026-03-05 10:25:17','Open',0),(3,'Summer Back',2026,'2026-03-19','2026-03-28',1,'2026-03-19 10:26:54','Open',0),(4,'Fastapi summer',2026,'2026-10-01','2026-12-01',NULL,'2026-10-24 06:57:27','Open',0),(5,'ORM Summer',2026,'2026-11-07','2026-12-07',NULL,'2026-11-07 05:12:09','Open',0);
/*!40000 ALTER TABLE `summer_semesters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `system_settings`
--

DROP TABLE IF EXISTS `system_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `system_settings` (
  `setting_key` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `setting_value` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_general_ci,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`setting_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `system_settings`
--

LOCK TABLES `system_settings` WRITE;
/*!40000 ALTER TABLE `system_settings` DISABLE KEYS */;
INSERT INTO `system_settings` VALUES ('current_term','1','Fall 2026',0),('is_admission_open','0','Controls if the signup/admission page is accessible',0),('is_course_reg_open','1','Controls if students can register for new courses',0),('is_summer_app_open','1','Controls if summer semester applications are enabled',0);
/*!40000 ALTER TABLE `system_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teacher_course`
--

DROP TABLE IF EXISTS `teacher_course`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teacher_course` (
  `teacher_course_id` int NOT NULL AUTO_INCREMENT,
  `teacher_id` int NOT NULL,
  `course_id` int NOT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  `section_id` int DEFAULT NULL,
  PRIMARY KEY (`teacher_course_id`),
  UNIQUE KEY `uq_teacher_course_section` (`teacher_id`,`course_id`,`section_id`),
  KEY `teacher_id` (`teacher_id`),
  KEY `course_id` (`course_id`),
  KEY `idx_tc_section` (`section_id`),
  CONSTRAINT `fk_tc_section` FOREIGN KEY (`section_id`) REFERENCES `sections` (`section_id`),
  CONSTRAINT `teacher_course_ibfk_1` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`teacher_id`),
  CONSTRAINT `teacher_course_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teacher_course`
--

LOCK TABLES `teacher_course` WRITE;
/*!40000 ALTER TABLE `teacher_course` DISABLE KEYS */;
INSERT INTO `teacher_course` VALUES (1,1,1,0,1),(2,1,2,0,5),(3,3,5,0,8),(4,3,6,0,9),(8,4,1,0,4),(9,4,2,1,5),(10,4,6,0,9),(11,4,4,0,7),(12,1,4,0,7),(15,5,2,0,5),(16,5,3,0,6),(17,5,5,0,8),(18,5,6,0,9),(19,5,1,0,2),(20,7,2,0,5),(21,7,6,0,9),(22,2,3,0,6),(23,8,1,0,3),(24,8,3,0,6),(25,1,1,0,2),(26,1,1,0,3),(27,1,1,0,4);
/*!40000 ALTER TABLE `teacher_course` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teacher_salary`
--

DROP TABLE IF EXISTS `teacher_salary`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teacher_salary` (
  `salary_id` int NOT NULL AUTO_INCREMENT,
  `teacher_id` int NOT NULL,
  `month` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `year` int NOT NULL,
  `basic_salary` decimal(10,2) NOT NULL,
  `bonus` decimal(10,2) DEFAULT '0.00',
  `deductions` decimal(10,2) DEFAULT '0.00',
  `status` enum('Pending','Paid') COLLATE utf8mb4_general_ci DEFAULT 'Pending',
  `is_deleted` tinyint DEFAULT '0',
  PRIMARY KEY (`salary_id`),
  KEY `teacher_id` (`teacher_id`),
  CONSTRAINT `teacher_salary_ibfk_1` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`teacher_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teacher_salary`
--

LOCK TABLES `teacher_salary` WRITE;
/*!40000 ALTER TABLE `teacher_salary` DISABLE KEYS */;
INSERT INTO `teacher_salary` VALUES (1,4,'March',2026,35000.00,2500.00,500.00,'Paid',0),(2,1,'April',2026,45000.00,3500.00,1199.99,'Paid',0),(3,4,'January',2026,45000.00,5400.00,600.00,'Paid',0),(4,5,'March',2026,12000.00,1200.00,100.00,'Paid',0),(5,4,'November',2026,540000.00,2300.00,1.00,'Paid',0);
/*!40000 ALTER TABLE `teacher_salary` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `teachers`
--

DROP TABLE IF EXISTS `teachers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `teachers` (
  `teacher_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `first_name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `last_name` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `contact_num` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `qualification` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `joining_date` date DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`teacher_id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `teachers_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `teachers`
--

LOCK TABLES `teachers` WRITE;
/*!40000 ALTER TABLE `teachers` DISABLE KEYS */;
INSERT INTO `teachers` VALUES (1,4,'sana','fatima','sanacentral123@gmail.com','923150484043','Graduation','2025-12-30',0),(2,11,'Asim','Bashir','asimcentral123@gmail.com','923100484042','Master','2026-03-08',0),(3,13,'Ali','Imran','alicentral123@gmal.com','0315048404','Master','2026-03-08',0),(4,14,'Muhammad','Bashir','bashir123@gmail.com','923094645444','Phd','2027-03-12',0),(5,18,'check','model','charlie123@gmail.com','0315048403','Bachelor','2026-03-26',0),(6,24,'main fastapi','checking teacher','checkmain1234@gmail.com','3150484047',NULL,'2026-09-22',0),(7,27,'fastapi','testing','fasttesttchr@gmail.com','923150484146','Masters','2026-10-24',0),(8,30,'orm','teacher','ormteacher123@gmail.com','923150484142','Masters','2026-11-07',0);
/*!40000 ALTER TABLE `teachers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `role_id` int NOT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`),
  KEY `role_id` (`role_id`),
  CONSTRAINT `users_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `users_role` (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'teacher@gmail.com','scrypt:32768:8:1$CeJBgdFFe1vMPnvT$59f8ad1cc8447fea3e9a0a4d831b97466af81a408925874c04c7062c4475df9c3dba1c18da1491cd5c0b329db8395e13f18b6f9b70d96c1bf4967983f62a517f',1,0),(2,'student@gmail.com','54321',2,0),(3,'cashquick449@gmail.com','scrypt:32768:8:1$CbFFz9CakqMct8f4$9f681d85cebc1d518c4d8e1a87dc5095c4c8eea52430501b202163bf2dcf5fca83370ad3f039171849f2717aa3feb12f860fd6dd8fe01c40a1a15373527c50c1',2,0),(4,'sanacentral123@gmail.com','scrypt:32768:8:1$z8ZGT2iJu83P5PzK$0ecff0a7d69af4fe5e5332ba990e69c511601f9e2f8f6132189f2246c3df471733e5cd9a94620e57560c247a2819a98f92bde3f0bc5277a92838d2bec327c485',1,0),(5,'centralstate123@gmail.com','scrypt:32768:8:1$I9n0FGjNKaqHRaC4$3e9a48dd81365bda10cf83a4ab1e1eab8c15ac930da13bc1742efef4f4ea57274842f7ab41d824c2c8f135c5f214071ac911d9dd1a334ff553388ab2d0369575',2,0),(6,'hammadcentral123@gmail.com','scrypt:32768:8:1$jfSOWTiPsrWqazKQ$221c31ec18f224255ea2dff9eaf531a035cf704e27918fa7e4364a89d54eeae8af42701c759ba68cd5e7f49c9cf5bb690e8768725f11e63fc7b848f0f2e3de0f',2,0),(7,'mubeenmuzaffar123@gmail.com','scrypt:32768:8:1$ZhqrixLR5MGq8CS2$163df37b57801281972e50959c569da0d91ce77390944d9c2e81729f9a8feab0e9eaa3502ff59bdc825898746268da597de329eeebc9049ff365302bcfb74634',2,0),(8,'saleemkhurram420@gmail.com','scrypt:32768:8:1$skIzf7LpmeXDV7We$46816137a770b3c6ca5f90f7a3c5e03d772807aada70e450473f15803ebf2c5793b04ca86e78101e5da1272c80919b4e8a49d2540aabc7bd51e84d68b91e5e70',3,0),(9,'hariscentral123@gmail.com','scrypt:32768:8:1$R3WyGmnp0WVq4Yr6$3f666a241ec267a81464d1b8ba5efc3937e99b14d0970339055853ed23fb6c024978199950cd6c93e3d97d00d8999db3d286b43a1bf47b30c66cc8f09b55471e',2,0),(10,'aiman123@gmail.com','scrypt:32768:8:1$PJ1jGH07LQQy1Udh$4e70a5911417ae9ff1600f6f983cdff21a871c43e3d1cc08a059f4f27360e1b380759343ede2194a2fc51b84e016a8b8d652241cc2716e3eb09cafff0191456a',2,0),(11,'asimcentral123@gmail.com','scrypt:32768:8:1$MBwastRJTqbfXmQh$ac8da53d58f6220339a71e69df1702b582f0555df9a026bdc1c48880fc280ee6f76b67adf2171bbd71941392d70e9a73dfc29d7c84370a86254c9c0321c60780',1,0),(13,'alicentral123@gmal.com','scrypt:32768:8:1$77fUepREXyaiaeNg$2bc7dd4044eaea25c2d2cc37032fa6d132f07f514d0fcae77e69db7d05a6600bfa2702c174b6396ccf790761ed0bcd0b78355ad087694c7bb0527270275d8992',1,0),(14,'bashir123@gmail.com','scrypt:32768:8:1$IQjPszk5IyxicfEQ$57ec53dbbf405f881f2bfda1422a9cc11f5df4fcae9cea10a3971e88abe7e410f625536e523fc4e8579e49bfeff5314645a10a16b1ee6d48cfa88be27d03d3ce',1,0),(15,'newstudent@gmail.com','scrypt:32768:8:1$t1ZpuexMy2VJZasa$abe1b7915e8dbc3483a747fdab5874b0359970788c0ec9315639df56247d51d0443028ec43224995ccc9f4fd6f8bfcbf3087aeca1e2e41315ae0eb6d733f199b',2,0),(16,'model@gmail.com','scrypt:32768:8:1$Jwac0CdYZADbDD8n$e504184fd726b1ff6154ea08bf54802e766cf7a52de6b929039f49d60f659bf234fb855b17f01dca25b71d8ba4cbfb15bdb9b5dc650ca9fa5bcc3b4def7afbe0',2,0),(17,'modal@gmail.com','scrypt:32768:8:1$fUbd5VadA7Yxwx4x$03db4ff565b8ca609d883aa9599cc9c0e41e27fc386cdaef3840fb3d0f3753c051e0237c6fef99c152b1663b5c89ded726d7f6d8f51eb3616024f2a6ab9da818',2,0),(18,'charlie123@gmail.com','scrypt:32768:8:1$PlvXsXHYOnsF8U4R$b8c4aacf90cff686e78b4b726e7eb7b790608004e394e0d32df14a1fc52a435669b7d8cf38ec43bdaf64b822621f69388df7e83be5bd3f4111348e5e7dce60af',1,0),(19,'maintest123@gmail.com','scrypt:32768:8:1$22ssNJOhIJ480XsM$6dfd8b7be10e7b65123f73a9769693869973853c303a0ddcb6510c2b9c03d4f73ee08f2096713187c38f0bd2529bb782e37027312f8f380f48042b9348f02dc2',2,0),(20,'maintest1234@gmail.com','scrypt:32768:8:1$wXTzyQri3VwOMmUS$b1ebd1b2df9c74ffd1360c2ca58545628d7a5a39c32f95d15bffcbcddc1a190ed4899b070bc307b8f58253b81276d3230eee0ada6e144963a806b70e460c27bd',1,0),(21,'maintest12345@gmail.com','scrypt:32768:8:1$dvrzfSqeoXNAIapF$914a4ea67abdbaff4e2bf10e242fc389835ba20498ccc9885d2be0d0471c8d5f6ed3f72992d1874407168996a6035383ca35ff7e774c9776d8b01204bc6c4335',1,0),(22,'mainfastapi123@gmail.com','scrypt:32768:8:1$aHqzrdhUmqyi7i7R$c5176def61f470d59251f681a2b159bceb3d3b7699ab353ab779d783ea9240b6024c25f35712163f36462d8c935444093b3f0d1543b060fae71ba4ea65c24b9e',1,0),(23,'checkmain123@gmail.com','scrypt:32768:8:1$nCD7F6c2aXZBoSmZ$0750f4aaf49cdfc87a3c1b8a411ed7ec86882823d190a545b506309e9e6353476a60041c1c2652ffc2db66c26ca8eba60537e2fa69bd56f58ac4f1546fcc6ac1',2,0),(24,'checkmain1234@gmail.com','scrypt:32768:8:1$My7suN14qRWpxRo7$6289f2e31b25e16454feb26472ca2fc0fee120edd6c18a60c91f461df33a29145b928d98abccdbb089159a1e789737f9a283da10cb1f1308be386c73e9e73e1f',1,0),(25,'checkmain12345@gmail.com','scrypt:32768:8:1$2ndtPEnmeKgMxWsk$e1c8de737699def8d98e84cd0495d0531bad5840cf93c61f27210d3f3ae8079f4695181927db03a43fe3cfe8dbbef96247c7ed09fa4678b3d53b9f2fdb0d45a4',3,0),(26,'fastapistudent@gmail.com','scrypt:32768:8:1$1pBC7KuajyI1VtmP$a178dce840a38c8ef14c80d1768ffc0f8840b3a4c90a78a4b6054ce11a3deb1a897b7f5de9296c2fb7a9d1f9d824968338487ffa8fbd201035c48886e731038b',2,0),(27,'fasttesttchr@gmail.com','scrypt:32768:8:1$8oJcYpVU27ZCDZrn$7b288dcd8fd750c1396d0756e423e73ff4f7fc95f09fe86a4a78b7308bc93e784440b4fe825d872d645ebe4ff905e1cc2c9675e3ec709bde5698c6cef95036e7',1,0),(28,'sendemail123@gmail.com','scrypt:32768:8:1$QxvyrzpG2nbsK4EB$d76a26a1b1fc19c41ac65f4c91387f5e3f961eed619ff93097026625aa3bb9a8a8b9938d90f13811c7cbc7939f2ce9eee49940dac26f4a771b803855daf8b2af',2,0),(29,'ormcentral@gmail.com','scrypt:32768:8:1$zqjXe4bxHzsaqsg7$008d3d7d64572b8f2b3287da16c06123a2d6d49907555ce80b1c1da6372a9243d102ec73fe381ce3d2d21d38fb4e795c49c783ac0f3af3ecf2f35d08303b8fb9',2,0),(30,'ormteacher123@gmail.com','scrypt:32768:8:1$qXcyU9xNGeeTwi4S$55be9d06e1f0d353f1f47a6e768cc46a383179a3a4bba7d9b981e3c97fea5fc738e59a04b049f76d90e74fbad0dd51f4f12f55cf5964e831a5e71b4183e3f853',1,0);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users_role`
--

DROP TABLE IF EXISTS `users_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users_role` (
  `role_id` int NOT NULL AUTO_INCREMENT,
  `role_type` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`role_id`),
  UNIQUE KEY `role_type` (`role_type`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users_role`
--

LOCK TABLES `users_role` WRITE;
/*!40000 ALTER TABLE `users_role` DISABLE KEYS */;
INSERT INTO `users_role` VALUES (1,'teacher',0),(2,'student',0),(3,'admin',0);
/*!40000 ALTER TABLE `users_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_my_attendance`
--

DROP TABLE IF EXISTS `v_my_attendance`;
/*!50001 DROP VIEW IF EXISTS `v_my_attendance`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_my_attendance` AS SELECT 
 1 AS `course_name`,
 1 AS `total_lectures`,
 1 AS `attended`,
 1 AS `absent`,
 1 AS `percentage`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_my_complaints`
--

DROP TABLE IF EXISTS `v_my_complaints`;
/*!50001 DROP VIEW IF EXISTS `v_my_complaints`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_my_complaints` AS SELECT 
 1 AS `title`,
 1 AS `status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_my_courses`
--

DROP TABLE IF EXISTS `v_my_courses`;
/*!50001 DROP VIEW IF EXISTS `v_my_courses`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_my_courses` AS SELECT 
 1 AS `course_name`,
 1 AS `teacher_name`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_my_exams`
--

DROP TABLE IF EXISTS `v_my_exams`;
/*!50001 DROP VIEW IF EXISTS `v_my_exams`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_my_exams` AS SELECT 
 1 AS `exam_category`,
 1 AS `exam_date`,
 1 AS `exam_semester`,
 1 AS `start_time`,
 1 AS `end_time`,
 1 AS `location`,
 1 AS `mode`,
 1 AS `status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_my_fees`
--

DROP TABLE IF EXISTS `v_my_fees`;
/*!50001 DROP VIEW IF EXISTS `v_my_fees`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_my_fees` AS SELECT 
 1 AS `fee_month`,
 1 AS `fee_amount`,
 1 AS `fee_status`,
 1 AS `voucher_uploaded`,
 1 AS `last_update`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_my_fyp`
--

DROP TABLE IF EXISTS `v_my_fyp`;
/*!50001 DROP VIEW IF EXISTS `v_my_fyp`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_my_fyp` AS SELECT 
 1 AS `project_title`,
 1 AS `status`,
 1 AS `progress`,
 1 AS `supervisor`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_my_notifications`
--

DROP TABLE IF EXISTS `v_my_notifications`;
/*!50001 DROP VIEW IF EXISTS `v_my_notifications`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_my_notifications` AS SELECT 
 1 AS `title`,
 1 AS `description`,
 1 AS `status`,
 1 AS `created_at`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_my_profile`
--

DROP TABLE IF EXISTS `v_my_profile`;
/*!50001 DROP VIEW IF EXISTS `v_my_profile`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_my_profile` AS SELECT 
 1 AS `first_name`,
 1 AS `last_name`,
 1 AS `email`,
 1 AS `contact`,
 1 AS `current_semester`,
 1 AS `admission_session`,
 1 AS `admission_date`,
 1 AS `last_qualification`,
 1 AS `program_name`,
 1 AS `program_coordinator`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_my_requests`
--

DROP TABLE IF EXISTS `v_my_requests`;
/*!50001 DROP VIEW IF EXISTS `v_my_requests`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_my_requests` AS SELECT 
 1 AS `request_type`,
 1 AS `detail`,
 1 AS `status`,
 1 AS `request_date`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_my_result_marks`
--

DROP TABLE IF EXISTS `v_my_result_marks`;
/*!50001 DROP VIEW IF EXISTS `v_my_result_marks`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_my_result_marks` AS SELECT 
 1 AS `semester`,
 1 AS `course_name`,
 1 AS `total_marks`,
 1 AS `grade`,
 1 AS `subject_gpa`,
 1 AS `status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_my_results`
--

DROP TABLE IF EXISTS `v_my_results`;
/*!50001 DROP VIEW IF EXISTS `v_my_results`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_my_results` AS SELECT 
 1 AS `semester`,
 1 AS `overall_gpa`,
 1 AS `result_status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_my_schedule`
--

DROP TABLE IF EXISTS `v_my_schedule`;
/*!50001 DROP VIEW IF EXISTS `v_my_schedule`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_my_schedule` AS SELECT 
 1 AS `day_of_week`,
 1 AS `course_name`,
 1 AS `section_name`,
 1 AS `start_time`,
 1 AS `end_time`,
 1 AS `location`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_my_submissions`
--

DROP TABLE IF EXISTS `v_my_submissions`;
/*!50001 DROP VIEW IF EXISTS `v_my_submissions`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_my_submissions` AS SELECT 
 1 AS `course_name`,
 1 AS `submission_type`,
 1 AS `submission_status`,
 1 AS `marks`,
 1 AS `total_marks`,
 1 AS `upload_date`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_t_attendance_log`
--

DROP TABLE IF EXISTS `v_t_attendance_log`;
/*!50001 DROP VIEW IF EXISTS `v_t_attendance_log`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_t_attendance_log` AS SELECT 
 1 AS `course_name`,
 1 AS `attendance_date`,
 1 AS `day_of_week`,
 1 AS `total_students`,
 1 AS `total_present`,
 1 AS `total_absent`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_t_complaints`
--

DROP TABLE IF EXISTS `v_t_complaints`;
/*!50001 DROP VIEW IF EXISTS `v_t_complaints`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_t_complaints` AS SELECT 
 1 AS `title`,
 1 AS `status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_t_courses`
--

DROP TABLE IF EXISTS `v_t_courses`;
/*!50001 DROP VIEW IF EXISTS `v_t_courses`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_t_courses` AS SELECT 
 1 AS `course_name`,
 1 AS `program_name`,
 1 AS `credit_hours`,
 1 AS `no_of_lectures`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_t_fyp`
--

DROP TABLE IF EXISTS `v_t_fyp`;
/*!50001 DROP VIEW IF EXISTS `v_t_fyp`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_t_fyp` AS SELECT 
 1 AS `student_name`,
 1 AS `project_title`,
 1 AS `status`,
 1 AS `progress`,
 1 AS `created_at`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_t_notifications`
--

DROP TABLE IF EXISTS `v_t_notifications`;
/*!50001 DROP VIEW IF EXISTS `v_t_notifications`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_t_notifications` AS SELECT 
 1 AS `title`,
 1 AS `description`,
 1 AS `status`,
 1 AS `created_at`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_t_profile`
--

DROP TABLE IF EXISTS `v_t_profile`;
/*!50001 DROP VIEW IF EXISTS `v_t_profile`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_t_profile` AS SELECT 
 1 AS `teacher_id`,
 1 AS `first_name`,
 1 AS `last_name`,
 1 AS `email`,
 1 AS `contact`,
 1 AS `qualification`,
 1 AS `joining_date`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_t_salary`
--

DROP TABLE IF EXISTS `v_t_salary`;
/*!50001 DROP VIEW IF EXISTS `v_t_salary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_t_salary` AS SELECT 
 1 AS `month`,
 1 AS `year`,
 1 AS `basic_salary`,
 1 AS `bonus`,
 1 AS `deductions`,
 1 AS `net_salary`,
 1 AS `status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_t_schedule`
--

DROP TABLE IF EXISTS `v_t_schedule`;
/*!50001 DROP VIEW IF EXISTS `v_t_schedule`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_t_schedule` AS SELECT 
 1 AS `day_of_week`,
 1 AS `course_name`,
 1 AS `section_name`,
 1 AS `start_time`,
 1 AS `end_time`,
 1 AS `location`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_t_student_attendance`
--

DROP TABLE IF EXISTS `v_t_student_attendance`;
/*!50001 DROP VIEW IF EXISTS `v_t_student_attendance`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_t_student_attendance` AS SELECT 
 1 AS `course_name`,
 1 AS `first_name`,
 1 AS `last_name`,
 1 AS `total_lectures`,
 1 AS `attended`,
 1 AS `absent`,
 1 AS `percentage`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_t_students`
--

DROP TABLE IF EXISTS `v_t_students`;
/*!50001 DROP VIEW IF EXISTS `v_t_students`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_t_students` AS SELECT 
 1 AS `course_name`,
 1 AS `section_name`,
 1 AS `first_name`,
 1 AS `last_name`,
 1 AS `current_semester`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'lms'
--
/*!50003 DROP FUNCTION IF EXISTS `my_student_id` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `my_student_id`() RETURNS int
    NO SQL
    DETERMINISTIC
RETURN @current_student_id ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `my_teacher_id` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `my_teacher_id`() RETURNS int
    NO SQL
    DETERMINISTIC
RETURN @current_teacher_id ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP FUNCTION IF EXISTS `my_user_id` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `my_user_id`() RETURNS int
    NO SQL
    DETERMINISTIC
RETURN @current_user_id ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `v_my_attendance`
--

/*!50001 DROP VIEW IF EXISTS `v_my_attendance`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_my_attendance` AS select `c`.`course_name` AS `course_name`,count(`a`.`attendance_id`) AS `total_lectures`,cast(coalesce(sum((`a`.`attendance_status` = 'Present')),0) as signed) AS `attended`,cast((count(`a`.`attendance_id`) - coalesce(sum((`a`.`attendance_status` = 'Present')),0)) as signed) AS `absent`,round(((100 * coalesce(sum((`a`.`attendance_status` = 'Present')),0)) / nullif(count(`a`.`attendance_id`),0)),1) AS `percentage` from ((`student_course` `sc` join `courses` `c` on(((`c`.`course_id` = `sc`.`course_id`) and (`c`.`is_deleted` = 0)))) left join `attendance` `a` on(((`a`.`student_course_id` = `sc`.`student_course_id`) and (`a`.`is_deleted` = 0)))) where ((`sc`.`student_id` = `my_student_id`()) and (`sc`.`is_deleted` = 0)) group by `sc`.`student_course_id`,`c`.`course_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_my_complaints`
--

/*!50001 DROP VIEW IF EXISTS `v_my_complaints`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_my_complaints` AS select `complaint_suggestion`.`title` AS `title`,`complaint_suggestion`.`is_status` AS `status` from `complaint_suggestion` where ((`complaint_suggestion`.`user_id` = `my_user_id`()) and (`complaint_suggestion`.`is_deleted` = 0)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_my_courses`
--

/*!50001 DROP VIEW IF EXISTS `v_my_courses`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_my_courses` AS select `c`.`course_name` AS `course_name`,concat(`t`.`first_name`,' ',`t`.`last_name`) AS `teacher_name` from (((`student_course` `sc` join `courses` `c` on(((`c`.`course_id` = `sc`.`course_id`) and (`c`.`is_deleted` = 0)))) left join `teacher_course` `tc` on(((`tc`.`course_id` = `c`.`course_id`) and (`tc`.`is_deleted` = 0)))) left join `teachers` `t` on(((`t`.`teacher_id` = `tc`.`teacher_id`) and (`t`.`is_deleted` = 0)))) where ((`sc`.`student_id` = `my_student_id`()) and (`sc`.`is_deleted` = 0)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_my_exams`
--

/*!50001 DROP VIEW IF EXISTS `v_my_exams`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_my_exams` AS select `e`.`exam_category` AS `exam_category`,`e`.`exam_date` AS `exam_date`,`e`.`exam_semester` AS `exam_semester`,`e`.`start_time` AS `start_time`,`e`.`end_time` AS `end_time`,`e`.`location` AS `location`,`e`.`mode` AS `mode`,`e`.`status` AS `status` from (`exams` `e` join `students` `s` on((`s`.`program_id` = `e`.`program_id`))) where ((`s`.`student_id` = `my_student_id`()) and (`s`.`is_deleted` = 0) and (`e`.`is_deleted` = 0)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_my_fees`
--

/*!50001 DROP VIEW IF EXISTS `v_my_fees`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_my_fees` AS select `student_fees`.`fee_month` AS `fee_month`,`student_fees`.`fee_amount` AS `fee_amount`,`student_fees`.`fee_status` AS `fee_status`,((`student_fees`.`voucher_front_pic` is not null) and (`student_fees`.`voucher_front_pic` <> '')) AS `voucher_uploaded`,`student_fees`.`update_date` AS `last_update` from `student_fees` where ((`student_fees`.`student_id` = `my_student_id`()) and (`student_fees`.`is_deleted` = 0)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_my_fyp`
--

/*!50001 DROP VIEW IF EXISTS `v_my_fyp`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_my_fyp` AS select `f`.`project_title` AS `project_title`,`f`.`status` AS `status`,`f`.`progress` AS `progress`,concat(`t`.`first_name`,' ',`t`.`last_name`) AS `supervisor` from (`fyp_groups` `f` left join `teachers` `t` on((`t`.`teacher_id` = `f`.`teacher_id`))) where ((`f`.`student_id` = `my_student_id`()) and (`f`.`is_deleted` = 0)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_my_notifications`
--

/*!50001 DROP VIEW IF EXISTS `v_my_notifications`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_my_notifications` AS select `notifications`.`title` AS `title`,`notifications`.`description` AS `description`,`notifications`.`status` AS `status`,`notifications`.`created_at` AS `created_at` from `notifications` where ((`notifications`.`receiver_role` = 'student') and (`notifications`.`is_deleted` = 0) and ((`notifications`.`receiver_id` = `my_user_id`()) or (`notifications`.`receiver_id` is null))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_my_profile`
--

/*!50001 DROP VIEW IF EXISTS `v_my_profile`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_my_profile` AS select `s`.`first_name` AS `first_name`,`s`.`last_name` AS `last_name`,`s`.`email` AS `email`,`s`.`contact` AS `contact`,`s`.`current_semester` AS `current_semester`,`s`.`admission_session` AS `admission_session`,`s`.`admission_date` AS `admission_date`,`s`.`last_qualification` AS `last_qualification`,`p`.`program_name` AS `program_name`,`p`.`program_coordinator` AS `program_coordinator` from (`students` `s` join `programs` `p` on(((`p`.`program_id` = `s`.`program_id`) and (`p`.`is_deleted` = 0)))) where ((`s`.`student_id` = `my_student_id`()) and (`s`.`is_deleted` = 0)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_my_requests`
--

/*!50001 DROP VIEW IF EXISTS `v_my_requests`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_my_requests` AS select (convert('semester_freeze' using utf8mb4) collate utf8mb4_general_ci) AS `request_type`,(convert(cast(`f`.`semester` as char charset utf8mb4) using utf8mb4) collate utf8mb4_general_ci) AS `detail`,(convert(`f`.`status` using utf8mb4) collate utf8mb4_general_ci) AS `status`,`f`.`applied_date` AS `request_date` from `semester_freeze_students` `f` where ((`f`.`student_id` = `my_student_id`()) and (`f`.`is_deleted` = 0)) union all select (convert('improvement' using utf8mb4) collate utf8mb4_general_ci) AS `CONVERT('improvement' USING utf8mb4) COLLATE utf8mb4_general_ci`,(convert(`c`.`course_name` using utf8mb4) collate utf8mb4_general_ci) AS `CONVERT(c.course_name USING utf8mb4) COLLATE utf8mb4_general_ci`,(convert(`si`.`status` using utf8mb4) collate utf8mb4_general_ci) AS `CONVERT(si.status USING utf8mb4) COLLATE utf8mb4_general_ci`,NULL AS `NULL` from (`student_improvement` `si` join `courses` `c` on((`c`.`course_id` = `si`.`course_id`))) where ((`si`.`student_id` = `my_student_id`()) and (`si`.`is_deleted` = 0)) union all select (convert('retake' using utf8mb4) collate utf8mb4_general_ci) AS `CONVERT('retake' USING utf8mb4) COLLATE utf8mb4_general_ci`,(convert(`c`.`course_name` using utf8mb4) collate utf8mb4_general_ci) AS `CONVERT(c.course_name USING utf8mb4) COLLATE utf8mb4_general_ci`,(convert(`sf`.`status` using utf8mb4) collate utf8mb4_general_ci) AS `CONVERT(sf.status USING utf8mb4) COLLATE utf8mb4_general_ci`,NULL AS `NULL` from (`student_fail_subjects` `sf` join `courses` `c` on((`c`.`course_id` = `sf`.`course_id`))) where ((`sf`.`student_id` = `my_student_id`()) and (`sf`.`is_deleted` = 0)) union all select (convert('summer_registration' using utf8mb4) collate utf8mb4_general_ci) AS `Name_exp_13`,(convert(`c`.`course_name` using utf8mb4) collate utf8mb4_general_ci) AS `CONVERT(c.course_name USING utf8mb4) COLLATE utf8mb4_general_ci`,(convert('registered' using utf8mb4) collate utf8mb4_general_ci) AS `CONVERT('registered' USING utf8mb4) COLLATE utf8mb4_general_ci`,NULL AS `NULL` from (`summer_registration` `sr` join `courses` `c` on((`c`.`course_id` = `sr`.`course_id`))) where ((`sr`.`student_id` = `my_student_id`()) and (`sr`.`is_deleted` = 0)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_my_result_marks`
--

/*!50001 DROP VIEW IF EXISTS `v_my_result_marks`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_my_result_marks` AS select `sr`.`student_semester` AS `semester`,`c`.`course_name` AS `course_name`,`srm`.`total_marks` AS `total_marks`,`srm`.`student_grade` AS `grade`,`srm`.`subject_gpa` AS `subject_gpa`,`srm`.`status` AS `status` from (((`student_results` `sr` join `student_result_marks` `srm` on(((`srm`.`student_result_id` = `sr`.`student_result_id`) and (`srm`.`is_deleted` = 0)))) join `student_course` `sc` on((`sc`.`student_course_id` = `srm`.`student_course_id`))) join `courses` `c` on((`c`.`course_id` = `sc`.`course_id`))) where ((`sr`.`student_id` = `my_student_id`()) and (`sr`.`is_deleted` = 0)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_my_results`
--

/*!50001 DROP VIEW IF EXISTS `v_my_results`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_my_results` AS select `student_results`.`student_semester` AS `semester`,`student_results`.`overall_gpa` AS `overall_gpa`,`student_results`.`result_status` AS `result_status` from `student_results` where ((`student_results`.`student_id` = `my_student_id`()) and (`student_results`.`is_deleted` = 0)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_my_schedule`
--

/*!50001 DROP VIEW IF EXISTS `v_my_schedule`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_my_schedule` AS select distinct `cs`.`day_of_week` AS `day_of_week`,`c`.`course_name` AS `course_name`,`se`.`section_name` AS `section_name`,`cs`.`start_time` AS `start_time`,`cs`.`end_time` AS `end_time`,`cs`.`location` AS `location` from ((((`student_section` `ss` join `sections` `se` on(((`se`.`section_id` = `ss`.`section_id`) and (`se`.`is_deleted` = 0)))) join `course_schedule` `cs` on(((`cs`.`section_id` = `se`.`section_id`) and (`cs`.`is_deleted` = 0)))) join `courses` `c` on(((`c`.`course_id` = `cs`.`course_id`) and (`c`.`is_deleted` = 0)))) join `student_course` `sc` on(((`sc`.`student_id` = `ss`.`student_id`) and (`sc`.`course_id` = `cs`.`course_id`) and (`sc`.`is_deleted` = 0)))) where ((`ss`.`student_id` = `my_student_id`()) and (`ss`.`is_deleted` = 0)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_my_submissions`
--

/*!50001 DROP VIEW IF EXISTS `v_my_submissions`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_my_submissions` AS select `c`.`course_name` AS `course_name`,`s`.`submission_type` AS `submission_type`,`s`.`submission_status` AS `submission_status`,`s`.`marks` AS `marks`,`s`.`total_marks` AS `total_marks`,`s`.`upload_date` AS `upload_date` from (`student_submissions` `s` join `courses` `c` on(((`c`.`course_id` = `s`.`course_id`) and (`c`.`is_deleted` = 0)))) where ((`s`.`student_id` = `my_student_id`()) and (`s`.`is_deleted` = 0)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_t_attendance_log`
--

/*!50001 DROP VIEW IF EXISTS `v_t_attendance_log`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_t_attendance_log` AS select `c`.`course_name` AS `course_name`,`l`.`attendance_date` AS `attendance_date`,`cs`.`day_of_week` AS `day_of_week`,`l`.`total_students` AS `total_students`,`l`.`total_present` AS `total_present`,`l`.`total_absent` AS `total_absent` from ((`course_attendance_log` `l` join `courses` `c` on((`c`.`course_id` = `l`.`course_id`))) join `course_schedule` `cs` on((`cs`.`course_schedule_id` = `l`.`course_schedule_id`))) where ((`l`.`teacher_id` = `my_teacher_id`()) and (`l`.`is_deleted` = 0)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_t_complaints`
--

/*!50001 DROP VIEW IF EXISTS `v_t_complaints`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_t_complaints` AS select `complaint_suggestion`.`title` AS `title`,`complaint_suggestion`.`is_status` AS `status` from `complaint_suggestion` where ((`complaint_suggestion`.`user_id` = `my_user_id`()) and (`complaint_suggestion`.`is_deleted` = 0)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_t_courses`
--

/*!50001 DROP VIEW IF EXISTS `v_t_courses`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_t_courses` AS select `c`.`course_name` AS `course_name`,`p`.`program_name` AS `program_name`,`c`.`credit_hours` AS `credit_hours`,`c`.`no_of_lectures` AS `no_of_lectures` from ((`teacher_course` `tc` join `courses` `c` on(((`c`.`course_id` = `tc`.`course_id`) and (`c`.`is_deleted` = 0)))) join `programs` `p` on(((`p`.`program_id` = `c`.`program_id`) and (`p`.`is_deleted` = 0)))) where ((`tc`.`teacher_id` = `my_teacher_id`()) and (`tc`.`is_deleted` = 0)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_t_fyp`
--

/*!50001 DROP VIEW IF EXISTS `v_t_fyp`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_t_fyp` AS select concat(`s`.`first_name`,' ',`s`.`last_name`) AS `student_name`,`f`.`project_title` AS `project_title`,`f`.`status` AS `status`,`f`.`progress` AS `progress`,`f`.`created_at` AS `created_at` from (`fyp_groups` `f` join `students` `s` on(((`s`.`student_id` = `f`.`student_id`) and (`s`.`is_deleted` = 0)))) where ((`f`.`teacher_id` = `my_teacher_id`()) and (`f`.`is_deleted` = 0)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_t_notifications`
--

/*!50001 DROP VIEW IF EXISTS `v_t_notifications`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_t_notifications` AS select `notifications`.`title` AS `title`,`notifications`.`description` AS `description`,`notifications`.`status` AS `status`,`notifications`.`created_at` AS `created_at` from `notifications` where ((`notifications`.`receiver_role` = 'teacher') and (`notifications`.`is_deleted` = 0) and ((`notifications`.`receiver_id` = `my_user_id`()) or (`notifications`.`receiver_id` is null))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_t_profile`
--

/*!50001 DROP VIEW IF EXISTS `v_t_profile`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_t_profile` AS select `t`.`teacher_id` AS `teacher_id`,`t`.`first_name` AS `first_name`,`t`.`last_name` AS `last_name`,`t`.`email` AS `email`,`t`.`contact_num` AS `contact`,`t`.`qualification` AS `qualification`,`t`.`joining_date` AS `joining_date` from `teachers` `t` where ((`t`.`teacher_id` = `my_teacher_id`()) and (`t`.`is_deleted` = 0)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_t_salary`
--

/*!50001 DROP VIEW IF EXISTS `v_t_salary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_t_salary` AS select `teacher_salary`.`month` AS `month`,`teacher_salary`.`year` AS `year`,`teacher_salary`.`basic_salary` AS `basic_salary`,`teacher_salary`.`bonus` AS `bonus`,`teacher_salary`.`deductions` AS `deductions`,((`teacher_salary`.`basic_salary` + coalesce(`teacher_salary`.`bonus`,0)) - coalesce(`teacher_salary`.`deductions`,0)) AS `net_salary`,`teacher_salary`.`status` AS `status` from `teacher_salary` where ((`teacher_salary`.`teacher_id` = `my_teacher_id`()) and (`teacher_salary`.`is_deleted` = 0)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_t_schedule`
--

/*!50001 DROP VIEW IF EXISTS `v_t_schedule`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_t_schedule` AS select distinct `cs`.`day_of_week` AS `day_of_week`,`c`.`course_name` AS `course_name`,`se`.`section_name` AS `section_name`,`cs`.`start_time` AS `start_time`,`cs`.`end_time` AS `end_time`,`cs`.`location` AS `location` from (((`teacher_course` `tc` join `courses` `c` on(((`c`.`course_id` = `tc`.`course_id`) and (`c`.`is_deleted` = 0)))) join `course_schedule` `cs` on(((`cs`.`course_id` = `c`.`course_id`) and (`cs`.`is_deleted` = 0)))) join `sections` `se` on(((`se`.`section_id` = `cs`.`section_id`) and (`se`.`is_deleted` = 0)))) where ((`tc`.`teacher_id` = `my_teacher_id`()) and (`tc`.`is_deleted` = 0)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_t_student_attendance`
--

/*!50001 DROP VIEW IF EXISTS `v_t_student_attendance`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_t_student_attendance` AS select `c`.`course_name` AS `course_name`,`s`.`first_name` AS `first_name`,`s`.`last_name` AS `last_name`,count(`a`.`attendance_id`) AS `total_lectures`,cast(coalesce(sum((`a`.`attendance_status` = 'Present')),0) as signed) AS `attended`,cast((count(`a`.`attendance_id`) - coalesce(sum((`a`.`attendance_status` = 'Present')),0)) as signed) AS `absent`,round(((100 * coalesce(sum((`a`.`attendance_status` = 'Present')),0)) / nullif(count(`a`.`attendance_id`),0)),1) AS `percentage` from ((((`teacher_course` `tc` join `courses` `c` on(((`c`.`course_id` = `tc`.`course_id`) and (`c`.`is_deleted` = 0)))) join `student_course` `sc` on(((`sc`.`course_id` = `c`.`course_id`) and (`sc`.`is_deleted` = 0)))) join `students` `s` on(((`s`.`student_id` = `sc`.`student_id`) and (`s`.`is_deleted` = 0)))) left join `attendance` `a` on(((`a`.`student_course_id` = `sc`.`student_course_id`) and (`a`.`is_deleted` = 0)))) where ((`tc`.`teacher_id` = `my_teacher_id`()) and (`tc`.`is_deleted` = 0)) group by `sc`.`student_course_id`,`c`.`course_name`,`s`.`first_name`,`s`.`last_name` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_t_students`
--

/*!50001 DROP VIEW IF EXISTS `v_t_students`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_t_students` AS select distinct `c`.`course_name` AS `course_name`,`se`.`section_name` AS `section_name`,`s`.`first_name` AS `first_name`,`s`.`last_name` AS `last_name`,`s`.`current_semester` AS `current_semester` from (((((`teacher_course` `tc` join `courses` `c` on(((`c`.`course_id` = `tc`.`course_id`) and (`c`.`is_deleted` = 0)))) join `sections` `se` on(((`se`.`course_id` = `c`.`course_id`) and (`se`.`is_deleted` = 0)))) join `student_section` `ss` on(((`ss`.`section_id` = `se`.`section_id`) and (`ss`.`is_deleted` = 0)))) join `student_course` `sc` on(((`sc`.`student_id` = `ss`.`student_id`) and (`sc`.`course_id` = `c`.`course_id`) and (`sc`.`is_deleted` = 0)))) join `students` `s` on(((`s`.`student_id` = `ss`.`student_id`) and (`s`.`is_deleted` = 0)))) where ((`tc`.`teacher_id` = `my_teacher_id`()) and (`tc`.`is_deleted` = 0)) */;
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

-- Dump completed on 2026-12-07 19:41:53
