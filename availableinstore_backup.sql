/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.18-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: availableinstore
-- ------------------------------------------------------
-- Server version	10.11.18-MariaDB-ubu2204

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
-- Current Database: `availableinstore`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `availableinstore` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;

USE `availableinstore`;

--
-- Table structure for table `accounts_otptoken`
--

DROP TABLE IF EXISTS `accounts_otptoken`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts_otptoken` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `channel` varchar(20) NOT NULL,
  `purpose` varchar(20) NOT NULL,
  `destination` varchar(254) NOT NULL,
  `code_hash` varchar(255) NOT NULL,
  `expires_at` datetime(6) NOT NULL,
  `attempts` smallint(5) unsigned NOT NULL CHECK (`attempts` >= 0),
  `max_attempts` smallint(5) unsigned NOT NULL CHECK (`max_attempts` >= 0),
  `is_used` tinyint(1) NOT NULL,
  `consumed_at` datetime(6) DEFAULT NULL,
  `last_sent_at` datetime(6) DEFAULT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `otp_dest_chan_purpose_idx` (`destination`,`channel`,`purpose`),
  KEY `otp_expires_at_idx` (`expires_at`),
  KEY `accounts_otptoken_user_id_eb54279e_fk_accounts_user_id` (`user_id`),
  KEY `accounts_otptoken_destination_f06a02c2` (`destination`),
  CONSTRAINT `accounts_otptoken_user_id_eb54279e_fk_accounts_user_id` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts_otptoken`
--

