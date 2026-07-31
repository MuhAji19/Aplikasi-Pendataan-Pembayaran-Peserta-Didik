-- Server version	8.0.41

-- Database : sistem_data_tk
-- Project  : Aplikasi Pendataan Pembayaran Peserta Didik
-- Author   : Muhammad Mujiburochman

--
-- Table structure for table `history_transaksi`
--

DROP TABLE IF EXISTS `history_transaksi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `history_transaksi` (
  `id_history` int NOT NULL AUTO_INCREMENT,
  `id_transaksi` bigint NOT NULL,
  `id_user` int NOT NULL,
  `aksi` enum('Tambah','Update') NOT NULL,
  `kode_transaksi_lama` varchar(50) DEFAULT NULL,
  `nama_siswa_lama` varchar(100) DEFAULT NULL,
  `kelas_lama` varchar(10) DEFAULT NULL,
  `jenis_pembayaran_lama` varchar(50) DEFAULT NULL,
  `nominal_sebelumnya` decimal(15,2) DEFAULT NULL,
  `status_sebelumnya` varchar(10) DEFAULT NULL,
  `waktu_aksi` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `keterangan` text,
  `kode_transaksi_baru` varchar(50) DEFAULT NULL,
  `nama_siswa_baru` varchar(100) DEFAULT NULL,
  `kelas_baru` varchar(10) DEFAULT NULL,
  `jenis_pembayaran_baru` varchar(50) DEFAULT NULL,
  `nominal_baru` decimal(15,2) DEFAULT NULL,
  `status_baru` varchar(10) DEFAULT NULL,
  `sumber` varchar(20) DEFAULT NULL,
  `field_diubah` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_history`),
  KEY `id_transaksi` (`id_transaksi`),
  KEY `id_user` (`id_user`),
  CONSTRAINT `history_transaksi_ibfk_1` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi_pembayaran` (`id_transaksi`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `history_transaksi_ibfk_2` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `history_transaksi`
--

LOCK TABLES `history_transaksi` WRITE;
/*!40000 ALTER TABLE `history_transaksi` DISABLE KEYS */;
INSERT INTO `history_transaksi` VALUES (1,1,2,'Tambah',NULL,NULL,NULL,NULL,NULL,NULL,'2026-06-30 20:21:13','Menambahkan transaksi baru','TRX-20260630-0001','Mentari','TK-B2','SPP',95000.00,'Lunas','Transaksi',NULL),(2,2,2,'Tambah',NULL,NULL,NULL,NULL,NULL,NULL,'2026-06-30 20:22:13','Menambahkan transaksi baru',NULL,'Gilbert','TK-B1','SPP',95000.00,'Belum','Transaksi',NULL),(3,2,2,'Update',NULL,'Gilbert','TK-B1','SPP',95000.00,'Belum','2026-06-30 20:22:59','Update transaksi','TRX-20260630-0002','Gilbert','TK-B1','Kas',10000.00,'Lunas','Transaksi','Jenis, Nominal, Status'),(4,2,2,'Update','TRX-20260630-0002','Gilbert','TK-B1','Kas',10000.00,'Lunas','2026-06-30 20:24:54','Update transaksi',NULL,'Gilbert','TK-B1','Kas',10000.00,'Belum','Transaksi','Status'),(5,3,2,'Tambah',NULL,NULL,NULL,NULL,NULL,NULL,'2026-06-30 20:25:36','Menambahkan transaksi baru','TRX-20260630-0002','Gilbert','TK-B1','SPP',95000.00,'Lunas','Transaksi',NULL),(6,2,2,'Update',NULL,'Gilbert','TK-B1','Kas',10000.00,'Belum','2026-06-30 20:25:57','Update transaksi','TRX-20260630-0003','Gilbert','TK-B1','Kas',10000.00,'Lunas','Transaksi','Status'),(7,4,2,'Tambah',NULL,NULL,NULL,NULL,NULL,NULL,'2026-06-30 20:28:50','Menambahkan transaksi baru','TRX-20260630-0004','Yudo','TK-B2','SPP',95000.00,'Lunas','Transaksi',NULL),(8,6,2,'Tambah',NULL,NULL,NULL,NULL,NULL,NULL,'2026-07-02 08:44:48','Menambahkan transaksi baru',NULL,'Yudo','TK-B2','SPP',95000.00,'Belum','Transaksi',NULL);
/*!40000 ALTER TABLE `history_transaksi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jenis_pembayaran`
--

DROP TABLE IF EXISTS `jenis_pembayaran`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jenis_pembayaran` (
  `id_jenis_bayar` int NOT NULL AUTO_INCREMENT,
  `nama_pembayaran` varchar(50) NOT NULL,
  `nominal_bayar` decimal(15,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_jenis_bayar`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jenis_pembayaran`
--

LOCK TABLES `jenis_pembayaran` WRITE;
/*!40000 ALTER TABLE `jenis_pembayaran` DISABLE KEYS */;
INSERT INTO `jenis_pembayaran` VALUES (1,'SPP',95000.00,'2026-06-30 12:28:47','2026-06-30 12:28:47'),(2,'Kas',10000.00,'2026-06-30 12:29:16','2026-06-30 12:29:51'),(3,'Biaya Formulir',25000.00,'2026-06-30 12:31:04','2026-06-30 12:31:04'),(4,'Biaya Masuk',600000.00,'2026-06-30 12:31:41','2026-06-30 12:31:41');
/*!40000 ALTER TABLE `jenis_pembayaran` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `konfirmasi_ortu`
--

DROP TABLE IF EXISTS `konfirmasi_ortu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `konfirmasi_ortu` (
  `id_konfirmasi` int NOT NULL AUTO_INCREMENT,
  `id_transaksi` bigint DEFAULT NULL,
  `id_peserta_didik` int NOT NULL,
  `id_jenis_bayar` int NOT NULL,
  `id_tahun_ajar` int NOT NULL,
  `tanggal_konfirmasi` datetime NOT NULL,
  `bulan_bayar` int NOT NULL,
  `nominal` decimal(15,2) NOT NULL,
  `bukti_transfer` varchar(255) DEFAULT NULL,
  `status_konfirmasi` enum('Menunggu','Valid','Ditolak') DEFAULT 'Menunggu',
  `catatan` text,
  `verified_by` int DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_konfirmasi`),
  KEY `verified_by` (`verified_by`),
  KEY `fk_konfirmasi_peserta` (`id_peserta_didik`),
  KEY `fk_konfirmasi_jenis` (`id_jenis_bayar`),
  KEY `fk_konfirmasi_tahun` (`id_tahun_ajar`),
  KEY `konfirmasi_ortu_ibfk_1` (`id_transaksi`),
  CONSTRAINT `fk_konfirmasi_jenis` FOREIGN KEY (`id_jenis_bayar`) REFERENCES `jenis_pembayaran` (`id_jenis_bayar`),
  CONSTRAINT `fk_konfirmasi_peserta` FOREIGN KEY (`id_peserta_didik`) REFERENCES `peserta_didik` (`id_peserta_didik`),
  CONSTRAINT `fk_konfirmasi_tahun` FOREIGN KEY (`id_tahun_ajar`) REFERENCES `tahun_ajar` (`id_tahun_ajar`),
  CONSTRAINT `konfirmasi_ortu_ibfk_1` FOREIGN KEY (`id_transaksi`) REFERENCES `transaksi_pembayaran` (`id_transaksi`),
  CONSTRAINT `konfirmasi_ortu_ibfk_2` FOREIGN KEY (`verified_by`) REFERENCES `users` (`id_user`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `konfirmasi_ortu`
--

LOCK TABLES `konfirmasi_ortu` WRITE;
/*!40000 ALTER TABLE `konfirmasi_ortu` DISABLE KEYS */;
INSERT INTO `konfirmasi_ortu` VALUES (1,5,3,1,1,'2026-06-30 20:34:29',9,95000.00,'1782826548756_technology.png','Valid','mengaku telah membayar spp bulan september',2,'2026-06-30 13:34:29','2026-06-30 13:37:01'),(2,NULL,3,1,1,'2026-06-30 20:36:27',10,95000.00,NULL,'Ditolak','mengaku telah membayar spp bulan oktober',2,'2026-06-30 13:36:27','2026-06-30 13:36:33'),(3,7,5,1,1,'2026-07-31 08:42:09',10,95000.00,'1785462129107_message.png','Valid','pembayaran spp bulan oktober tahun 2025',2,'2026-07-31 01:42:09','2026-07-31 01:42:37');
/*!40000 ALTER TABLE `konfirmasi_ortu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `peserta_didik`
--

DROP TABLE IF EXISTS `peserta_didik`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `peserta_didik` (
  `id_peserta_didik` int NOT NULL AUTO_INCREMENT,
  `nisn` varchar(10) DEFAULT NULL,
  `id_tahun_ajar` int DEFAULT NULL,
  `nama` varchar(100) NOT NULL,
  `jenis_kelamin` enum('Laki_laki','Perempuan') DEFAULT NULL,
  `tgl_lahir` date DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `kelas` varchar(10) DEFAULT NULL,
  `status` enum('Aktif','Lulus','Nonaktif') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_peserta_didik`),
  UNIQUE KEY `UKid6cdqf4c8hiqhakjwutkmfku` (`nisn`),
  KEY `FKo2d2m2t7qh84d3f8paab57380` (`id_tahun_ajar`),
  CONSTRAINT `FKo2d2m2t7qh84d3f8paab57380` FOREIGN KEY (`id_tahun_ajar`) REFERENCES `tahun_ajar` (`id_tahun_ajar`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `peserta_didik`
--

LOCK TABLES `peserta_didik` WRITE;
/*!40000 ALTER TABLE `peserta_didik` DISABLE KEYS */;
INSERT INTO `peserta_didik` VALUES (1,'01843038',2,'Bunga','Perempuan','2022-02-23','Ciledug','TK-B1','Aktif','2026-06-30 12:47:59','2026-06-30 12:55:21'),(2,'03289145',2,'Gilbert','Laki_laki','2022-02-08','Ciledug','TK-B1','Aktif','2026-06-30 12:50:10','2026-06-30 12:55:21'),(3,'02581923',1,'Yudo','Laki_laki','2023-08-04','Ciledug','TK-B2','Lulus','2026-06-30 12:52:33','2026-06-30 12:55:05'),(4,'0129832',2,'Mentari','Perempuan','2022-04-07','Ciledug','TK-B2','Aktif','2026-06-30 13:20:20','2026-06-30 13:20:20'),(5,'0234802',2,'Budi','Laki_laki','2023-06-04','Ciledug','TK-B1','Aktif','2026-07-31 01:29:17','2026-07-31 01:29:17');
/*!40000 ALTER TABLE `peserta_didik` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tahun_ajar`
--

DROP TABLE IF EXISTS `tahun_ajar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tahun_ajar` (
  `id_tahun_ajar` int NOT NULL AUTO_INCREMENT,
  `tahun` varchar(20) NOT NULL,
  `tanggal_mulai` date NOT NULL,
  `tanggal_selesai` date NOT NULL,
  `status` enum('Aktif','Nonaktif') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_tahun_ajar`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tahun_ajar`
--

LOCK TABLES `tahun_ajar` WRITE;
/*!40000 ALTER TABLE `tahun_ajar` DISABLE KEYS */;
INSERT INTO `tahun_ajar` VALUES (1,'2025/2026 Ganjil','2025-07-14','2025-12-19','Nonaktif','2026-06-30 12:18:51','2026-06-30 12:55:21'),(2,'2025/2026 Genap','2026-01-05','2026-06-19','Aktif','2026-06-30 12:21:41','2026-06-30 12:55:21'),(3,'2026/2027 Ganjil','2026-07-13','2026-12-18','Nonaktif','2026-06-30 12:25:46','2026-06-30 12:26:46');
/*!40000 ALTER TABLE `tahun_ajar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transaksi_pembayaran`
--

DROP TABLE IF EXISTS `transaksi_pembayaran`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transaksi_pembayaran` (
  `id_transaksi` bigint NOT NULL AUTO_INCREMENT,
  `kode_transaksi` varchar(50) DEFAULT NULL,
  `id_peserta_didik` int NOT NULL,
  `id_jenis_bayar` int NOT NULL,
  `id_tahun_ajar` int NOT NULL,
  `bulan_bayar` int DEFAULT NULL,
  `tanggal_bayar` date DEFAULT NULL,
  `nominal_bayar` decimal(15,2) DEFAULT NULL,
  `status` enum('Belum','Lunas') NOT NULL DEFAULT 'Belum',
  `created_by` int DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_transaksi`),
  UNIQUE KEY `kode_transaksi` (`kode_transaksi`),
  KEY `id_jenis_bayar` (`id_jenis_bayar`),
  KEY `id_tahun_ajar` (`id_tahun_ajar`),
  KEY `created_by` (`created_by`),
  KEY `updated_by` (`updated_by`),
  KEY `FKqtmi36tmts7bucjlg28jonci8` (`id_peserta_didik`),
  CONSTRAINT `FKqtmi36tmts7bucjlg28jonci8` FOREIGN KEY (`id_peserta_didik`) REFERENCES `peserta_didik` (`id_peserta_didik`),
  CONSTRAINT `transaksi_pembayaran_ibfk_2` FOREIGN KEY (`id_jenis_bayar`) REFERENCES `jenis_pembayaran` (`id_jenis_bayar`),
  CONSTRAINT `transaksi_pembayaran_ibfk_3` FOREIGN KEY (`id_tahun_ajar`) REFERENCES `tahun_ajar` (`id_tahun_ajar`),
  CONSTRAINT `transaksi_pembayaran_ibfk_4` FOREIGN KEY (`created_by`) REFERENCES `users` (`id_user`),
  CONSTRAINT `transaksi_pembayaran_ibfk_5` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id_user`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transaksi_pembayaran`
--

LOCK TABLES `transaksi_pembayaran` WRITE;
/*!40000 ALTER TABLE `transaksi_pembayaran` DISABLE KEYS */;
INSERT INTO `transaksi_pembayaran` VALUES (1,'TRX-20260630-0001',4,1,2,6,'2026-06-30',95000.00,'Lunas',2,NULL,'2026-06-30 13:21:12','2026-06-30 13:21:12'),(2,'TRX-20260630-0003',2,2,2,6,'2026-06-30',10000.00,'Lunas',2,2,'2026-06-30 13:22:12','2026-06-30 13:25:57'),(3,'TRX-20260630-0002',2,1,2,6,'2026-06-30',95000.00,'Lunas',2,NULL,'2026-06-30 13:25:35','2026-06-30 13:25:35'),(4,'TRX-20260630-0004',3,1,2,1,'2026-01-30',95000.00,'Lunas',2,NULL,'2026-06-30 13:28:49','2026-06-30 13:28:49'),(5,'TRX-20260630-0005',3,1,1,9,'2026-06-30',95000.00,'Lunas',2,NULL,'2026-06-30 13:37:01','2026-06-30 13:37:01'),(6,NULL,3,1,2,6,NULL,95000.00,'Belum',2,NULL,'2026-07-02 01:44:47','2026-07-02 01:44:47'),(7,'TRX-20260731-0001',5,1,1,10,'2026-07-31',95000.00,'Lunas',2,NULL,'2026-07-31 01:42:37','2026-07-31 01:42:37');
/*!40000 ALTER TABLE `transaksi_pembayaran` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id_user` int NOT NULL AUTO_INCREMENT,
  `email` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `role` enum('Staf_TU','Kepala_Sekolah') NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_user`),
  UNIQUE KEY `id` (`id_user`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'kepsek@gmail.com','$2a$10$SIqVfhIlKi36E4VcnyTimud/Eq/6hKGTv/pK4Zw6r82M8XP5BTkFW','Kepala Sekolah','Kepala_Sekolah','2026-06-30 12:12:50','2026-06-30 12:12:50'),(2,'staftu@gmail.com','$2a$10$5qunXGYjpnDk0O9meEy.r.cRVoJqwo8MIMVEE.URBd0g4CJcjhfUO','Staf Tata Usaha','Staf_TU','2026-06-30 12:13:11','2026-06-30 12:13:11');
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

-- Dump completed on 2026-07-31  9:02:26
