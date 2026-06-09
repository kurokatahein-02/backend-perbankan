-- MySQL dump 10.13  Distrib 8.0.46, for Linux (aarch64)
--
-- Host: localhost    Database: laravel
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.2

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
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (6,'0001_01_01_000000_create_users_table',1),(7,'0001_01_01_000001_create_cache_table',1),(8,'0001_01_01_000002_create_jobs_table',1),(9,'2026_06_09_034954_create_transactions_table',1),(10,'2026_06_09_035047_create_personal_access_tokens_table',1),(11,'2026_06_09_104039_add_nomor_kartu_to_users_table',2),(12,'2026_06_09_110552_add_card_settings_to_users_table',3);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  KEY `personal_access_tokens_expires_at_index` (`expires_at`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
INSERT INTO `personal_access_tokens` VALUES (2,'App\\Models\\User',1,'test','d981a9af352787c2f231fcb39ed08f8481a673c8de90162f8dea25f20b25a52a','[\"*\"]','2026-06-08 21:54:34',NULL,'2026-06-08 21:54:34','2026-06-08 21:54:34'),(3,'App\\Models\\User',1,'test','a0491c5eaf0a533a0efbd5797bb97e90d7d9295cfb3e0c096ef34e18365c1ad4','[\"*\"]','2026-06-08 21:54:51',NULL,'2026-06-08 21:54:51','2026-06-08 21:54:51'),(4,'App\\Models\\User',1,'test','a1add2b029c5cfac46429169484b0204f26db85e50b83853ac7a64434ef0f542','[\"*\"]','2026-06-08 21:55:07',NULL,'2026-06-08 21:55:07','2026-06-08 21:55:07'),(5,'App\\Models\\User',2,'auth_token','03bd5871b104a6a24e54b8fda7bb4fe9433973fa135fd33016ae615d13e5b0f5','[\"*\"]',NULL,NULL,'2026-06-08 23:18:04','2026-06-08 23:18:04'),(8,'App\\Models\\User',2,'auth_token','9bda4ca09f780b1eb6f934db1ebc4e05fa4964161186f2073e11fc1452af8722','[\"*\"]','2026-06-09 01:52:53',NULL,'2026-06-08 23:19:43','2026-06-09 01:52:53'),(9,'App\\Models\\User',3,'auth_token','8fe447e45df7b7972c0b74252efa0288dc532c7c4604681434c68e9e17f64c01','[\"*\"]',NULL,NULL,'2026-06-09 02:17:09','2026-06-09 02:17:09'),(10,'App\\Models\\User',3,'auth_token','354f00c3092a06e76ac3a4f548ba5b936df92f0c1b64efc8c542ecad58e54e00','[\"*\"]','2026-06-09 02:17:50',NULL,'2026-06-09 02:17:36','2026-06-09 02:17:50'),(12,'App\\Models\\User',1,'auth_token','129a04e7604daef0cb578f0ed6e10e2ac5f4f87dd7688e0b950c1b49574c096f','[\"*\"]','2026-06-09 02:39:38',NULL,'2026-06-09 02:39:26','2026-06-09 02:39:38'),(13,'App\\Models\\User',3,'auth_token','9c14d03ef888db818c23b712b63031102c0fd7b8ff90c61b0b4eb05bfaac90d2','[\"*\"]',NULL,NULL,'2026-06-09 02:40:15','2026-06-09 02:40:15'),(16,'App\\Models\\User',3,'auth_token','4cc4c6280b09f231a79289d5d3477ae2659857a69b9c7c7833eee9594bd78662','[\"*\"]','2026-06-09 03:37:23',NULL,'2026-06-09 03:36:47','2026-06-09 03:37:23'),(17,'App\\Models\\User',3,'auth_token','ce4308b282a50efe989084266deda37514958510ff4874da12663c373b52e770','[\"*\"]','2026-06-09 03:53:38',NULL,'2026-06-09 03:53:37','2026-06-09 03:53:38');
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'lainnya',
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(15,2) NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'success',
  `reference_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `transactions_user_id_foreign` (`user_id`),
  CONSTRAINT `transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions`
--

LOCK TABLES `transactions` WRITE;
/*!40000 ALTER TABLE `transactions` DISABLE KEYS */;
INSERT INTO `transactions` VALUES (1,1,'out','transfer','Transfer ke Andi',250000.00,'success','REF12345','2026-06-08 19:50:39','2026-06-08 21:50:39'),(2,1,'in','lainnya','Gaji Masuk',8500000.00,'success','REF12346','2026-06-07 21:50:39','2026-06-08 21:50:39'),(3,1,'out','pembayaran','Pembayaran PLN',350000.00,'success','REF12347','2026-06-06 21:50:39','2026-06-08 21:50:39'),(4,1,'out','topup','Top Up Gopay',100000.00,'success','REF12348','2026-06-05 21:50:39','2026-06-08 21:50:39'),(5,1,'in','transfer','Terima dari Salma',200000.00,'success','REF12349','2026-06-04 21:50:39','2026-06-08 21:50:39'),(6,1,'out','lainnya','Biaya Admin',2500.00,'success','REF12350','2026-06-03 21:50:39','2026-06-08 21:50:39'),(7,1,'out','topup','Top Up OVO 08646565656',5692000.00,'success','NEO1780980725','2026-06-08 21:52:05','2026-06-08 21:52:05'),(8,1,'out','pembayaran','Pembayaran Pdam - 5567576557',350000.00,'success','NEO1780980991','2026-06-08 21:56:31','2026-06-08 21:56:31'),(9,1,'out','transfer','Transfer ke abyan satria',2000000.00,'success','TRF1780985947827','2026-06-08 23:19:07','2026-06-08 23:19:07'),(10,2,'in','transfer','Terima dari Budi Santoso',2000000.00,'success','TRF1780985947827','2026-06-08 23:19:07','2026-06-08 23:19:07'),(11,2,'out','pembayaran','QRIS Apotek Kimia Farma',26000.00,'success','NEO1780993250','2026-06-09 01:20:50','2026-06-09 01:20:50'),(12,1,'out','transfer','Transfer ke Kurokata Hein',50000.00,'success','TRF1781001418224','2026-06-09 03:36:58','2026-06-09 03:36:58'),(13,3,'in','transfer','Terima dari Budi Santoso',50000.00,'success','TRF1781001418224','2026-06-09 03:36:58','2026-06-09 03:36:58'),(14,3,'in','transfer','Transferan duit dari dewa',100000000.00,'success','GOD1781002392416','2026-06-09 03:53:12','2026-06-09 03:53:12'),(15,1,'out','pembayaran','QRIS toko mabur - Barang Belanjaan',101000.00,'success','NEO1781002523','2026-06-09 03:55:23','2026-06-09 03:55:23'),(16,1,'out','transfer','Transfer ke Kurokata Hein',2500000.00,'success','TRF1781002623600','2026-06-09 03:57:03','2026-06-09 03:57:03'),(17,3,'in','transfer','Terima dari Budi Santoso',2500000.00,'success','TRF1781002623600','2026-06-09 03:57:03','2026-06-09 03:57:03'),(18,1,'out','pembayaran','Pembayaran Pdam - 2546569889',350000.00,'success','NEO1781002650','2026-06-09 03:57:30','2026-06-09 03:57:30'),(19,1,'out','topup','Top Up ShopeePay 0823628628129',502000.00,'success','NEO1781002668','2026-06-09 03:57:48','2026-06-09 03:57:48'),(20,1,'in','transfer','Transferan duit dari dewa',10000000.00,'success','GOD1781003473403','2026-06-09 04:11:13','2026-06-09 04:11:13');
/*!40000 ALTER TABLE `transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fullname` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nomor_kartu` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `nik` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pin` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `balance` decimal(15,2) NOT NULL DEFAULT '0.00',
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_frozen` tinyint(1) NOT NULL DEFAULT '0',
  `transaction_limit` bigint unsigned NOT NULL DEFAULT '5000000',
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  UNIQUE KEY `users_username_unique` (`username`),
  UNIQUE KEY `users_nomor_kartu_unique` (`nomor_kartu`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Budi Santoso','budisantoso','Budi Santoso','081234567890','1234 5678 9012 3456','1990-01-01','1234567890123456','$2y$12$fDbuWm41jZ747ZtcztD1QOnk2c5fKWCeKOl0hscUGRWEc.jEIHq06',48455000.00,'budi@example.com','2026-06-08 21:50:39','$2y$12$lZU0XeURWVp4QTSBx8pmX.gswPBcH1msIKILVc282T4XUF1hZh2ei',NULL,'2026-06-08 21:50:39','2026-06-09 04:11:13',0,5000000),(2,'abyan satria','abyan','abyan satria','0816241521','9513 7699 9927 2871','2026-06-09','2635161627166271','$2y$12$FJzhHVDN./MOVkBaWUcHleRtswaNSxPip6eXSgbOYmRaxBe6izxGC',1974000.00,'abyan@gmail.com',NULL,'$2y$12$LfUsSrYqMLAExa8aD/ZdPuCwUfA/poDXX4ImTr47YZxe2PMm9YjSS',NULL,'2026-06-08 23:18:03','2026-06-09 03:42:02',0,5000000),(3,'Kurokata Hein','Hein','Kurokata Hein','08525151626','7630 5905 8096 2672','2026-06-09','4162735266183516','$2y$12$CmPkd9BAeUmqMtuY5GbC/OmTuxoXH8TT3Ez6QydMYn5WcxdMZhlyO',102550000.00,'hein@gmail.com',NULL,'$2y$12$u7UuN6oBy/FuHXVYBX0OfesRo7f1wVwT8ZRrR6icEu/5UYZ0M457S',NULL,'2026-06-09 02:17:09','2026-06-09 03:57:03',0,5000000);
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

-- Dump completed on 2026-06-09 18:15:53