LOCK TABLES `accounts_otptoken` WRITE;
/*!40000 ALTER TABLE `accounts_otptoken` DISABLE KEYS */;
/*!40000 ALTER TABLE `accounts_otptoken` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `accounts_user`
--

DROP TABLE IF EXISTS `accounts_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts_user` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  `username` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `role` varchar(20) NOT NULL,
  `phone_normalized` varchar(32) NOT NULL,
  `phone_verified` tinyint(1) NOT NULL,
  `phone_verified_at` datetime(6) DEFAULT NULL,
  `email_verified` tinyint(1) NOT NULL,
  `email_verified_at` datetime(6) DEFAULT NULL,
  `store_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`),
  KEY `accounts_user_store_id_7f45381d_fk_stores_store_id` (`store_id`),
  CONSTRAINT `accounts_user_store_id_7f45381d_fk_stores_store_id` FOREIGN KEY (`store_id`) REFERENCES `stores_store` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts_user`
--

LOCK TABLES `accounts_user` WRITE;
/*!40000 ALTER TABLE `accounts_user` DISABLE KEYS */;
INSERT INTO `accounts_user` VALUES
(1,'pbkdf2_sha256$1000000$ui6QgKcvOWcOuT8LT05BO3$u3GHdpAqoKNdzwQzgtrkP0AqVpBVv+8jmCXdH6CkTJo=',NULL,1,'','',1,1,'2026-06-21 09:10:13.367707','uttkarshkabde81@gmail.com','uttkarshkabde81@gmail.com','','ADMIN','',0,NULL,0,NULL,NULL);
/*!40000 ALTER TABLE `accounts_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `accounts_user_groups`
--

DROP TABLE IF EXISTS `accounts_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts_user_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `accounts_user_groups_user_id_group_id_59c0b32f_uniq` (`user_id`,`group_id`),
  KEY `accounts_user_groups_group_id_bd11a704_fk_auth_group_id` (`group_id`),
  CONSTRAINT `accounts_user_groups_group_id_bd11a704_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `accounts_user_groups_user_id_52b62117_fk_accounts_user_id` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts_user_groups`
--

LOCK TABLES `accounts_user_groups` WRITE;
/*!40000 ALTER TABLE `accounts_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `accounts_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `accounts_user_user_permissions`
--

DROP TABLE IF EXISTS `accounts_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts_user_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `accounts_user_user_permi_user_id_permission_id_2ab516c2_uniq` (`user_id`,`permission_id`),
  KEY `accounts_user_user_p_permission_id_113bb443_fk_auth_perm` (`permission_id`),
  CONSTRAINT `accounts_user_user_p_permission_id_113bb443_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `accounts_user_user_p_user_id_e4f0a161_fk_accounts_` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts_user_user_permissions`
--

LOCK TABLES `accounts_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `accounts_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `accounts_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=129 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES
(1,'Can add log entry',1,'add_logentry'),
(2,'Can change log entry',1,'change_logentry'),
(3,'Can delete log entry',1,'delete_logentry'),
(4,'Can view log entry',1,'view_logentry'),
(5,'Can add permission',2,'add_permission'),
(6,'Can change permission',2,'change_permission'),
(7,'Can delete permission',2,'delete_permission'),
(8,'Can view permission',2,'view_permission'),
(9,'Can add group',3,'add_group'),
(10,'Can change group',3,'change_group'),
(11,'Can delete group',3,'delete_group'),
(12,'Can view group',3,'view_group'),
(13,'Can add content type',4,'add_contenttype'),
(14,'Can change content type',4,'change_contenttype'),
(15,'Can delete content type',4,'delete_contenttype'),
(16,'Can view content type',4,'view_contenttype'),
(17,'Can add session',5,'add_session'),
(18,'Can change session',5,'change_session'),
(19,'Can delete session',5,'delete_session'),
(20,'Can view session',5,'view_session'),
(21,'Can add site',6,'add_site'),
(22,'Can change site',6,'change_site'),
(23,'Can delete site',6,'delete_site'),
(24,'Can view site',6,'view_site'),
(25,'Can add Token',7,'add_token'),
(26,'Can change Token',7,'change_token'),
(27,'Can delete Token',7,'delete_token'),
(28,'Can view Token',7,'view_token'),
(29,'Can add Token',8,'add_tokenproxy'),
(30,'Can change Token',8,'change_tokenproxy'),
(31,'Can delete Token',8,'delete_tokenproxy'),
(32,'Can view Token',8,'view_tokenproxy'),
(33,'Can add user',9,'add_user'),
(34,'Can change user',9,'change_user'),
(35,'Can delete user',9,'delete_user'),
(36,'Can view user',9,'view_user'),
(37,'Can add brand',10,'add_brand'),
(38,'Can change brand',10,'change_brand'),
(39,'Can delete brand',10,'delete_brand'),
(40,'Can view brand',10,'view_brand'),
(41,'Can add category',11,'add_category'),
(42,'Can change category',11,'change_category'),
(43,'Can delete category',11,'delete_category'),
(44,'Can view category',11,'view_category'),
(45,'Can add store',12,'add_store'),
(46,'Can change store',12,'change_store'),
(47,'Can delete store',12,'delete_store'),
(48,'Can view store',12,'view_store'),
(49,'Can add store brand',13,'add_storebrand'),
(50,'Can change store brand',13,'change_storebrand'),
(51,'Can delete store brand',13,'delete_storebrand'),
(52,'Can view store brand',13,'view_storebrand'),
(53,'Can add store category',14,'add_storecategory'),
(54,'Can change store category',14,'change_storecategory'),
(55,'Can delete store category',14,'delete_storecategory'),
(56,'Can view store category',14,'view_storecategory'),
(57,'Can add product query',15,'add_productquery'),
(58,'Can change product query',15,'change_productquery'),
(59,'Can delete product query',15,'delete_productquery'),
(60,'Can view product query',15,'view_productquery'),
(61,'Can add lead',16,'add_lead'),
(62,'Can change lead',16,'change_lead'),
(63,'Can delete lead',16,'delete_lead'),
(64,'Can view lead',16,'view_lead'),
(65,'Can add subscription plan',17,'add_subscriptionplan'),
(66,'Can change subscription plan',17,'change_subscriptionplan'),
(67,'Can delete subscription plan',17,'delete_subscriptionplan'),
(68,'Can view subscription plan',17,'view_subscriptionplan'),
(69,'Can add subscription',18,'add_subscription'),
(70,'Can change subscription',18,'change_subscription'),
(71,'Can delete subscription',18,'delete_subscription'),
(72,'Can view subscription',18,'view_subscription'),
(73,'Can add notification',19,'add_notification'),
(74,'Can change notification',19,'change_notification'),
(75,'Can delete notification',19,'delete_notification'),
(76,'Can view notification',19,'view_notification'),
(77,'Can add sub category',20,'add_subcategory'),
(78,'Can change sub category',20,'change_subcategory'),
(79,'Can delete sub category',20,'delete_subcategory'),
(80,'Can view sub category',20,'view_subcategory'),
(81,'Can add store sub category',21,'add_storesubcategory'),
(82,'Can change store sub category',21,'change_storesubcategory'),
(83,'Can delete store sub category',21,'delete_storesubcategory'),
(84,'Can view store sub category',21,'view_storesubcategory'),
(85,'Can add System setting',22,'add_systemsetting'),
(86,'Can change System setting',22,'change_systemsetting'),
(87,'Can delete System setting',22,'delete_systemsetting'),
(88,'Can view System setting',22,'view_systemsetting'),
(89,'Can add support ticket',23,'add_supportticket'),
(90,'Can change support ticket',23,'change_supportticket'),
(91,'Can delete support ticket',23,'delete_supportticket'),
(92,'Can view support ticket',23,'view_supportticket'),
(93,'Can add support message',24,'add_supportmessage'),
(94,'Can change support message',24,'change_supportmessage'),
(95,'Can delete support message',24,'delete_supportmessage'),
(96,'Can view support message',24,'view_supportmessage'),
(97,'Can add Portal stats',25,'add_portalstats'),
(98,'Can change Portal stats',25,'change_portalstats'),
(99,'Can delete Portal stats',25,'delete_portalstats'),
(100,'Can view Portal stats',25,'view_portalstats'),
(101,'Can add External store match',26,'add_externalstorematch'),
(102,'Can change External store match',26,'change_externalstorematch'),
(103,'Can delete External store match',26,'delete_externalstorematch'),
(104,'Can view External store match',26,'view_externalstorematch'),
(105,'Can add Visitor counter',27,'add_visitorcounter'),
(106,'Can change Visitor counter',27,'change_visitorcounter'),
(107,'Can delete Visitor counter',27,'delete_visitorcounter'),
(108,'Can view Visitor counter',27,'view_visitorcounter'),
(109,'Can add Integration health check',28,'add_integrationhealthcheck'),
(110,'Can change Integration health check',28,'change_integrationhealthcheck'),
(111,'Can delete Integration health check',28,'delete_integrationhealthcheck'),
(112,'Can view Integration health check',28,'view_integrationhealthcheck'),
(113,'Can add Search analytics event',29,'add_searchanalyticsevent'),
(114,'Can change Search analytics event',29,'change_searchanalyticsevent'),
(115,'Can delete Search analytics event',29,'delete_searchanalyticsevent'),
(116,'Can view Search analytics event',29,'view_searchanalyticsevent'),
(117,'Can add OTP token',30,'add_otptoken'),
(118,'Can change OTP token',30,'change_otptoken'),
(119,'Can delete OTP token',30,'delete_otptoken'),
(120,'Can view OTP token',30,'view_otptoken'),
(121,'Can add Message template',31,'add_messagetemplate'),
(122,'Can change Message template',31,'change_messagetemplate'),
(123,'Can delete Message template',31,'delete_messagetemplate'),
(124,'Can view Message template',31,'view_messagetemplate'),
(125,'Can add Lead report',32,'add_leadreport'),
(126,'Can change Lead report',32,'change_leadreport'),
(127,'Can delete Lead report',32,'delete_leadreport'),
(128,'Can view Lead report',32,'view_leadreport');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `billing_subscription`
--

DROP TABLE IF EXISTS `billing_subscription`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `billing_subscription` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `started_at` datetime(6) NOT NULL,
  `expires_at` datetime(6) NOT NULL,
  `leads_used_today` int(10) unsigned NOT NULL,
  `leads_used_total` int(10) unsigned NOT NULL,
  `active` tinyint(1) NOT NULL,
  `store_id` bigint(20) NOT NULL,
  `plan_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `billing_subscription_store_id_active_3502bbb8_uniq` (`store_id`,`active`),
  KEY `billing_subscription_plan_id_4e20d4ad_fk_billing_s` (`plan_id`),
  CONSTRAINT `billing_subscription_plan_id_4e20d4ad_fk_billing_s` FOREIGN KEY (`plan_id`) REFERENCES `billing_subscriptionplan` (`id`),
  CONSTRAINT `billing_subscription_store_id_fc4140ec_fk_stores_store_id` FOREIGN KEY (`store_id`) REFERENCES `stores_store` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `billing_subscription`
--

LOCK TABLES `billing_subscription` WRITE;
/*!40000 ALTER TABLE `billing_subscription` DISABLE KEYS */;
/*!40000 ALTER TABLE `billing_subscription` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `billing_subscriptionplan`
--

DROP TABLE IF EXISTS `billing_subscriptionplan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `billing_subscriptionplan` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `monthly_price` decimal(8,2) NOT NULL,
  `max_leads_per_day` int(10) unsigned NOT NULL,
  `max_leads_total` int(10) unsigned NOT NULL,
  `duration_months` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `billing_subscriptionplan`
--

LOCK TABLES `billing_subscriptionplan` WRITE;
/*!40000 ALTER TABLE `billing_subscriptionplan` DISABLE KEYS */;
INSERT INTO `billing_subscriptionplan` VALUES
(1,'2025-10-18 19:28:31.468728','2025-10-18 19:28:31.468751','gold',15000.00,25,500,1);
/*!40000 ALTER TABLE `billing_subscriptionplan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `configuration_integrationhealthcheck`
--

DROP TABLE IF EXISTS `configuration_integrationhealthcheck`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `configuration_integrationhealthcheck` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `service` varchar(32) NOT NULL,
  `last_status` varchar(20) NOT NULL,
  `last_detail` longtext NOT NULL,
  `last_tested_at` datetime(6) DEFAULT NULL,
  `last_payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`last_payload`)),
  PRIMARY KEY (`id`),
  UNIQUE KEY `service` (`service`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `configuration_integrationhealthcheck`
--

LOCK TABLES `configuration_integrationhealthcheck` WRITE;
/*!40000 ALTER TABLE `configuration_integrationhealthcheck` DISABLE KEYS */;
/*!40000 ALTER TABLE `configuration_integrationhealthcheck` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `configuration_systemsetting`
--

DROP TABLE IF EXISTS `configuration_systemsetting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `configuration_systemsetting` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `key` varchar(100) NOT NULL,
  `value` longtext NOT NULL,
  `description` longtext NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `key` (`key`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `configuration_systemsetting`
--

LOCK TABLES `configuration_systemsetting` WRITE;
/*!40000 ALTER TABLE `configuration_systemsetting` DISABLE KEYS */;
INSERT INTO `configuration_systemsetting` VALUES
(1,'2025-10-19 15:54:07.000000','2025-10-19 10:51:26.067817','OPENAI_API_KEY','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','openai api'),
(2,'2025-10-19 15:54:07.000000','2025-10-19 10:50:58.165593','GOOGLE_MAPS_API_KEY','AIzaSyDN0k9SOcmug4MG2X_TqNedX6WjMuGCgDk','Google api'),
(3,'2026-06-07 08:25:23.925129','2026-06-07 08:25:23.925159','SMS_ENABLED','1','Master switch for SMS OTP delivery.'),
(4,'2026-06-07 08:25:23.932126','2026-06-07 08:25:23.932147','SMS_API_URL','https://smsapi.edumarcsms.com/api/v1/sendsms','Edumarc/Combirds send-SMS endpoint.'),
(5,'2026-06-07 08:25:23.938820','2026-06-07 08:25:23.938849','SMS_API_KEY','4bd248d658fe4c3e864e1b2fcc130ab1','Edumarc apikey for the OTP SMS type.'),
(6,'2026-06-07 08:25:23.944766','2026-06-07 08:25:23.944792','SMS_SENDER_ID','BTPLDT','DLT-approved sender header.'),
(9,'2026-06-07 08:25:23.954930','2026-06-07 08:25:23.954949','EMAIL_ENABLED','1','Master switch for Email OTP delivery.'),
(10,'2026-06-07 08:25:23.958571','2026-06-07 08:25:23.958589','EMAIL_HOST','','SMTP host (e.g. smtp.gmail.com).'),
(11,'2026-06-07 08:25:23.961873','2026-06-07 08:25:23.961888','EMAIL_PORT','587','SMTP port.'),
(12,'2026-06-07 08:25:23.965094','2026-06-07 08:25:23.965113','EMAIL_HOST_USER','','SMTP username.'),
(13,'2026-06-07 08:25:23.967803','2026-06-07 08:25:23.967818','EMAIL_HOST_PASSWORD','','SMTP password / app password.'),
(14,'2026-06-07 08:25:23.971858','2026-06-07 08:25:23.971876','EMAIL_USE_TLS','1','Use STARTTLS (1/0).'),
(15,'2026-06-07 08:25:23.975238','2026-06-07 08:25:23.975257','EMAIL_FROM','','Default From address for OTP emails.'),
(18,'2026-06-07 08:25:23.984641','2026-06-07 08:25:23.984657','WHATSAPP_ENABLED','0','Master switch for WhatsApp OTP delivery (future).'),
(19,'2026-06-07 08:25:23.987118','2026-06-07 08:25:23.987134','WHATSAPP_API_URL','','WhatsApp provider endpoint.'),
(20,'2026-06-07 08:25:23.989309','2026-06-07 08:25:23.989324','WHATSAPP_API_KEY','','WhatsApp provider API key.'),
(21,'2026-06-07 08:25:23.991416','2026-06-07 08:25:23.991430','WHATSAPP_SENDER_ID','','WhatsApp sender / phone-number id.'),
(24,'2026-06-07 08:25:23.998635','2026-06-07 08:25:23.998650','OTP_LENGTH','6','Number of digits in the OTP.'),
(25,'2026-06-07 08:25:24.001236','2026-06-07 08:25:24.001250','OTP_EXPIRY_MINUTES','10','OTP validity window in minutes.'),
(26,'2026-06-07 08:25:24.004257','2026-06-07 08:25:24.004277','OTP_MAX_ATTEMPTS','5','Max wrong attempts before an OTP is locked.'),
(27,'2026-06-07 08:25:24.007086','2026-06-07 08:25:24.007105','OTP_RESEND_COOLDOWN_SECONDS','60','Minimum seconds between OTP resends.');
/*!40000 ALTER TABLE `configuration_systemsetting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `object_repr` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `action_flag` smallint(5) unsigned NOT NULL,
  `change_message` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_accounts_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_accounts_user_id` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES
(30,'accounts','otptoken'),
(9,'accounts','user'),
(1,'admin','logentry'),
(3,'auth','group'),
(2,'auth','permission'),
(7,'authtoken','token'),
(8,'authtoken','tokenproxy'),
(18,'billing','subscription'),
(17,'billing','subscriptionplan'),
(28,'configuration','integrationhealthcheck'),
(22,'configuration','systemsetting'),
(4,'contenttypes','contenttype'),
(16,'leads','lead'),
(32,'leads','leadreport'),
(31,'notifications','messagetemplate'),
(19,'notifications','notification'),
(25,'portal','portalstats'),
(29,'portal','searchanalyticsevent'),
(27,'portal','visitorcounter'),
(26,'queries','externalstorematch'),
(15,'queries','productquery'),
(5,'sessions','session'),
(6,'sites','site'),
(12,'stores','store'),
(13,'stores','storebrand'),
(14,'stores','storecategory'),
(21,'stores','storesubcategory'),
(24,'support','supportmessage'),
(23,'support','supportticket'),
(10,'taxonomy','brand'),
(11,'taxonomy','category'),
(20,'taxonomy','subcategory');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES
(1,'contenttypes','0001_initial','2025-10-11 20:18:56.508592'),
(2,'contenttypes','0002_remove_content_type_name','2025-10-11 20:18:56.608602'),
(3,'auth','0001_initial','2025-10-11 20:18:56.917121'),
(4,'auth','0002_alter_permission_name_max_length','2025-10-11 20:18:56.995106'),
(5,'auth','0003_alter_user_email_max_length','2025-10-11 20:18:57.003036'),
(6,'auth','0004_alter_user_username_opts','2025-10-11 20:18:57.009201'),
(7,'auth','0005_alter_user_last_login_null','2025-10-11 20:18:57.019050'),
(8,'auth','0006_require_contenttypes_0002','2025-10-11 20:18:57.025142'),
(9,'auth','0007_alter_validators_add_error_messages','2025-10-11 20:18:57.034586'),
(10,'auth','0008_alter_user_username_max_length','2025-10-11 20:18:57.040409'),
(11,'auth','0009_alter_user_last_name_max_length','2025-10-11 20:18:57.046799'),
(12,'auth','0010_alter_group_name_max_length','2025-10-11 20:18:57.072915'),
(13,'auth','0011_update_proxy_permissions','2025-10-11 20:18:57.082489'),
(14,'auth','0012_alter_user_first_name_max_length','2025-10-11 20:18:57.088574'),
(15,'accounts','0001_initial','2025-10-11 20:18:57.540095'),
(16,'admin','0001_initial','2025-10-11 20:18:57.735871'),
(17,'admin','0002_logentry_remove_auto_add','2025-10-11 20:18:57.748215'),
(18,'admin','0003_logentry_add_action_flag_choices','2025-10-11 20:18:57.760496'),
(23,'taxonomy','0001_initial','2025-10-11 20:18:58.053811'),
(24,'stores','0001_initial','2025-10-11 20:18:58.611964'),
(25,'billing','0001_initial','2025-10-11 20:18:58.832054'),
(26,'queries','0001_initial','2025-10-11 20:18:59.080252'),
(27,'leads','0001_initial','2025-10-11 20:18:59.310949'),
(28,'notifications','0001_initial','2025-10-11 20:18:59.408936'),
(29,'sessions','0001_initial','2025-10-11 20:18:59.480232'),
(30,'sites','0001_initial','2025-10-11 20:18:59.518487'),
(31,'sites','0002_alter_domain_unique','2025-10-11 20:18:59.555819'),
(32,'configuration','0001_initial','2025-10-12 08:17:32.113092'),
(33,'taxonomy','0002_subcategory','2025-10-12 08:17:32.333791'),
(34,'queries','0002_productquery_subcategory','2025-10-12 08:17:32.592301'),
(35,'stores','0002_storesubcategory_store_subcategories','2025-10-12 08:17:32.884963'),
(36,'support','0001_initial','2025-10-12 08:17:33.332223'),
(37,'queries','0003_alter_productquery_product_url','2025-10-13 12:26:09.216770'),
(38,'portal','0001_initial','2025-10-13 16:31:17.693909'),
(39,'queries','0004_alter_productquery_product_url','2025-10-19 16:22:23.689517'),
(40,'queries','0005_externalstorematch','2025-10-19 17:16:46.041068'),
(41,'stores','0003_store_shopact_id_alter_store_geo_city','2025-10-20 19:15:40.580692'),
(42,'portal','0002_visitorcounter','2025-11-04 07:55:43.090564'),
(43,'accounts','0002_user_phone_normalized','2025-12-04 04:29:33.925420'),
(44,'configuration','0002_integrationhealthcheck','2026-04-23 06:42:13.906923'),
(45,'leads','0002_lead_ready_for_pickup_today','2026-04-23 06:42:13.935586'),
(46,'portal','0003_searchanalyticsevent','2026-04-23 06:42:14.122655'),
(47,'portal','0004_alter_searchanalyticsevent_event_type','2026-04-23 06:42:14.137174'),
(48,'stores','0004_store_service_pincodes_store_service_radius_km','2026-04-23 06:42:14.200697'),
(49,'taxonomy','0003_brand_is_archived_category_is_archived_and_more','2026-04-23 06:42:14.300665'),
(50,'accounts','0003_otp','2026-06-07 08:24:39.684720'),
(51,'configuration','0003_healthcheck_sms_email','2026-06-07 08:24:39.692198'),
(52,'notifications','0002_notification_channel_sms','2026-06-07 08:24:39.709393'),
(53,'notifications','0003_messagetemplate','2026-06-07 09:18:12.956126'),
(54,'notifications','0004_seed_otp_templates','2026-06-07 09:18:12.995313'),
(55,'configuration','0004_drop_template_settings','2026-06-07 09:27:20.244173'),
(56,'stores','0005_store_logo','2026-06-07 11:00:12.255453'),
(57,'leads','0003_lead_convert_report','2026-06-07 11:38:59.754530'),
(58,'notifications','0005_seed_event_templates','2026-06-07 11:38:59.830010'),
(59,'leads','0004_lead_lifecycle','2026-06-20 17:39:47.701535'),
(60,'queries','0006_query_status_choices','2026-06-20 17:39:47.796054'),
(61,'stores','0006_store_email_owner_optional','2026-06-21 09:47:58.512652'),
(62,'accounts','0004_user_store','2026-06-21 09:47:58.611478');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_site`
--

DROP TABLE IF EXISTS `django_site`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_site` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `domain` varchar(100) NOT NULL,
  `name` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_site_domain_a2e37b91_uniq` (`domain`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_site`
--

LOCK TABLES `django_site` WRITE;
/*!40000 ALTER TABLE `django_site` DISABLE KEYS */;
INSERT INTO `django_site` VALUES
(1,'example.com','example.com');
/*!40000 ALTER TABLE `django_site` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `leads_lead`
--

DROP TABLE IF EXISTS `leads_lead`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `leads_lead` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `status` varchar(15) NOT NULL,
  `store_response` varchar(15) NOT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `notes` longtext NOT NULL,
  `responded_at` datetime(6) DEFAULT NULL,
  `product_query_id` bigint(20) NOT NULL,
  `store_id` bigint(20) NOT NULL,
  `ready_for_pickup_today` tinyint(1) NOT NULL,
  `customer_response` varchar(12) NOT NULL,
  `customer_responded_at` datetime(6) DEFAULT NULL,
  `is_converted` tinyint(1) NOT NULL,
  `converted_at` datetime(6) DEFAULT NULL,
  `converted_by` varchar(10) NOT NULL,
  `outcome` varchar(10) NOT NULL,
  `outcome_set_by` varchar(10) NOT NULL,
  `outcome_at` datetime(6) DEFAULT NULL,
  `selected_by_customer` tinyint(1) NOT NULL,
  `selected_at` datetime(6) DEFAULT NULL,
  `wishlisted` tinyint(1) NOT NULL,
  `wishlisted_at` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `leads_lead_product_query_id_store_id_b988c2e2_uniq` (`product_query_id`,`store_id`),
  KEY `leads_lead_store_id_b02a6461_fk_stores_store_id` (`store_id`),
  CONSTRAINT `leads_lead_product_query_id_266001cd_fk_queries_productquery_id` FOREIGN KEY (`product_query_id`) REFERENCES `queries_productquery` (`id`),
  CONSTRAINT `leads_lead_store_id_b02a6461_fk_stores_store_id` FOREIGN KEY (`store_id`) REFERENCES `stores_store` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `leads_lead`
--

LOCK TABLES `leads_lead` WRITE;
/*!40000 ALTER TABLE `leads_lead` DISABLE KEYS */;
/*!40000 ALTER TABLE `leads_lead` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `leads_leadreport`
--

DROP TABLE IF EXISTS `leads_leadreport`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `leads_leadreport` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `reporter_role` varchar(10) NOT NULL,
  `reason` varchar(120) NOT NULL,
  `message` longtext NOT NULL,
  `is_resolved` tinyint(1) NOT NULL,
  `lead_id` bigint(20) NOT NULL,
  `reporter_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `leads_leadreport_lead_id_029adc7d_fk_leads_lead_id` (`lead_id`),
  KEY `leads_leadreport_reporter_id_62413188_fk_accounts_user_id` (`reporter_id`),
  CONSTRAINT `leads_leadreport_lead_id_029adc7d_fk_leads_lead_id` FOREIGN KEY (`lead_id`) REFERENCES `leads_lead` (`id`),
  CONSTRAINT `leads_leadreport_reporter_id_62413188_fk_accounts_user_id` FOREIGN KEY (`reporter_id`) REFERENCES `accounts_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `leads_leadreport`
--

LOCK TABLES `leads_leadreport` WRITE;
/*!40000 ALTER TABLE `leads_leadreport` DISABLE KEYS */;
/*!40000 ALTER TABLE `leads_leadreport` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications_messagetemplate`
--

DROP TABLE IF EXISTS `notifications_messagetemplate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications_messagetemplate` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `channel` varchar(20) NOT NULL,
  `code` varchar(64) NOT NULL,
  `name` varchar(150) NOT NULL,
  `language` varchar(10) NOT NULL,
  `provider_template_id` varchar(128) NOT NULL,
  `sender_id` varchar(32) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `body` longtext NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_template_channel_code_lang` (`channel`,`code`,`language`),
  KEY `tmpl_channel_code_active_idx` (`channel`,`code`,`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications_messagetemplate`
--

LOCK TABLES `notifications_messagetemplate` WRITE;
/*!40000 ALTER TABLE `notifications_messagetemplate` DISABLE KEYS */;
INSERT INTO `notifications_messagetemplate` VALUES
(1,'2026-06-07 09:18:12.980857','2026-06-07 09:18:12.980884','SMS','OTP','OTP (SMS)','en','1707177806660438994','','','Your OTP for login is {otp}. Valid for 10 minutes. Do not share this OTP By Bitsolve technologies pvt. ldt.',1),
(2,'2026-06-07 09:18:12.985900','2026-06-07 09:18:12.986022','EMAIL','OTP','OTP (Email)','en','','','Your Available In Store verification code','Your OTP is {otp}. It is valid for 10 minutes. Please do not share this code with anyone.',1),
(3,'2026-06-07 09:18:12.991106','2026-06-07 09:18:12.991127','WHATSAPP','OTP','OTP (WhatsApp)','en','','','','Your OTP is {otp}. Valid for 10 minutes.',1),
(4,'2026-06-07 11:38:59.789980','2026-06-07 11:38:59.790013','SMS','NEW_LEAD','New enquiry (vendor) (Sms)','en','','','','New enquiry for {product}. Open your dashboard to reply with price & availability. - Available In Store',1),
(5,'2026-06-07 11:38:59.799771','2026-06-07 11:38:59.799848','EMAIL','NEW_LEAD','New enquiry (vendor) (Email)','en','','','New enquiry on Available In Store','New enquiry for {product}. Open your dashboard to reply with price & availability. - Available In Store',1),
(6,'2026-06-07 11:38:59.805502','2026-06-07 11:38:59.805532','WHATSAPP','NEW_LEAD','New enquiry (vendor) (Whatsapp)','en','','','','New enquiry for {product}. Open your dashboard to reply with price & availability. - Available In Store',1),
(7,'2026-06-07 11:38:59.808976','2026-06-07 11:38:59.809000','SMS','QUOTE','Quote received (customer) (Sms)','en','','','','{store} replied for {product}: {price}. View and confirm on Available In Store.',1),
(8,'2026-06-07 11:38:59.814098','2026-06-07 11:38:59.814130','EMAIL','QUOTE','Quote received (customer) (Email)','en','','','A store replied to your enquiry','{store} replied for {product}: {price}. View and confirm on Available In Store.',1),
(9,'2026-06-07 11:38:59.816484','2026-06-07 11:38:59.816506','WHATSAPP','QUOTE','Quote received (customer) (Whatsapp)','en','','','','{store} replied for {product}: {price}. View and confirm on Available In Store.',1),
(10,'2026-06-07 11:38:59.819534','2026-06-07 11:38:59.819559','SMS','CONVERTED','Deal converted (Sms)','en','','','','Deal confirmed for {product} with {store}. Thank you for using Available In Store.',1),
(11,'2026-06-07 11:38:59.821880','2026-06-07 11:38:59.821898','EMAIL','CONVERTED','Deal converted (Email)','en','','','Your deal is confirmed','Deal confirmed for {product} with {store}. Thank you for using Available In Store.',1),
(12,'2026-06-07 11:38:59.823800','2026-06-07 11:38:59.823817','WHATSAPP','CONVERTED','Deal converted (Whatsapp)','en','','','','Deal confirmed for {product} with {store}. Thank you for using Available In Store.',1);
/*!40000 ALTER TABLE `notifications_messagetemplate` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications_notification`
--

DROP TABLE IF EXISTS `notifications_notification`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications_notification` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `channel` varchar(20) NOT NULL,
  `payload_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`payload_json`)),
  `status` varchar(20) NOT NULL,
  `user_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `notifications_notification_user_id_b5e8c0ff_fk_accounts_user_id` (`user_id`),
  CONSTRAINT `notifications_notification_user_id_b5e8c0ff_fk_accounts_user_id` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications_notification`
--

LOCK TABLES `notifications_notification` WRITE;
/*!40000 ALTER TABLE `notifications_notification` DISABLE KEYS */;
/*!40000 ALTER TABLE `notifications_notification` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `portal_portalstats`
--

DROP TABLE IF EXISTS `portal_portalstats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `portal_portalstats` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `total_customers` int(10) unsigned NOT NULL,
  `total_store_owners` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `portal_portalstats`
--

LOCK TABLES `portal_portalstats` WRITE;
/*!40000 ALTER TABLE `portal_portalstats` DISABLE KEYS */;
/*!40000 ALTER TABLE `portal_portalstats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `portal_searchanalyticsevent`
--

DROP TABLE IF EXISTS `portal_searchanalyticsevent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `portal_searchanalyticsevent` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `event_type` varchar(32) NOT NULL,
  `search_term` varchar(255) NOT NULL,
  `input_type` varchar(16) NOT NULL,
  `loc_city` varchar(120) NOT NULL,
  `loc_pincode` varchar(12) NOT NULL,
  `total_store_count` int(10) unsigned NOT NULL CHECK (`total_store_count` >= 0),
  `product_query_id` bigint(20) DEFAULT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `portal_searchanalyti_product_query_id_811fe956_fk_queries_p` (`product_query_id`),
  KEY `portal_searchanalyticsevent_user_id_e1ac618d_fk_accounts_user_id` (`user_id`),
  CONSTRAINT `portal_searchanalyti_product_query_id_811fe956_fk_queries_p` FOREIGN KEY (`product_query_id`) REFERENCES `queries_productquery` (`id`),
  CONSTRAINT `portal_searchanalyticsevent_user_id_e1ac618d_fk_accounts_user_id` FOREIGN KEY (`user_id`) REFERENCES `accounts_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `portal_searchanalyticsevent`
--

LOCK TABLES `portal_searchanalyticsevent` WRITE;
/*!40000 ALTER TABLE `portal_searchanalyticsevent` DISABLE KEYS */;
INSERT INTO `portal_searchanalyticsevent` VALUES
(1,'2026-04-23 16:26:55.328662','2026-04-23 16:26:55.328773','ANONYMOUS_SEARCH','iphone','name','Pune','411018',0,NULL,NULL),
(2,'2026-04-23 16:27:46.115993','2026-04-23 16:27:46.116047','SEARCH_RESULTS_SHOWN','iphone','name','Pune','411018',6,NULL,NULL),
(3,'2026-04-26 16:23:09.925174','2026-04-26 16:23:09.925305','ANONYMOUS_SEARCH','iphone 12','name','Pune','411018',0,NULL,NULL),
(4,'2026-04-26 16:24:11.034844','2026-04-26 16:24:11.034906','SEARCH_RESULTS_SHOWN','iphone 12','name','Pune','411018',6,NULL,NULL),
(5,'2026-04-26 16:27:00.615713','2026-04-26 16:27:00.615789','ANONYMOUS_SEARCH','iphone 12','name','Pune','411018',0,NULL,NULL),
(6,'2026-04-26 16:28:03.275998','2026-04-26 16:28:03.276063','SEARCH_RESULTS_SHOWN','iphone 12','name','Pune','411018',6,NULL,NULL),
(7,'2026-05-03 16:33:41.907454','2026-05-03 16:33:41.907571','ANONYMOUS_SEARCH','Iphone 12','name','Pune','411041',0,NULL,NULL),
(8,'2026-05-03 16:34:36.916911','2026-05-03 16:34:36.917019','SEARCH_RESULTS_SHOWN','Iphone 12','name','Pune','411041',6,NULL,NULL),
(9,'2026-05-03 16:35:16.044325','2026-05-03 16:35:16.044472','ANONYMOUS_SEARCH','https://www.amazon.in/ASUS-5060-8GB-Windows-Eclipse-G614PM-S5046WS/dp/B0F9X6J9TX/?_encoding=UTF8&pd_rd_w=PZkl5&content-id=amzn1.sym.68f16415-3428-42f6-93a1-08bf35a84d0f&pf_rd_p=68f16415-3428-42f6-93a1-08bf35a84d0f&pf_rd_r=KYKH83P1M3KTBH64HCSJ&pd_rd_wg=Cr2','url','Pune','411041',0,NULL,NULL),
(10,'2026-05-03 16:36:03.633503','2026-05-03 16:36:03.633557','SEARCH_RESULTS_SHOWN','https://www.amazon.in/ASUS-5060-8GB-Windows-Eclipse-G614PM-S5046WS/dp/B0F9X6J9TX/?_encoding=UTF8&pd_rd_w=PZkl5&content-id=amzn1.sym.68f16415-3428-42f6-93a1-08bf35a84d0f&pf_rd_p=68f16415-3428-42f6-93a1-08bf35a84d0f&pf_rd_r=KYKH83P1M3KTBH64HCSJ&pd_rd_wg=Cr2','url','Pune','411041',6,NULL,NULL),
(11,'2026-05-03 16:36:33.515837','2026-05-03 16:36:33.515931','ANONYMOUS_SEARCH','https://www.amazon.in/ASUS-5060-8GB-Windows-Eclipse-G614PM-S5046WS/dp/B0F9X6J9TX/?_encoding=UTF8&pd_rd_w=PZkl5&content-id=amzn1.sym.68f16415-3428-42f6-93a1-08bf35a84d0f&pf_rd_p=68f16415-3428-42f6-93a1-08bf35a84d0f&pf_rd_r=KYKH83P1M3KTBH64HCSJ&pd_rd_wg=Cr2','url','Pune','411041',0,NULL,NULL),
(12,'2026-05-03 16:37:22.090631','2026-05-03 16:37:22.090685','SEARCH_RESULTS_SHOWN','https://www.amazon.in/ASUS-5060-8GB-Windows-Eclipse-G614PM-S5046WS/dp/B0F9X6J9TX/?_encoding=UTF8&pd_rd_w=PZkl5&content-id=amzn1.sym.68f16415-3428-42f6-93a1-08bf35a84d0f&pf_rd_p=68f16415-3428-42f6-93a1-08bf35a84d0f&pf_rd_r=KYKH83P1M3KTBH64HCSJ&pd_rd_wg=Cr2','url','Pune','411041',6,NULL,NULL);
/*!40000 ALTER TABLE `portal_searchanalyticsevent` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `portal_visitorcounter`
--

DROP TABLE IF EXISTS `portal_visitorcounter`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `portal_visitorcounter` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `slug` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `count` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `portal_visitorcounter`
--

LOCK TABLES `portal_visitorcounter` WRITE;
/*!40000 ALTER TABLE `portal_visitorcounter` DISABLE KEYS */;
INSERT INTO `portal_visitorcounter` VALUES
(2,'2025-12-04 05:18:52.453980','2026-04-23 06:43:48.760774','home-page',7),
(3,'2026-04-23 06:43:48.754241','2026-04-23 06:43:48.754308','home-page-2026-04-23-visitor-3430a51d4b8404e6',1),
(4,'2026-04-23 06:43:48.765406','2026-04-23 06:43:48.765434','home-page-2026-04-23',1);
/*!40000 ALTER TABLE `portal_visitorcounter` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `queries_externalstorematch`
--

DROP TABLE IF EXISTS `queries_externalstorematch`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `queries_externalstorematch` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(255) NOT NULL,
  `address` longtext NOT NULL,
  `rating` decimal(3,1) DEFAULT NULL,
  `phone_number` varchar(32) NOT NULL,
  `source` varchar(32) NOT NULL,
  `place_id` varchar(128) NOT NULL,
  `keyword_used` varchar(255) NOT NULL,
  `raw_payload` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`raw_payload`)),
  `product_query_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `queries_externalstor_product_query_id_e461e04c_fk_queries_p` (`product_query_id`),
  CONSTRAINT `queries_externalstor_product_query_id_e461e04c_fk_queries_p` FOREIGN KEY (`product_query_id`) REFERENCES `queries_productquery` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `queries_externalstorematch`
--

LOCK TABLES `queries_externalstorematch` WRITE;
/*!40000 ALTER TABLE `queries_externalstorematch` DISABLE KEYS */;
/*!40000 ALTER TABLE `queries_externalstorematch` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `queries_productquery`
--

DROP TABLE IF EXISTS `queries_productquery`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `queries_productquery` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `product_url` varchar(2048) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_url` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `raw_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`raw_json`)),
  `loc_city` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `loc_pincode` varchar(12) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `radius_km` int(10) unsigned NOT NULL,
  `status` varchar(15) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `brand_id` bigint(20) DEFAULT NULL,
  `category_id` bigint(20) DEFAULT NULL,
  `customer_id` bigint(20) NOT NULL,
  `subcategory_id` bigint(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `queries_productquery_brand_id_41518bf2_fk_taxonomy_brand_id` (`brand_id`),
  KEY `queries_productquery_category_id_408200d5_fk_taxonomy_` (`category_id`),
  KEY `queries_productquery_customer_id_03054f06_fk_accounts_user_id` (`customer_id`),
  KEY `queries_productquery_subcategory_id_057f1c05_fk_taxonomy_` (`subcategory_id`),
  CONSTRAINT `queries_productquery_brand_id_41518bf2_fk_taxonomy_brand_id` FOREIGN KEY (`brand_id`) REFERENCES `taxonomy_brand` (`id`),
  CONSTRAINT `queries_productquery_category_id_408200d5_fk_taxonomy_` FOREIGN KEY (`category_id`) REFERENCES `taxonomy_category` (`id`),
  CONSTRAINT `queries_productquery_customer_id_03054f06_fk_accounts_user_id` FOREIGN KEY (`customer_id`) REFERENCES `accounts_user` (`id`),
  CONSTRAINT `queries_productquery_subcategory_id_057f1c05_fk_taxonomy_` FOREIGN KEY (`subcategory_id`) REFERENCES `taxonomy_subcategory` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `queries_productquery`
--

LOCK TABLES `queries_productquery` WRITE;
/*!40000 ALTER TABLE `queries_productquery` DISABLE KEYS */;
/*!40000 ALTER TABLE `queries_productquery` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stores_store`
--

DROP TABLE IF EXISTS `stores_store`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `stores_store` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(255) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `geo_city` varchar(120) NOT NULL,
  `geo_pincode` varchar(12) NOT NULL,
  `latitude` decimal(9,6) DEFAULT NULL,
  `longitude` decimal(9,6) DEFAULT NULL,
  `address` longtext NOT NULL,
  `is_verified` tinyint(1) NOT NULL,
  `open_hours_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`open_hours_json`)),
  `owner_id` bigint(20) DEFAULT NULL,
  `shopact_id` varchar(100) NOT NULL,
  `service_pincodes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`service_pincodes`)),
  `service_radius_km` int(10) unsigned NOT NULL CHECK (`service_radius_km` >= 0),
  `logo` varchar(100) DEFAULT NULL,
  `email` varchar(254) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `stores_store_owner_id_name_geo_pincode_15d199b0_uniq` (`owner_id`,`name`,`geo_pincode`),
  CONSTRAINT `stores_store_owner_id_2ba58adb_fk_accounts_user_id` FOREIGN KEY (`owner_id`) REFERENCES `accounts_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stores_store`
--

LOCK TABLES `stores_store` WRITE;
/*!40000 ALTER TABLE `stores_store` DISABLE KEYS */;
/*!40000 ALTER TABLE `stores_store` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stores_storebrand`
--

DROP TABLE IF EXISTS `stores_storebrand`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `stores_storebrand` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `brand_id` bigint(20) NOT NULL,
  `store_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `stores_storebrand_store_id_brand_id_c9f3eb1b_uniq` (`store_id`,`brand_id`),
  KEY `stores_storebrand_brand_id_c4b6130e_fk_taxonomy_brand_id` (`brand_id`),
  CONSTRAINT `stores_storebrand_brand_id_c4b6130e_fk_taxonomy_brand_id` FOREIGN KEY (`brand_id`) REFERENCES `taxonomy_brand` (`id`),
  CONSTRAINT `stores_storebrand_store_id_bea67bd1_fk_stores_store_id` FOREIGN KEY (`store_id`) REFERENCES `stores_store` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stores_storebrand`
--

LOCK TABLES `stores_storebrand` WRITE;
/*!40000 ALTER TABLE `stores_storebrand` DISABLE KEYS */;
/*!40000 ALTER TABLE `stores_storebrand` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stores_storecategory`
--

DROP TABLE IF EXISTS `stores_storecategory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `stores_storecategory` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `category_id` bigint(20) NOT NULL,
  `store_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `stores_storecategory_store_id_category_id_84e9565b_uniq` (`store_id`,`category_id`),
  KEY `stores_storecategory_category_id_32bd7d4a_fk_taxonomy_` (`category_id`),
  CONSTRAINT `stores_storecategory_category_id_32bd7d4a_fk_taxonomy_` FOREIGN KEY (`category_id`) REFERENCES `taxonomy_category` (`id`),
  CONSTRAINT `stores_storecategory_store_id_541b9a00_fk_stores_store_id` FOREIGN KEY (`store_id`) REFERENCES `stores_store` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stores_storecategory`
--

LOCK TABLES `stores_storecategory` WRITE;
/*!40000 ALTER TABLE `stores_storecategory` DISABLE KEYS */;
/*!40000 ALTER TABLE `stores_storecategory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stores_storesubcategory`
--

DROP TABLE IF EXISTS `stores_storesubcategory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `stores_storesubcategory` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `store_id` bigint(20) NOT NULL,
  `subcategory_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `stores_storesubcategory_store_id_subcategory_id_be867611_uniq` (`store_id`,`subcategory_id`),
  KEY `stores_storesubcateg_subcategory_id_4df06e10_fk_taxonomy_` (`subcategory_id`),
  CONSTRAINT `stores_storesubcateg_subcategory_id_4df06e10_fk_taxonomy_` FOREIGN KEY (`subcategory_id`) REFERENCES `taxonomy_subcategory` (`id`),
  CONSTRAINT `stores_storesubcategory_store_id_746b27a8_fk_stores_store_id` FOREIGN KEY (`store_id`) REFERENCES `stores_store` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stores_storesubcategory`
--

LOCK TABLES `stores_storesubcategory` WRITE;
/*!40000 ALTER TABLE `stores_storesubcategory` DISABLE KEYS */;
/*!40000 ALTER TABLE `stores_storesubcategory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `support_supportmessage`
--

DROP TABLE IF EXISTS `support_supportmessage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `support_supportmessage` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `message` longtext NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `sender_id` bigint(20) NOT NULL,
  `ticket_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `support_supportmessage_sender_id_143c4d0c_fk_accounts_user_id` (`sender_id`),
  KEY `support_supportmessa_ticket_id_fa877455_fk_support_s` (`ticket_id`),
  CONSTRAINT `support_supportmessa_ticket_id_fa877455_fk_support_s` FOREIGN KEY (`ticket_id`) REFERENCES `support_supportticket` (`id`),
  CONSTRAINT `support_supportmessage_sender_id_143c4d0c_fk_accounts_user_id` FOREIGN KEY (`sender_id`) REFERENCES `accounts_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `support_supportmessage`
--

LOCK TABLES `support_supportmessage` WRITE;
/*!40000 ALTER TABLE `support_supportmessage` DISABLE KEYS */;
/*!40000 ALTER TABLE `support_supportmessage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `support_supportticket`
--

DROP TABLE IF EXISTS `support_supportticket`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `support_supportticket` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `subject` varchar(200) NOT NULL,
  `status` varchar(20) NOT NULL,
  `requester_id` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `support_supportticket_requester_id_9c003adf_fk_accounts_user_id` (`requester_id`),
  CONSTRAINT `support_supportticket_requester_id_9c003adf_fk_accounts_user_id` FOREIGN KEY (`requester_id`) REFERENCES `accounts_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `support_supportticket`
--

LOCK TABLES `support_supportticket` WRITE;
/*!40000 ALTER TABLE `support_supportticket` DISABLE KEYS */;
/*!40000 ALTER TABLE `support_supportticket` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `taxonomy_brand`
--

DROP TABLE IF EXISTS `taxonomy_brand`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `taxonomy_brand` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(150) NOT NULL,
  `is_archived` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  KEY `taxonomy_brand_is_archived_c6fe4c0b` (`is_archived`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `taxonomy_brand`
--

LOCK TABLES `taxonomy_brand` WRITE;
/*!40000 ALTER TABLE `taxonomy_brand` DISABLE KEYS */;
INSERT INTO `taxonomy_brand` VALUES
(1,'2025-10-13 12:27:11.981949','2025-10-13 12:27:11.981969','Amazon',0),
(2,'2025-10-13 16:09:46.504427','2025-10-13 16:09:46.504474','Flipkart',0),
(3,'2025-10-19 16:24:06.205935','2025-10-19 16:24:06.205954','Realme',0),
(8,'2025-10-19 17:55:07.643336','2025-10-19 17:55:07.643402','Samsung',0),
(9,'2025-10-19 18:01:08.617096','2025-10-19 18:01:08.617142','Buy',0),
(10,'2025-10-19 18:01:10.888152','2025-10-19 18:01:10.888191','Clovia',0),
(11,'2025-10-19 18:06:01.842059','2025-10-19 18:06:01.842085','Bruton',0),
(14,'2025-12-04 05:00:57.449361','2025-12-04 05:00:57.449397','Roadster',0),
(15,'2026-04-23 07:01:48.452748','2026-04-23 07:01:48.452794','Apple',0),
(16,'2026-06-07 05:51:11.148045','2026-06-07 05:51:11.148092','Doctor Health Super Soft',0);
/*!40000 ALTER TABLE `taxonomy_brand` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `taxonomy_category`
--

DROP TABLE IF EXISTS `taxonomy_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `taxonomy_category` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(150) NOT NULL,
  `parent_id` bigint(20) DEFAULT NULL,
  `is_archived` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  KEY `taxonomy_category_parent_id_e569c8a8_fk_taxonomy_category_id` (`parent_id`),
  KEY `taxonomy_category_is_archived_af494426` (`is_archived`),
  CONSTRAINT `taxonomy_category_parent_id_e569c8a8_fk_taxonomy_category_id` FOREIGN KEY (`parent_id`) REFERENCES `taxonomy_category` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `taxonomy_category`
--

LOCK TABLES `taxonomy_category` WRITE;
/*!40000 ALTER TABLE `taxonomy_category` DISABLE KEYS */;
INSERT INTO `taxonomy_category` VALUES
(1,'2025-10-13 16:11:06.930518','2025-10-13 16:11:06.930537','Smartphones',NULL,0),
(2,'2025-10-19 15:44:25.024154','2025-10-19 15:44:25.024177','Mobile Phone',NULL,0),
(7,'2025-10-19 17:55:09.491588','2025-10-19 17:55:09.491616','Washing Machine',NULL,0),
(8,'2025-10-19 18:01:10.896682','2025-10-19 18:01:10.896761','Fashion',NULL,0),
(9,'2025-10-19 18:06:01.844789','2025-10-19 18:06:01.844824','Footwear',NULL,0),
(12,'2025-12-04 05:00:57.457381','2025-12-04 05:00:57.457403','Apparel',NULL,0),
(15,'2025-12-04 05:31:18.859180','2025-12-04 05:31:18.859200','Laptops',NULL,0),
(16,'2026-06-07 05:51:11.159267','2026-06-07 05:51:11.159332','Itmc91816600B577',NULL,0),
(17,'2026-06-07 11:25:09.903631','2026-06-07 11:25:09.903691','Itm1F87736Cf63Fc',NULL,0);
/*!40000 ALTER TABLE `taxonomy_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `taxonomy_subcategory`
--

DROP TABLE IF EXISTS `taxonomy_subcategory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `taxonomy_subcategory` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `name` varchar(150) NOT NULL,
  `category_id` bigint(20) NOT NULL,
  `is_archived` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `taxonomy_subcategory_category_id_name_df7636d3_uniq` (`category_id`,`name`),
  KEY `taxonomy_subcategory_is_archived_5fae5844` (`is_archived`),
  CONSTRAINT `taxonomy_subcategory_category_id_69309ca4_fk_taxonomy_` FOREIGN KEY (`category_id`) REFERENCES `taxonomy_category` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `taxonomy_subcategory`
--

LOCK TABLES `taxonomy_subcategory` WRITE;
/*!40000 ALTER TABLE `taxonomy_subcategory` DISABLE KEYS */;
INSERT INTO `taxonomy_subcategory` VALUES
(1,'2025-10-19 15:44:25.028271','2025-10-19 15:44:25.028296','Smartphone',2,0),
(6,'2025-10-19 17:55:09.496937','2025-10-19 17:55:09.497002','Top Load',7,0),
(7,'2025-10-19 18:01:10.901687','2025-10-19 18:01:10.901751','Shoulder Bag',8,0),
(8,'2025-10-19 18:06:01.847825','2025-10-19 18:06:01.847853','Running Shoes',9,0),
(11,'2025-12-04 05:00:57.461853','2025-12-04 05:00:57.461870','Shirts',12,0),
(14,'2025-12-04 05:31:21.894006','2025-12-04 05:31:21.894093','Thin And Light',15,0),
(15,'2026-04-23 07:01:48.467502','2026-04-23 07:01:48.467551','Mobile Phones',1,0),
(16,'2026-06-07 05:51:11.212439','2026-06-07 05:51:11.212481','Sandals',16,0),
(17,'2026-06-07 11:25:09.926510','2026-06-07 11:25:09.926572','Slippers',17,0);
/*!40000 ALTER TABLE `taxonomy_subcategory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'availableinstore'
--

--
-- Dumping routines for database 'availableinstore'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-21  9:51:23
