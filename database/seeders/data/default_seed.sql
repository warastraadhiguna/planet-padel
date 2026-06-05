-- MySQL dump 10.13  Distrib 5.7.31, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: planet_padel
-- ------------------------------------------------------
-- Server version	5.7.31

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
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` (`id`, `google_id`, `name`, `username`, `email`, `phone`, `image_url`, `email_verified_at`, `password`, `two_factor_secret`, `two_factor_recovery_codes`, `two_factor_confirmed_at`, `remember_token`, `current_team_id`, `profile_photo_path`, `created_at`, `updated_at`, `role`, `is_active`) VALUES (1,NULL,'Admin','admin','admin@example.com','',NULL,NULL,'$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',NULL,NULL,NULL,NULL,NULL,NULL,'2023-04-15 16:08:50','2023-04-15 16:10:04','superadmin','y');
INSERT INTO `users` (`id`, `google_id`, `name`, `username`, `email`, `phone`, `image_url`, `email_verified_at`, `password`, `two_factor_secret`, `two_factor_recovery_codes`, `two_factor_confirmed_at`, `remember_token`, `current_team_id`, `profile_photo_path`, `created_at`, `updated_at`, `role`, `is_active`) VALUES (2,NULL,'User Demo','user','user@example.com','080000000000',NULL,NULL,'$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',NULL,NULL,NULL,NULL,NULL,NULL,'2023-05-16 21:57:05','2023-11-07 10:03:23','user','y');
INSERT INTO `users` (`id`, `google_id`, `name`, `username`, `email`, `phone`, `image_url`, `email_verified_at`, `password`, `two_factor_secret`, `two_factor_recovery_codes`, `two_factor_confirmed_at`, `remember_token`, `current_team_id`, `profile_photo_path`, `created_at`, `updated_at`, `role`, `is_active`) VALUES (4,NULL,'Superadmin Demo','superadmin','superadmin@example.com',NULL,NULL,NULL,'$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',NULL,NULL,NULL,NULL,NULL,NULL,'2023-05-29 03:54:03','2023-05-29 03:54:03','superadmin','y');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `operational_days`
--

LOCK TABLES `operational_days` WRITE;
/*!40000 ALTER TABLE `operational_days` DISABLE KEYS */;
INSERT INTO `operational_days` (`id`, `name`, `index`) VALUES (1,'Senin',1);
INSERT INTO `operational_days` (`id`, `name`, `index`) VALUES (2,'Selasa',2);
INSERT INTO `operational_days` (`id`, `name`, `index`) VALUES (3,'Rabu',3);
INSERT INTO `operational_days` (`id`, `name`, `index`) VALUES (4,'Kamis',4);
INSERT INTO `operational_days` (`id`, `name`, `index`) VALUES (5,'Jumat',5);
INSERT INTO `operational_days` (`id`, `name`, `index`) VALUES (6,'Sabtu',6);
INSERT INTO `operational_days` (`id`, `name`, `index`) VALUES (7,'Minggu',7);
/*!40000 ALTER TABLE `operational_days` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `operational_times`
--

LOCK TABLES `operational_times` WRITE;
/*!40000 ALTER TABLE `operational_times` DISABLE KEYS */;
INSERT INTO `operational_times` (`id`, `name`, `index`) VALUES (1,'00:00-01:00',1);
INSERT INTO `operational_times` (`id`, `name`, `index`) VALUES (2,'01:00-02:00',2);
INSERT INTO `operational_times` (`id`, `name`, `index`) VALUES (3,'02:00-03:00',3);
INSERT INTO `operational_times` (`id`, `name`, `index`) VALUES (4,'03:00-04:00',4);
INSERT INTO `operational_times` (`id`, `name`, `index`) VALUES (5,'04:00-05:00',5);
INSERT INTO `operational_times` (`id`, `name`, `index`) VALUES (6,'05:00-06:00',6);
INSERT INTO `operational_times` (`id`, `name`, `index`) VALUES (7,'06:00-07:00',7);
INSERT INTO `operational_times` (`id`, `name`, `index`) VALUES (8,'07:00-08:00',8);
INSERT INTO `operational_times` (`id`, `name`, `index`) VALUES (9,'08:00-09:00',9);
INSERT INTO `operational_times` (`id`, `name`, `index`) VALUES (10,'09:00-10:00',10);
INSERT INTO `operational_times` (`id`, `name`, `index`) VALUES (11,'10:00-11:00',11);
INSERT INTO `operational_times` (`id`, `name`, `index`) VALUES (12,'11:00-12:00',12);
INSERT INTO `operational_times` (`id`, `name`, `index`) VALUES (13,'12:00-13:00',13);
INSERT INTO `operational_times` (`id`, `name`, `index`) VALUES (14,'13:00-14:00',14);
INSERT INTO `operational_times` (`id`, `name`, `index`) VALUES (15,'14:00-15:00',15);
INSERT INTO `operational_times` (`id`, `name`, `index`) VALUES (16,'15:00-16:00',16);
INSERT INTO `operational_times` (`id`, `name`, `index`) VALUES (17,'16:00-17:00',17);
INSERT INTO `operational_times` (`id`, `name`, `index`) VALUES (18,'17:00-18:00',18);
INSERT INTO `operational_times` (`id`, `name`, `index`) VALUES (19,'18:00-19:00',19);
INSERT INTO `operational_times` (`id`, `name`, `index`) VALUES (20,'19:00-20:00',20);
INSERT INTO `operational_times` (`id`, `name`, `index`) VALUES (21,'20:00-21:00',21);
INSERT INTO `operational_times` (`id`, `name`, `index`) VALUES (22,'21:00-22:00',22);
INSERT INTO `operational_times` (`id`, `name`, `index`) VALUES (23,'22:00-23:00',23);
INSERT INTO `operational_times` (`id`, `name`, `index`) VALUES (24,'23:00-00:00',24);
/*!40000 ALTER TABLE `operational_times` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `types`
--

LOCK TABLES `types` WRITE;
/*!40000 ALTER TABLE `types` DISABLE KEYS */;
INSERT INTO `types` (`id`, `user_id`, `name`, `image_url`, `index`, `created_at`, `updated_at`) VALUES (1,4,'Padel','img/VVAY9fRbHPGntoeNFfSv7MNI9RUnjLUKW5gJxAsK.png',1,'2023-06-06 02:05:49','2026-05-14 00:29:31');
/*!40000 ALTER TABLE `types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `benefits`
--

LOCK TABLES `benefits` WRITE;
/*!40000 ALTER TABLE `benefits` DISABLE KEYS */;
INSERT INTO `benefits` (`id`, `user_id`, `name`, `note`, `created_at`, `updated_at`) VALUES (1,4,'Bersih','Planet Padel dijamin kebersihannya.','2023-10-31 03:37:07','2023-10-31 10:37:07');
INSERT INTO `benefits` (`id`, `user_id`, `name`, `note`, `created_at`, `updated_at`) VALUES (2,4,'Nyaman','Planet Padel luas parkirannya','2023-10-31 03:37:25','2023-10-31 10:37:25');
INSERT INTO `benefits` (`id`, `user_id`, `name`, `note`, `created_at`, `updated_at`) VALUES (4,4,'Eksklusif','Planet Padel eksklusif dan berkelas','2023-10-31 03:38:12','2023-10-31 10:38:12');
INSERT INTO `benefits` (`id`, `user_id`, `name`, `note`, `created_at`, `updated_at`) VALUES (5,4,'Alat Baru','Planet Padel menyediakan alat-alat gym baru dan berkualitas','2023-10-31 10:40:43','2026-06-02 09:47:55');
/*!40000 ALTER TABLE `benefits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `blog_categories`
--

LOCK TABLES `blog_categories` WRITE;
/*!40000 ALTER TABLE `blog_categories` DISABLE KEYS */;
INSERT INTO `blog_categories` (`id`, `user_id`, `name`, `created_at`, `updated_at`) VALUES (1,2,'Kesehatan','2023-05-20 08:34:58','2023-05-20 08:34:58');
INSERT INTO `blog_categories` (`id`, `user_id`, `name`, `created_at`, `updated_at`) VALUES (2,2,'Padel','2023-05-20 08:35:06','2023-05-20 08:35:06');
/*!40000 ALTER TABLE `blog_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `blogs`
--

LOCK TABLES `blogs` WRITE;
/*!40000 ALTER TABLE `blogs` DISABLE KEYS */;
INSERT INTO `blogs` (`id`, `user_id`, `blog_category_id`, `title`, `summary`, `contain`, `image_url`, `is_published`, `created_at`, `updated_at`) VALUES (1,4,1,'Berolahraga 1 Minggu Satu Kali','Betapa pentingnya berolahraga 1 minggu sekali.','<p align=\"justify\"><span style=\"color: rgb(42, 42, 42); font-family: Roboto, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;\">KOMPAS.com- Olahraga memang sebaiknya dilakukan secara rutin setiap hari. Namun bagi mereka yang sibuk, meluangkan waktu untuk beraktivitas fisik secara teratur terkadang sangat sulit.&nbsp; Kini, ada kabar baik bagi mereka yang sulit melakukan olahraga setiap hari.&nbsp; </span></p><p align=\"justify\"><span style=\"color: rgb(42, 42, 42); font-family: Roboto, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;\">Penelitian terbaru mengindikasikan, hanya dengan meluangkan waktu total 150 menit berolahraga secara rutin setiap minggu Anda akan mendapatkan manfaat yang setara dengan berolahraga secara teratur setiap hari dalam waktu yang lebih lama. Pilihan olahraganya juga bebas, sepanjang aktivitas tersebut aman dan bermanfaat, seperti jalan cepat atau bersepeda. </span></p><p align=\"justify\"><span style=\"color: rgb(42, 42, 42); font-family: Roboto, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;\">Namun tentunya sesi \"latihan mingguan\" ini akan menjadi sangat lama dan melelahkan bagi yang belum terbiasa. \"Hasil penelitian kami mengindikasikan, tidak peduli latihan apa yang dipilih asal bisa mengakumulasi total seminggu latihan. Minimal diperlukan waktu 150 menit,\" kata peneliti Dr. Ian Janssen dari Queen University, Toronto. Janssen melakukan riset terhadap 2.324 pria dan wanita berusia 18 sampai 64 tahun. </span></p><p align=\"justify\"><span style=\"color: rgb(42, 42, 42); font-family: Roboto, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;\">Penelitian dengan merekam gerakan mereka per menit, menggunakan detektor gerakan. Para responden dibagi menjadi 2 kelompok. Kelompok pertama melakukan latihan rutin dengan total waktu 150 menit, selama 5-7 kali seminggu. Sedangkan kelompok kedua melakukan latihan dengan total jam sama, namun selama 1-4 kali sehari. Para responden juga menjalani tes darah. Uji fisik dan darah ini untuk mengukur \'sindrom metabolik\' yang mengindikasikan faktor risiko untuk penyakit diabetes, stroke, dan jantung. Penelitian dipublikasikan dalam jurnal Applied Physiology, Nutrition and Metabolism. </span></p><p align=\"justify\"><span style=\"color: rgb(42, 42, 42); font-family: Roboto, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;\">Hasil penelitian menunjukkan, mereka yang tidak teratur berolahraga (infrequently active) ternyata tidak lebih berisiko dibanding mereka yang teratur beraktivitas fisik. Hal ini mengindikasikan, mereka yang rutin olahraga 20-25 menit setiap hari, sama sehatnya dengan yang berolahraga 150 menit satu kali dalam seminggu. \"Pesan pentingnya adalah latihan harus merangkum sedikitnya 150 menit, hasil latihan tujuh hari seminggu,\" kata Janssen</span><br style=\"box-sizing: border-box; color: rgb(42, 42, 42); font-family: Roboto, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;\"><br style=\"box-sizing: border-box; color: rgb(42, 42, 42); font-family: Roboto, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;\"><span style=\"color: rgb(42, 42, 42); font-family: Roboto, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;\">Artikel ini telah tayang di<span>&nbsp;</span></span><a href=\"https://www.kompas.com/\" style=\"box-sizing: border-box; color: inherit; vertical-align: baseline; outline: 0px; transition: all 0.2s ease 0s; text-decoration: none; font-family: Roboto, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255);\">Kompas.com</a><span style=\"color: rgb(42, 42, 42); font-family: Roboto, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;\"><span>&nbsp;</span>dengan judul \"Olahraga Seminggu Sekali Menyehatkan, Asal...\", Klik untuk baca:<span>&nbsp;</span></span><a href=\"https://health.kompas.com/read/2013/06/24/0741185/Olahraga.Seminggu.Sekali.Menyehatkan.Asal.\" style=\"box-sizing: border-box; color: inherit; vertical-align: baseline; outline: 0px; transition: all 0.2s ease 0s; text-decoration: none; font-family: Roboto, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255);\">https://health.kompas.com/read/2013/06/24/0741185/Olahraga.Seminggu.Sekali.Menyehatkan.Asal.</a><span style=\"color: rgb(42, 42, 42); font-family: Roboto, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;\">.</span><br style=\"box-sizing: border-box; color: rgb(42, 42, 42); font-family: Roboto, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;\"><span style=\"color: rgb(42, 42, 42); font-family: Roboto, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;\">Penulis : Rosmha Widiyani</span><br style=\"box-sizing: border-box; color: rgb(42, 42, 42); font-family: Roboto, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;\"><br style=\"box-sizing: border-box; color: rgb(42, 42, 42); font-family: Roboto, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;\"><span style=\"color: rgb(42, 42, 42); font-family: Roboto, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;\">Kompascom+ baca berita tanpa iklan:<span>&nbsp;</span></span><a href=\"https://kmp.im/plus6\" style=\"box-sizing: border-box; color: inherit; vertical-align: baseline; outline: 0px; transition: all 0.2s ease 0s; text-decoration: none; font-family: Roboto, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255);\">https://kmp.im/plus6</a><br style=\"box-sizing: border-box; color: rgb(42, 42, 42); font-family: Roboto, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial;\"><span style=\"color: rgb(42, 42, 42); font-family: Roboto, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255); text-decoration-thickness: initial; text-decoration-style: initial; text-decoration-color: initial; display: inline !important; float: none;\">Download aplikasi:<span>&nbsp;</span></span><a href=\"https://kmp.im/app6\" style=\"box-sizing: border-box; color: inherit; vertical-align: baseline; outline: 0px; transition: all 0.2s ease 0s; text-decoration: none; font-family: Roboto, sans-serif; font-size: 14px; font-style: normal; font-variant-ligatures: normal; font-variant-caps: normal; font-weight: 400; letter-spacing: normal; orphans: 2; text-align: start; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-stroke-width: 0px; background-color: rgb(255, 255, 255);\">https://kmp.im/app6</a></p>','img/oRLAY6iNj3uiMIEbnWCNaGjCeoC5LHxoCrGPjTTH.jpg','1','2023-10-31 03:42:44','2023-10-31 10:42:44');
INSERT INTO `blogs` (`id`, `user_id`, `blog_category_id`, `title`, `summary`, `contain`, `image_url`, `is_published`, `created_at`, `updated_at`) VALUES (4,2,1,'Tips Makan Sehat','Tips Makan Sehat','Prevalensi obesitas di Indonesia pada dewasa &gt;18 dari tahun\r\n2013 ke tahun 2018 mengalami kenaikan sebesar 14,8% menjadi 21,8%.\r\nPrevalensi obesitas di Jawa Timur dari tahun 2013 ke tahun 2018 mengalami\r\nkenaikan sebesar 8,4% menjadi 22,37%. Tahun 2018 Kota Madiun yang\r\nmengalami obesitas setelah pemeriksaan sebanyak 15,28%. Puskesmas Demangan\r\nmerupakan salah satu puskesmas di Kota Madiun yang penderita obesitasnya\r\ncukup tinggi, tahun 2017 ke tahun 2019 sebanyak 3.241 menjadi 4.253 kasus\r\nsalah satunya kelurahan Josenan di tahun 2019 ada 98 kasus dari penduduk usia\r\n&gt;15 tahun yang diperiksa. Tujuan penelitian ini adalah untuk mengetahui\r\nhubungan pola makan dan aktivitas fisik dengan kejadian obesitas pada usia\r\nproduktif di Posbindu PTM Kelurahan Josenan Demangan Kota Madiun.\r\nMetode: Jenis penelitian ini menggunakan desain studi _cross sectional_.\r\nPopulasi dalam penelitian ini adalah seluruh usia produktif yang terdaftar di\r\nposbindu PTM Kelurahan Josenan Kecamatan Demangan Kota Madiun. Jumlah\r\nsampel yang diperlukan adalah 45 orang dengan teknik sampling yang digunakan\r\nadalah total sampling menggunakan uji Chi_Square.\r\nHasil: Berdasarkan analisis bivariat, variabel pola makan karbohidrat p=0,006\r\n(RP=7,49; 95%CI=1,93 - 28,4) dan aktifitas fisik p=0,012 (RP=6,00; 95%CI=\r\n1,64 - 21,9) terbukti berhubungan dengan kejadian obesitas pada usia produktif di\r\nPosbindu PTM Kelurahan Josenan Demangan Kota Madiun.\r\nKesimpulan dan saran: Hasil penelitian menunjukkan bahwa sebagian besar\r\nresponden yang memiliki pola makan karbohidrat buruk sebanyak 27 orang,\r\nsebagian besar rseponden yang memiliki aktifitas fisik kurang &lt; 600 MET\r\nsebanyak 24 orang dan sebagian besar responden yang obesitas sebanyak 25\r\norang. Peningkatan promosi kesehatan mengenai faktor resiko mengenai obesitas\r\ndan penyakit tidak menular serta lebih meningkatkan program sehat dengan\r\nmengadakan senam bersama bagi anggota Posbindu PTM setiap minggunya','img/8rDUoS9d5omtbHHbtGwtFq0nuP1b5pmhCmMc5aWZ.jpg','1','2023-05-21 07:19:53','2023-05-21 07:19:53');
/*!40000 ALTER TABLE `blogs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `bookings`
--

LOCK TABLES `bookings` WRITE;
/*!40000 ALTER TABLE `bookings` DISABLE KEYS */;
/*!40000 ALTER TABLE `bookings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `buildings`
--

LOCK TABLES `buildings` WRITE;
/*!40000 ALTER TABLE `buildings` DISABLE KEYS */;
INSERT INTO `buildings` (`id`, `user_id`, `type_id`, `code`, `name`, `note`, `address`, `facilities`, `operational_times`, `google_location_url`, `phone`, `image_url`, `star`, `is_bookable`, `is_active`, `created_at`, `updated_at`) VALUES (1,4,1,'B001','Gelora Padel Sisingamangaraja','Lapangan padel dengan standar nasional.','Jl. Sisingamangaraja No.2B, Kaliwiru, Kec. Candisari, Kota Semarang, Jawa Tengah 50253','Parkir Luas, Kamar Mandi, Kantin','Senin~07:00  - 22:00;Selasa~07:00 - 22:00;Rabu~07:00 - 22:00;\r\nKamis~07:00 - 22:00;Jumat~07:00 - 22:00;Sabtu~07:00 - 22:00;\r\nMinggu~07:00 - 22:00','https://maps.app.goo.gl/RXBddizTmeYshtZL9','081228179779','img/9U8kDgFjM3UWjUUfNvfEh6w1qsSb3oGV3azVq989.jpg','4.5','1','1','2023-10-30 14:01:00','2023-10-30 21:01:00');
/*!40000 ALTER TABLE `buildings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `companies`
--

LOCK TABLES `companies` WRITE;
/*!40000 ALTER TABLE `companies` DISABLE KEYS */;
INSERT INTO `companies` (`id`, `user_id`, `name`, `address`, `city`, `phone`, `email`, `tagline`, `note`, `instagram`, `facebook`, `google_map`, `youtube`, `logo_url`, `icon_url`, `banner_url`, `created_at`, `updated_at`) VALUES (1,4,'Planet Padel','Jalan Sisingamangaraja 2B','Semarang','081228179779','','Show Your Sport Padel Play','Gelora Sport menyediakan lapangan Padel terbaik dengan standar Nasional.','https://www.instagram.com/gelora_gym/',NULL,'https://maps.app.goo.gl/RXBddizTmeYshtZL9',NULL,'img/8FJOQYgLSQgGFCAVpFQvyqic8FBNXS6XMptSOLn7.png','img/DHtrOADC3KOmfcOOjdX79hbxlQLMOMtMyUjDZnbM.png','img/FwiklJ0M1CPf9n2nbr72CDR7fiFDNd70judmielN.jpg','2024-12-24 04:21:23','2026-05-13 23:46:42');
/*!40000 ALTER TABLE `companies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `courts`
--

LOCK TABLES `courts` WRITE;
/*!40000 ALTER TABLE `courts` DISABLE KEYS */;
INSERT INTO `courts` (`id`, `user_id`, `building_id`, `code`, `name`, `note`, `price`, `image_url`, `is_active`, `created_at`, `updated_at`) VALUES (1,4,1,'L0001','Lapangan 1','Lapangan 1','Rp 55.000 - Rp 70.000','img/MCZFp1W4PHWyVSzhUjoH2K4ZdIGS2K7Pa5ou2mlG.jpg','1','2023-11-07 03:01:08','2023-11-07 10:01:08');
/*!40000 ALTER TABLE `courts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `legals`
--

LOCK TABLES `legals` WRITE;
/*!40000 ALTER TABLE `legals` DISABLE KEYS */;
INSERT INTO `legals` (`id`, `user_id`, `privacy_policy`, `return_refund_policy`, `terms_conditions`, `created_at`, `updated_at`) VALUES (1,4,'<p class=\"MsoNormal\" style=\"margin-top:0cm;margin-right:0cm;margin-bottom:0cm;\r\nmargin-left:21.0pt;margin-bottom:.0001pt;text-align:justify;text-indent:-18.0pt;\r\nline-height:normal\"><span style=\"font-size:12.0pt;font-family:&quot;Arial&quot;,&quot;sans-serif&quot;;\r\nmso-fareast-font-family:&quot;Times New Roman&quot;;color:black\">1. &nbsp;Tentang Planet Padel dan Web Resmi</span><span style=\"font-size:12.0pt;mso-ascii-font-family:Calibri;mso-fareast-font-family:\r\n&quot;Times New Roman&quot;;mso-hansi-font-family:Calibri;mso-bidi-font-family:Calibri;\r\ncolor:black\"></span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin-top:0cm;margin-right:0cm;margin-bottom:0cm;\r\nmargin-left:21.0pt;margin-bottom:.0001pt;text-align:justify;text-indent:36.0pt;\r\nline-height:normal\"><span style=\"font-size:12.0pt;font-family:&quot;Arial&quot;,&quot;sans-serif&quot;;\r\nmso-fareast-font-family:&quot;Times New Roman&quot;;color:black\">Planet Padel adalah\r\nsebuah gedung olahraga yang menyediakan jasa persewaan lapangan padel dan\r\nperalatan gym. Planet Padel berada di <a href=\"https://maps.app.goo.gl/RXBddizTmeYshtZL9\" target=\"_blank\"><span style=\"color: black;\">jalan\r\nSisingamangaraja 2B Semarang</span></a>, Jawa Tengah. Planet Padel berada di\r\nbawah manajemen PT Inti Harapan Sejahtera, Semarang. Dalam memudahkan manajemen\r\npersewaan dan pemasaran terkhusus pada penyewaan lapangan badmininton, PT HIS menggunakan\r\naplikasi web <a href=\"https://gelorasports.com/\">https://gelorasports.com/</a>.\r\n</span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin-top:0cm;margin-right:0cm;margin-bottom:0cm;\r\nmargin-left:21.0pt;margin-bottom:.0001pt;text-align:justify;text-indent:36.0pt;\r\nline-height:normal\"><span style=\"font-size:12.0pt;font-family:&quot;Arial&quot;,&quot;sans-serif&quot;;\r\nmso-fareast-font-family:&quot;Times New Roman&quot;;color:black\">Di dalam penggunaan\r\naplikasi web ini, pengguna diminta untuk mendaftarkan data nama, email dan\r\ntelepon. Sehingga, diperlukan sebuah kebijakan privasi (<i>provicy policy)</i>. Dalam dokumen ini, kami akan menjelaskan kebijakan\r\nprivasi tersebut.</span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin-top:0cm;margin-right:0cm;margin-bottom:0cm;\r\nmargin-left:21.0pt;margin-bottom:.0001pt;text-align:justify;text-indent:36.0pt;\r\nline-height:normal\"><span style=\"font-size:12.0pt;font-family:&quot;Arial&quot;,&quot;sans-serif&quot;;\r\nmso-fareast-font-family:&quot;Times New Roman&quot;;color:black\">&nbsp;</span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin-bottom:0cm;margin-bottom:.0001pt;text-align:\r\njustify;line-height:normal\"><span style=\"font-size:12.0pt;font-family:&quot;Arial&quot;,&quot;sans-serif&quot;;\r\nmso-fareast-font-family:&quot;Times New Roman&quot;;color:black\">2.&nbsp;&nbsp; Kebijakan Privasi dan Data Pribadi</span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin-top:0cm;margin-right:0cm;margin-bottom:0cm;\r\nmargin-left:21.0pt;margin-bottom:.0001pt;text-align:justify;text-indent:36.0pt;\r\nline-height:normal\"><span style=\"font-size:12.0pt;font-family:&quot;Arial&quot;,&quot;sans-serif&quot;;\r\nmso-fareast-font-family:&quot;Times New Roman&quot;;color:black\">Kebijakan privasi adalah\r\npernyataan atau dokumen hukum (dalam hukum privasi) yang mengungkapkan beberapa\r\natau semua cara suatu pihak mengumpulkan, menggunakan, mengungkapkan, dan\r\nmengelola data pelanggan atau klien. Informasi pribadi dapat berupa apa saja\r\nyang dapat digunakan untuk mengidentifikasi seseorang, tidak terbatas pada\r\nnama, alamat, tanggal lahir, status perkawinan, informasi kontak, masalah ID,\r\ndan tanggal kedaluwarsa, catatan keuangan, informasi kredit, riwayat kesehatan,\r\ndi mana seseorang melakukan perjalanan, dan niat untuk memperoleh barang dan\r\njasa (Wikipedia).</span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin-top:0cm;margin-right:0cm;margin-bottom:0cm;\r\nmargin-left:21.0pt;margin-bottom:.0001pt;text-align:justify;text-indent:36.0pt;\r\nline-height:normal\"><span style=\"font-size:12.0pt;font-family:&quot;Arial&quot;,&quot;sans-serif&quot;;\r\nmso-fareast-font-family:&quot;Times New Roman&quot;;color:black\">Menurut Kominfo, data pribadi\r\nadalah data perseorangan tertentu yang disimpan, dirawat, dan dijaga kebenaran\r\nserta dilindungi kerahasiaannya. Perlindungan data pribadi merupakan salah satu\r\nhak asasi manusia yang merupakan bagian dari perlindungan diri pribadi.\r\nPerlindungan data pribadi ditujukan untuk menjamin hak warga negara atas\r\nperlindungan diri pribadi dan menumbuhkan kesadaran masyarakat serta menjamin\r\npengakuan dan penghormatan atas pentingnya perlindungan data pribadi.</span><span style=\"font-size:12.0pt;mso-ascii-font-family:Calibri;mso-fareast-font-family:\r\n&quot;Times New Roman&quot;;mso-hansi-font-family:Calibri;mso-bidi-font-family:Calibri;\r\ncolor:black\"></span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin-top:0cm;margin-right:0cm;margin-bottom:0cm;\r\nmargin-left:21.0pt;margin-bottom:.0001pt;text-align:justify;text-indent:36.0pt;\r\nline-height:normal\"><span style=\"font-size:12.0pt;mso-ascii-font-family:Calibri;\r\nmso-fareast-font-family:&quot;Times New Roman&quot;;mso-hansi-font-family:Calibri;\r\nmso-bidi-font-family:Calibri;color:black\">&nbsp;</span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin-bottom:0cm;margin-bottom:.0001pt;text-align:\r\njustify;line-height:normal\"><span style=\"font-size:12.0pt;font-family:&quot;Arial&quot;,&quot;sans-serif&quot;;\r\nmso-fareast-font-family:&quot;Times New Roman&quot;;color:black\">3.&nbsp;&nbsp; Informasi yang Kami Kumpulkan</span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin-top:0cm;margin-right:0cm;margin-bottom:0cm;\r\nmargin-left:21.0pt;margin-bottom:.0001pt;text-align:justify;text-indent:36.0pt;\r\nline-height:normal\"><span style=\"font-size:12.0pt;font-family:&quot;Arial&quot;,&quot;sans-serif&quot;;\r\nmso-fareast-font-family:&quot;Times New Roman&quot;;color:black\">Untuk menggunakan\r\naplikasi <a href=\"https://gelorasports.com/\">https://gelorasports.com/</a>,\r\nkami mensyaratkan beberapa data untuk dimasukkan ke basis data kami antara\r\nlain: email google, nama, dan no telepon. Adapun, kami menggunakan data\r\ntersebut untuk:</span></p>\r\n\r\n<p class=\"MsoListParagraphCxSpFirst\" style=\"margin-top:0cm;margin-right:0cm;\r\nmargin-bottom:0cm;margin-left:75.0pt;margin-bottom:.0001pt;mso-add-space:auto;\r\ntext-align:justify;text-indent:-18.0pt;line-height:normal;mso-list:l0 level1 lfo1\"><span style=\"font-size:12.0pt;font-family:&quot;Arial&quot;,&quot;sans-serif&quot;;mso-fareast-font-family:\r\nArial;color:black\">-<span style=\"font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-variant-position: normal; font-stretch: normal; font-size: 7pt; line-height: normal; font-family: &quot;Times New Roman&quot;;\">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;\r\n</span></span><span style=\"font-size:12.0pt;font-family:&quot;Arial&quot;,&quot;sans-serif&quot;;\r\nmso-fareast-font-family:&quot;Times New Roman&quot;;color:black\">Email google untuk digunakan\r\ndalam fitur google login. Hanya pemilik akun google saja yang terotentifikasi\r\ndan bisa masuk ke aplikasi ini. Tujuan penggunaan google login adalah untuk\r\nmemudahkan pengguna untuk menggunakan aplikasi penyewaan lapangan padel\r\nkami.</span></p>\r\n\r\n<p class=\"MsoListParagraphCxSpMiddle\" style=\"margin-top:0cm;margin-right:0cm;\r\nmargin-bottom:0cm;margin-left:75.0pt;margin-bottom:.0001pt;mso-add-space:auto;\r\ntext-align:justify;text-indent:-18.0pt;line-height:normal;mso-list:l0 level1 lfo1\"><span style=\"font-size:12.0pt;font-family:&quot;Arial&quot;,&quot;sans-serif&quot;;mso-fareast-font-family:\r\nArial;color:black\">-<span style=\"font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-variant-position: normal; font-stretch: normal; font-size: 7pt; line-height: normal; font-family: &quot;Times New Roman&quot;;\">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;\r\n</span></span><span style=\"font-size:12.0pt;font-family:&quot;Arial&quot;,&quot;sans-serif&quot;;\r\nmso-fareast-font-family:&quot;Times New Roman&quot;;color:black\">Nama dan no telepon\r\ndigunakan untuk menjadi data member dan penyewa lapangan kami. Sehingga kami\r\ndapat berkomunikasi dengan penyewa berkaitan dengan jadwal yang ada.</span></p>\r\n\r\n<p class=\"MsoListParagraphCxSpLast\" style=\"margin-top:0cm;margin-right:0cm;\r\nmargin-bottom:0cm;margin-left:75.0pt;margin-bottom:.0001pt;mso-add-space:auto;\r\ntext-align:justify;line-height:normal\"><span style=\"font-size:12.0pt;\r\nfont-family:&quot;Arial&quot;,&quot;sans-serif&quot;;mso-fareast-font-family:&quot;Times New Roman&quot;;\r\ncolor:black\">&nbsp;</span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin-top:0cm;margin-right:0cm;margin-bottom:0cm;\r\nmargin-left:21.3pt;margin-bottom:.0001pt;text-align:justify;text-indent:35.7pt;\r\nline-height:normal\"><span style=\"font-size:12.0pt;font-family:&quot;Arial&quot;,&quot;sans-serif&quot;;\r\nmso-fareast-font-family:&quot;Times New Roman&quot;;color:black\">Karena pentingnya\r\nbeberapa data tersebut, kami berharap Anda setuju untuk memberikan data yang\r\nvalid dan akurat. Jika diketemukan data yang tidak valid dan akurat, Anda\r\nberkewajiban untuk memperbaiki dan atau berkomunikasi dengan pihak manajemen. </span><span style=\"font-size:12.0pt;mso-ascii-font-family:Calibri;mso-fareast-font-family:\r\n&quot;Times New Roman&quot;;mso-hansi-font-family:Calibri;mso-bidi-font-family:Calibri;\r\ncolor:black\"></span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin-top:0cm;margin-right:0cm;margin-bottom:0cm;\r\nmargin-left:21.0pt;margin-bottom:.0001pt;text-align:justify;text-indent:36.0pt;\r\nline-height:normal\"><span style=\"font-size:12.0pt;font-family:&quot;Arial&quot;,&quot;sans-serif&quot;;\r\nmso-fareast-font-family:&quot;Times New Roman&quot;;color:black\">&nbsp;</span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin-top:0cm;margin-right:0cm;margin-bottom:0cm;\r\nmargin-left:21.0pt;margin-bottom:.0001pt;text-align:justify;text-indent:-18.0pt;\r\nline-height:normal\"><span style=\"font-size:12.0pt;font-family:&quot;Arial&quot;,&quot;sans-serif&quot;;\r\nmso-fareast-font-family:&quot;Times New Roman&quot;;color:black\">4. &nbsp;&nbsp;Keamanan Data Pribadi Anda</span><span style=\"font-size:12.0pt;mso-ascii-font-family:Calibri;mso-fareast-font-family:\r\n&quot;Times New Roman&quot;;mso-hansi-font-family:Calibri;mso-bidi-font-family:Calibri;\r\ncolor:black\"></span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin-top:0cm;margin-right:0cm;margin-bottom:0cm;\r\nmargin-left:21.0pt;margin-bottom:.0001pt;text-align:justify;text-indent:35.7pt;\r\nline-height:normal\"><span style=\"font-size:12.0pt;font-family:&quot;Arial&quot;,&quot;sans-serif&quot;;\r\nmso-fareast-font-family:&quot;Times New Roman&quot;;color:black\">Kerahasiaan Data Pribadi\r\nanda adalah hal yang terpenting bagi kami. Kami akan memberlakukan upaya\r\nterbaik untuk melindungi dan mengamankan data dan Informasi Pribadi anda dari\r\nakses, pengumpulan, penggunaan atau pengungkapan oleh orang-orang yang tidak\r\nberwenang dan dari pengolahan yang bertentangan dengan hukum, kehilangan yang\r\ntidak disengaja, pemusnahan dan kerusakan atau risiko serupa. Dengan\r\npemanfaatan google login (bukan login biasa), kami harapkan proses otentifikasi\r\ndata berjalan dalam tingkat keamanan yang lebih baik. Untuk data-data pengguna\r\nyang kami anggap tidak valid, tidak akurat dan berpotensi mengganggu akan kami\r\nnon-aktifkan dan atau kami hapus serta kami laporan ke pihak yang berwenang. </span></p>\r\n\r\n<p class=\"MsoNormal\" style=\"margin-top:0cm;margin-right:0cm;margin-bottom:0cm;\r\nmargin-left:21.0pt;margin-bottom:.0001pt;text-align:justify;text-indent:35.7pt;\r\nline-height:normal\"><span style=\"font-size:12.0pt;font-family:&quot;Arial&quot;,&quot;sans-serif&quot;;\r\nmso-fareast-font-family:&quot;Times New Roman&quot;;color:black\">Dengan demikian, kami\r\nberharap persetujuan dari pengguna untuk berbagi informasi pribadi kepada kami.\r\nKami berkomitmen untuk bersama-sama saling menjaga informasi tersebut dalam\r\nkoridor pelayanan kami terhadap Anda.</span></p>','<ol><li style=\"text-align: justify;\"><span style=\"font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-variant-position: normal; font-stretch: normal; font-size: 7pt; line-height: normal; font-family: &quot;Times New Roman&quot;;\">&nbsp;&nbsp;</span>Berdasarkan\r\nkeputusan manajemen PT Inti Harapan Sejahtera, pengguna yang sudah memesan dan\r\nmembayar lapangan padel, tidak dapat melakukan pembatalan dan meminta\r\nrefund uang pembayaran.</li><li style=\"text-align: justify;\">Jika\r\nterjadi salah pemesanan atau karena satu dan lain hal, pengguna dapat\r\nmengajukan pemindahan jadwal ke waktu lain (dengan catatan waktu yang dituju\r\nmasih kosong). Pengguna dapat berkomunikasi ke nomor yang sudah tertera di Web.\r\nCatatan: pengguna wajib menggunakan nomor yang sudah didaftarkan.</li><li style=\"text-align: justify;\">Return\r\ndan Refund terjadi jika dan hanya jika, dikarenakan 1 dan lain hal, lapangan\r\ntidak dapat digunakan pada waktu atau jadwal yang sudah dipesan oleh pengguna. Adapun\r\npihak manajemen akan menghubungi pengguna terkait teknis return dan refurn uang\r\nsewa.</li></ol>','<ol><li style=\"text-align: justify;\">Jika pengguna sudah memilih\r\njadwal, namun dalam 10 menit tidak melakukan pembayaran, maka jadwal dapat\r\ndigunakan oleh orang lain.</li><li style=\"text-align: justify;\">Tidak ada refund jika jadwal yang\r\nsudah dipesan dan dibayarkan batal.</li><li style=\"text-align: justify;\">Jadwal yang sudah dipilih dan\r\ndibayar, tidak dapat dibatalkan. Kecuali, dengan alasan yang jelas, pengguna\r\ndapat berkomunikasi dengan manajemen untuk pemindahan waktu penyewaan, dengan\r\ncatatan jika dan hanya jika jadwal yang dituju masih kosong.</li><li style=\"text-align: justify;\">Jika oleh karena satu dan lain\r\nhal lapangan tidak bisa dipakai, maka pengguna yang sudah menyewa dan membayar pemesanan\r\npada waktu terkait, akan dihubungi oleh manajemen untuk pemindahan waktu\r\npeminjaman atau bahkan refund.</li></ol>','2023-11-21 14:47:45','2023-11-21 15:53:55');
/*!40000 ALTER TABLE `legals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `people`
--

LOCK TABLES `people` WRITE;
/*!40000 ALTER TABLE `people` DISABLE KEYS */;
INSERT INTO `people` (`id`, `user_id`, `name`, `address`, `phone`, `note`, `image`, `is_active`, `created_at`, `updated_at`) VALUES (1,1,'1',NULL,'2','4','upload/inventories/DXxzBTfIhJ3xy9k4MXzumUEvR8YvMZgh8J7hqltW.jpg','1','2023-04-16 05:38:01','2023-04-15 22:38:01');
/*!40000 ALTER TABLE `people` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `questions`
--

LOCK TABLES `questions` WRITE;
/*!40000 ALTER TABLE `questions` DISABLE KEYS */;
INSERT INTO `questions` (`id`, `user_id`, `question`, `answer`, `index`, `is_published`, `created_at`, `updated_at`) VALUES (1,4,'Cara Memesan','Untuk Planet Padel Padel, pemesanan dan pembayaran dapat dilakukan langsung via web dengan memilih gedung terlebih dahulu.\r\n\r\nUntuk Planet Padel Gym bisa langsung ke lokasi kami untuk mendaftar.',0,'1','2023-10-31 03:52:46','2023-10-31 10:52:46');
INSERT INTO `questions` (`id`, `user_id`, `question`, `answer`, `index`, `is_published`, `created_at`, `updated_at`) VALUES (2,4,'Berapa biaya peminjaman lapangan padel','Pada pukul 07:00-16:00 adalah Rp 55.000,- ; pada pukul 16:00-22:00 adalah Rp. 70.000,-',1,'1','2023-10-31 03:48:41','2023-10-31 10:48:41');
/*!40000 ALTER TABLE `questions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `receipts`
--

LOCK TABLES `receipts` WRITE;
/*!40000 ALTER TABLE `receipts` DISABLE KEYS */;
/*!40000 ALTER TABLE `receipts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `schedules`
--

LOCK TABLES `schedules` WRITE;
/*!40000 ALTER TABLE `schedules` DISABLE KEYS */;
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (1,4,1,2,1,0,'0','2023-10-30 22:35:36','2023-10-31 05:35:36');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (2,4,1,2,2,0,'0','2023-10-30 22:35:36','2023-10-31 05:35:36');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (3,4,1,2,3,0,'0','2023-10-30 22:35:36','2023-10-31 05:35:36');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (4,4,1,2,4,0,'0','2023-10-30 22:35:36','2023-10-31 05:35:36');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (5,4,1,2,5,0,'0','2023-10-30 22:35:36','2023-10-31 05:35:36');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (6,4,1,2,6,0,'0','2023-10-30 22:35:36','2023-10-31 05:35:36');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (7,4,1,2,7,0,'0','2023-10-30 22:35:36','2023-10-31 05:35:36');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (8,4,1,2,8,55000,'1','2023-10-26 09:27:49','2023-10-26 16:27:49');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (9,4,1,2,9,55000,'1','2023-10-26 09:27:49','2023-10-26 16:27:49');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (10,4,1,2,10,55000,'1','2023-10-26 09:27:49','2023-10-26 16:27:49');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (11,4,1,2,11,55000,'1','2023-10-26 09:27:49','2023-10-26 16:27:49');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (12,4,1,2,12,55000,'1','2023-10-26 09:27:49','2023-10-26 16:27:49');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (13,4,1,2,13,55000,'1','2023-10-26 09:27:49','2023-10-26 16:27:49');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (14,4,1,2,14,55000,'1','2023-10-26 09:27:49','2023-10-26 16:27:49');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (15,4,1,2,15,55000,'1','2023-10-26 09:27:49','2023-10-26 16:27:49');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (16,4,1,2,16,55000,'1','2023-10-26 09:27:49','2023-10-26 16:27:49');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (17,4,1,2,17,70000,'1','2023-10-26 09:27:49','2023-10-26 16:27:49');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (18,4,1,2,18,70000,'1','2023-10-26 09:27:49','2023-10-26 16:27:49');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (19,4,1,2,19,70000,'1','2023-10-26 09:27:49','2023-10-26 16:27:49');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (20,4,1,2,20,70000,'1','2023-10-26 09:27:49','2023-10-26 16:27:49');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (21,4,1,2,21,70000,'1','2023-10-26 09:27:49','2023-10-26 16:27:49');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (22,4,1,2,22,70000,'1','2023-10-26 09:27:49','2023-10-26 16:27:49');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (23,4,1,2,23,70000,'0','2023-10-30 22:42:09','2023-10-31 05:42:09');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (24,4,1,2,24,0,'0','2023-10-30 22:35:36','2023-10-31 05:35:36');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (25,4,1,1,24,0,'0','2023-10-30 22:35:22','2023-10-31 05:35:22');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (26,4,1,1,1,0,'0','2023-10-30 22:35:22','2023-10-31 05:35:22');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (27,4,1,1,2,0,'0','2023-10-30 22:35:22','2023-10-31 05:35:22');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (28,4,1,1,3,0,'0','2023-10-30 22:35:22','2023-10-31 05:35:22');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (29,4,1,1,4,0,'0','2023-10-30 22:35:22','2023-10-31 05:35:22');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (30,4,1,1,5,0,'0','2023-10-30 22:35:22','2023-10-31 05:35:22');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (31,4,1,1,6,0,'0','2023-10-30 22:35:22','2023-10-31 05:35:22');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (32,4,1,1,7,0,'0','2023-10-30 22:35:22','2023-10-31 05:35:22');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (33,4,1,1,8,55000,'1','2023-10-26 09:26:52','2023-10-26 16:26:52');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (34,4,1,1,9,55000,'1','2023-10-26 09:26:52','2023-10-26 16:26:52');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (35,4,1,1,10,55000,'1','2023-10-26 09:26:52','2023-10-26 16:26:52');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (36,4,1,1,11,55000,'1','2023-10-26 09:26:52','2023-10-26 16:26:52');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (37,4,1,1,12,55000,'1','2023-10-26 09:26:52','2023-10-26 16:26:52');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (38,4,1,1,13,55000,'1','2023-10-26 09:26:52','2023-10-26 16:26:52');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (39,4,1,1,14,55000,'1','2023-10-26 09:26:52','2023-10-26 16:26:52');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (40,4,1,1,15,55000,'1','2023-10-26 09:26:52','2023-10-26 16:26:52');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (41,4,1,1,16,55000,'1','2023-10-26 09:26:52','2023-10-26 16:26:52');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (42,4,1,1,17,70000,'1','2023-10-26 09:26:52','2023-10-26 16:26:52');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (43,4,1,1,18,70000,'1','2023-10-26 09:26:52','2023-10-26 16:26:52');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (44,4,1,1,19,70000,'1','2023-10-26 09:26:52','2023-10-26 16:26:52');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (45,4,1,1,20,70000,'1','2023-10-26 09:26:52','2023-10-26 16:26:52');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (46,4,1,1,21,70000,'1','2023-10-26 09:26:52','2023-10-26 16:26:52');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (47,4,1,1,22,70000,'1','2023-10-26 09:26:52','2023-10-26 16:26:52');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (48,4,1,1,23,0,'0','2023-10-31 03:32:04','2023-10-31 10:32:04');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (49,4,1,3,1,0,'0','2023-10-30 22:35:48','2023-10-31 05:35:48');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (50,4,1,3,2,0,'0','2023-10-30 22:35:48','2023-10-31 05:35:48');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (51,4,1,3,3,0,'0','2023-10-30 22:35:48','2023-10-31 05:35:48');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (52,4,1,3,4,0,'0','2023-10-30 22:35:48','2023-10-31 05:35:48');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (53,4,1,3,5,0,'0','2023-10-30 22:35:48','2023-10-31 05:35:48');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (54,4,1,3,6,0,'0','2023-10-30 22:35:48','2023-10-31 05:35:48');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (55,4,1,3,7,0,'0','2023-10-30 22:35:48','2023-10-31 05:35:48');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (56,4,1,3,8,55000,'1','2023-10-26 09:28:39','2023-10-26 16:28:39');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (57,4,1,3,9,55000,'1','2023-10-26 09:28:39','2023-10-26 16:28:39');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (58,4,1,3,10,55000,'1','2023-10-26 09:28:39','2023-10-26 16:28:39');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (59,4,1,3,11,55000,'1','2023-10-26 09:28:39','2023-10-26 16:28:39');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (60,4,1,3,12,55000,'1','2023-10-26 09:28:39','2023-10-26 16:28:39');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (61,4,1,3,13,55000,'1','2023-10-26 09:28:39','2023-10-26 16:28:39');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (62,4,1,3,14,55000,'1','2023-10-26 09:28:39','2023-10-26 16:28:39');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (63,4,1,3,15,55000,'1','2023-10-26 09:28:39','2023-10-26 16:28:39');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (64,4,1,3,16,55000,'1','2023-10-26 09:28:39','2023-10-26 16:28:39');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (65,4,1,3,17,70000,'1','2023-10-26 09:28:39','2023-10-26 16:28:39');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (66,4,1,3,18,70000,'1','2023-10-26 09:28:39','2023-10-26 16:28:39');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (67,4,1,3,19,70000,'1','2023-10-26 09:28:39','2023-10-26 16:28:39');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (68,4,1,3,20,70000,'1','2023-10-26 09:28:39','2023-10-26 16:28:39');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (69,4,1,3,21,70000,'1','2023-10-26 09:28:39','2023-10-26 16:28:39');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (70,4,1,3,22,70000,'1','2023-10-26 09:28:39','2023-10-26 16:28:39');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (71,4,1,3,23,70000,'0','2023-10-30 22:42:15','2023-10-31 05:42:15');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (72,4,1,3,24,0,'0','2023-10-30 22:35:48','2023-10-31 05:35:48');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (73,4,1,4,1,0,'0','2023-10-30 22:35:59','2023-10-31 05:35:59');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (74,4,1,4,2,0,'0','2023-10-30 22:35:59','2023-10-31 05:35:59');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (75,4,1,4,3,0,'0','2023-10-30 22:35:59','2023-10-31 05:35:59');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (76,4,1,4,4,0,'0','2023-10-30 22:35:59','2023-10-31 05:35:59');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (77,4,1,4,5,0,'0','2023-10-30 22:35:59','2023-10-31 05:35:59');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (78,4,1,4,6,0,'0','2023-10-30 22:35:59','2023-10-31 05:35:59');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (79,4,1,4,7,0,'0','2023-10-30 22:35:59','2023-10-31 05:35:59');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (80,4,1,4,8,55000,'1','2023-10-26 09:29:33','2023-10-26 16:29:33');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (81,4,1,4,9,55000,'1','2023-10-26 09:29:33','2023-10-26 16:29:33');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (82,4,1,4,10,55000,'1','2023-10-26 09:29:33','2023-10-26 16:29:33');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (83,4,1,4,11,55000,'1','2023-10-26 09:29:33','2023-10-26 16:29:33');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (84,4,1,4,12,55000,'1','2023-10-26 09:29:33','2023-10-26 16:29:33');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (85,4,1,4,13,55000,'1','2023-10-26 09:29:33','2023-10-26 16:29:33');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (86,4,1,4,14,55000,'1','2023-10-26 09:29:33','2023-10-26 16:29:33');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (87,4,1,4,15,55000,'1','2023-10-26 09:29:33','2023-10-26 16:29:33');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (88,4,1,4,16,55000,'1','2023-10-26 09:29:33','2023-10-26 16:29:33');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (89,4,1,4,17,70000,'1','2023-10-26 09:29:33','2023-10-26 16:29:33');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (90,4,1,4,18,70000,'1','2023-10-26 09:29:33','2023-10-26 16:29:33');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (91,4,1,4,19,70000,'1','2023-10-26 09:29:33','2023-10-26 16:29:33');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (92,4,1,4,20,70000,'1','2023-10-26 09:29:33','2023-10-26 16:29:33');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (93,4,1,4,21,70000,'1','2023-10-26 09:29:33','2023-10-26 16:29:33');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (94,4,1,4,22,70000,'1','2023-10-26 09:29:33','2023-10-26 16:29:33');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (95,4,1,4,23,70000,'0','2023-10-30 22:42:20','2023-10-31 05:42:20');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (96,4,1,4,24,0,'0','2023-10-30 22:35:59','2023-10-31 05:35:59');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (97,4,1,5,1,0,'0','2023-10-30 22:36:10','2023-10-31 05:36:10');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (98,4,1,5,2,0,'0','2023-10-30 22:36:10','2023-10-31 05:36:10');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (99,4,1,5,3,0,'0','2023-10-30 22:36:10','2023-10-31 05:36:10');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (100,4,1,5,4,0,'0','2023-10-30 22:36:10','2023-10-31 05:36:10');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (101,4,1,5,5,0,'0','2023-10-30 22:36:10','2023-10-31 05:36:10');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (102,4,1,5,6,0,'0','2023-10-30 22:36:10','2023-10-31 05:36:10');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (103,4,1,5,7,0,'0','2023-10-30 22:36:10','2023-10-31 05:36:10');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (104,4,1,5,8,55000,'1','2023-10-26 09:30:16','2023-10-26 16:30:16');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (105,4,1,5,9,55000,'1','2023-10-26 09:30:16','2023-10-26 16:30:16');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (106,4,1,5,10,55000,'1','2023-10-26 09:30:16','2023-10-26 16:30:16');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (107,4,1,5,11,55000,'1','2023-10-26 09:30:16','2023-10-26 16:30:16');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (108,4,1,5,12,55000,'1','2023-10-26 09:30:16','2023-10-26 16:30:16');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (109,4,1,5,13,55000,'1','2023-10-26 09:30:16','2023-10-26 16:30:16');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (110,4,1,5,14,55000,'1','2023-10-26 09:30:16','2023-10-26 16:30:16');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (111,4,1,5,15,55000,'1','2023-10-26 09:30:16','2023-10-26 16:30:16');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (112,4,1,5,16,55000,'1','2023-10-26 09:30:16','2023-10-26 16:30:16');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (113,4,1,5,17,70000,'1','2023-10-26 09:30:16','2023-10-26 16:30:16');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (114,4,1,5,18,70000,'1','2023-10-26 09:30:16','2023-10-26 16:30:16');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (115,4,1,5,19,70000,'1','2023-10-26 09:30:16','2023-10-26 16:30:16');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (116,4,1,5,20,70000,'1','2023-10-26 09:30:16','2023-10-26 16:30:16');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (117,4,1,5,21,70000,'1','2023-10-26 09:30:16','2023-10-26 16:30:16');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (118,4,1,5,22,70000,'1','2023-10-26 09:30:16','2023-10-26 16:30:16');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (119,4,1,5,23,70000,'0','2023-10-30 22:42:26','2023-10-31 05:42:26');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (120,4,1,5,24,0,'0','2023-10-30 22:36:10','2023-10-31 05:36:10');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (121,4,1,6,1,0,'0','2023-10-30 22:36:20','2023-10-31 05:36:20');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (122,4,1,6,2,0,'0','2023-10-30 22:36:20','2023-10-31 05:36:20');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (123,4,1,6,3,0,'0','2023-10-30 22:36:20','2023-10-31 05:36:20');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (124,4,1,6,4,0,'0','2023-10-30 22:36:20','2023-10-31 05:36:20');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (125,4,1,6,5,0,'0','2023-10-30 22:36:20','2023-10-31 05:36:20');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (126,4,1,6,6,0,'0','2023-10-30 22:36:20','2023-10-31 05:36:20');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (127,4,1,6,7,0,'0','2023-10-30 22:36:20','2023-10-31 05:36:20');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (128,4,1,6,8,55000,'1','2023-10-26 09:31:07','2023-10-26 16:31:07');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (129,4,1,6,9,55000,'1','2023-10-26 09:31:07','2023-10-26 16:31:07');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (130,4,1,6,10,55000,'1','2023-10-26 09:31:07','2023-10-26 16:31:07');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (131,4,1,6,11,55000,'1','2023-10-26 09:31:07','2023-10-26 16:31:07');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (132,4,1,6,12,55000,'1','2023-10-26 09:31:07','2023-10-26 16:31:07');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (133,4,1,6,13,55000,'1','2023-10-26 09:31:07','2023-10-26 16:31:07');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (134,4,1,6,14,55000,'1','2023-10-26 09:31:07','2023-10-26 16:31:07');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (135,4,1,6,15,55000,'1','2023-10-26 09:31:07','2023-10-26 16:31:07');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (136,4,1,6,16,55000,'1','2023-10-26 09:31:07','2023-10-26 16:31:07');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (137,4,1,6,17,70000,'1','2023-10-26 09:31:07','2023-10-26 16:31:07');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (138,4,1,6,18,70000,'1','2023-10-26 09:31:07','2023-10-26 16:31:07');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (139,4,1,6,19,70000,'1','2023-10-26 09:31:07','2023-10-26 16:31:07');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (140,4,1,6,20,70000,'1','2023-10-26 09:31:07','2023-10-26 16:31:07');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (141,4,1,6,21,70000,'1','2023-10-26 09:31:07','2023-10-26 16:31:07');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (142,4,1,6,22,70000,'1','2023-10-26 09:31:07','2023-10-26 16:31:07');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (143,4,1,6,23,70000,'0','2023-10-30 22:42:31','2023-10-31 05:42:31');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (144,4,1,6,24,0,'0','2023-10-30 22:36:20','2023-10-31 05:36:20');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (313,4,1,7,1,0,'0','2023-10-30 22:36:34','2023-10-31 05:36:34');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (314,4,1,7,2,0,'0','2023-10-30 22:36:34','2023-10-31 05:36:34');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (315,4,1,7,3,0,'0','2023-10-30 22:36:34','2023-10-31 05:36:34');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (316,4,1,7,4,0,'0','2023-10-30 22:36:34','2023-10-31 05:36:34');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (317,4,1,7,5,0,'0','2023-10-30 22:36:34','2023-10-31 05:36:34');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (318,4,1,7,6,0,'0','2023-10-30 22:36:34','2023-10-31 05:36:34');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (319,4,1,7,7,0,'0','2023-10-30 22:36:34','2023-10-31 05:36:34');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (320,4,1,7,8,55000,'1','2023-10-26 09:32:15','2023-10-26 16:32:15');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (321,4,1,7,9,55000,'1','2023-10-26 09:32:15','2023-10-26 16:32:15');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (322,4,1,7,10,55000,'1','2023-10-26 09:32:15','2023-10-26 16:32:15');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (323,4,1,7,11,55000,'1','2023-10-26 09:32:15','2023-10-26 16:32:15');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (324,4,1,7,12,55000,'1','2023-10-26 09:32:15','2023-10-26 16:32:15');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (325,4,1,7,13,55000,'1','2023-10-26 09:32:15','2023-10-26 16:32:15');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (326,4,1,7,14,55000,'1','2023-10-26 09:32:15','2023-10-26 16:32:15');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (327,4,1,7,15,55000,'1','2023-10-26 09:32:15','2023-10-26 16:32:15');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (328,4,1,7,16,55000,'1','2023-10-26 09:32:15','2023-10-26 16:32:15');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (329,4,1,7,17,70000,'1','2023-10-26 09:32:15','2023-10-26 16:32:15');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (330,4,1,7,18,70000,'1','2023-10-26 09:32:15','2023-10-26 16:32:15');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (331,4,1,7,19,70000,'1','2023-10-26 09:32:15','2023-10-26 16:32:15');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (332,4,1,7,20,70000,'1','2023-10-26 09:32:15','2023-10-26 16:32:15');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (333,4,1,7,21,70000,'1','2023-10-26 09:32:15','2023-10-26 16:32:15');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (334,4,1,7,22,70000,'1','2023-10-26 09:32:15','2023-10-26 16:32:15');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (335,4,1,7,23,70000,'0','2023-10-30 22:42:37','2023-10-31 05:42:37');
INSERT INTO `schedules` (`id`, `user_id`, `court_id`, `operational_day_id`, `operational_time_id`, `price`, `is_active`, `created_at`, `updated_at`) VALUES (336,4,1,7,24,0,'0','2023-10-30 22:36:34','2023-10-31 05:36:34');
/*!40000 ALTER TABLE `schedules` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `receipt_details`
--

LOCK TABLES `receipt_details` WRITE;
/*!40000 ALTER TABLE `receipt_details` DISABLE KEYS */;
/*!40000 ALTER TABLE `receipt_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `temp_booking_details`
--

LOCK TABLES `temp_booking_details` WRITE;
/*!40000 ALTER TABLE `temp_booking_details` DISABLE KEYS */;
/*!40000 ALTER TABLE `temp_booking_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `weekly_booking_details`
--

LOCK TABLES `weekly_booking_details` WRITE;
/*!40000 ALTER TABLE `weekly_booking_details` DISABLE KEYS */;
/*!40000 ALTER TABLE `weekly_booking_details` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-02 16:49:54
