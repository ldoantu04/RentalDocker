-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: rentalmanagement
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `cai_dat_he_thong`
--

DROP TABLE IF EXISTS cai_dat_he_thong;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE cai_dat_he_thong (
  id bigint NOT NULL AUTO_INCREMENT,
  gia_tri text,
  ma_cai_dat varchar(255) DEFAULT NULL,
  mo_ta varchar(255) DEFAULT NULL,
  ngay_sua datetime(6) DEFAULT NULL,
  ma_nguoi_tao bigint DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY UKkl4u888yudo85uu96mt6v09g0 (ma_cai_dat),
  KEY FKasbdpwfcnbbqurbi56krrmd5a (ma_nguoi_tao),
  CONSTRAINT FKasbdpwfcnbbqurbi56krrmd5a FOREIGN KEY (ma_nguoi_tao) REFERENCES nguoi_dung (id)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cai_dat_he_thong`
--

LOCK TABLES cai_dat_he_thong WRITE;
/*!40000 ALTER TABLE cai_dat_he_thong DISABLE KEYS */;
INSERT INTO cai_dat_he_thong VALUES (1,'5','INVOICE_DEFAULT_DUE_DAY','Han thanh toan mac dinh (ngay trong thang)',NULL,NULL),(2,'10','INVOICE_LATE_PENALTY_PERCENT','Phan tram phi phat tre han',NULL,NULL),(3,'true','INVOICE_AUTO_GENERATE','Tu dong tao hoa don hang thang',NULL,NULL),(4,'true','INVOICE_AUTO_SEND_OVERDUE_EMAIL','Tu dong gui email qua han',NULL,NULL),(5,'true','INVOICE_AUTO_SEND_PAYMENT_CONFIRMATION','Tu dong gui email xac nhan thanh toan',NULL,NULL),(6,'true','INVOICE_AUTO_SEND_PAYMENT_REMINDER','Tu dong gui email nhac thanh toan',NULL,NULL),(7,'true','INVOICE_AUTO_SEND_INVOICE_EMAIL','Tu dong gui email khi tao hoa don',NULL,NULL);
/*!40000 ALTER TABLE cai_dat_he_thong ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chi_tiet_dich_vu`
--

DROP TABLE IF EXISTS chi_tiet_dich_vu;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE chi_tiet_dich_vu (
  id bigint NOT NULL AUTO_INCREMENT,
  chi_so_cuoi int DEFAULT NULL,
  chi_so_dau int DEFAULT NULL,
  don_gia decimal(38,2) DEFAULT NULL,
  kieu_tinh varchar(255) DEFAULT NULL,
  la_tu_hop_dong bit(1) DEFAULT NULL,
  loai_dich_vu varchar(255) DEFAULT NULL,
  so_luong decimal(38,2) DEFAULT NULL,
  ten_dich_vu varchar(255) DEFAULT NULL,
  thanh_tien decimal(38,2) DEFAULT NULL,
  ma_dich_vu bigint DEFAULT NULL,
  ma_hoa_don bigint DEFAULT NULL,
  PRIMARY KEY (id),
  KEY FKh930ef5hcu8mu9ul2n9l3ndmy (ma_dich_vu),
  KEY FKjsqbb5x7xcwrg5agf6taqur2t (ma_hoa_don),
  CONSTRAINT FKh930ef5hcu8mu9ul2n9l3ndmy FOREIGN KEY (ma_dich_vu) REFERENCES danh_muc_dich_vu (id),
  CONSTRAINT FKjsqbb5x7xcwrg5agf6taqur2t FOREIGN KEY (ma_hoa_don) REFERENCES hoa_don (id)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chi_tiet_dich_vu`
--

LOCK TABLES chi_tiet_dich_vu WRITE;
/*!40000 ALTER TABLE chi_tiet_dich_vu DISABLE KEYS */;
INSERT INTO chi_tiet_dich_vu VALUES (1,NULL,NULL,3000000.00,'Phòng',_binary '','PHONG',1.00,'Tiền phòng',3000000.00,NULL,1),(2,12,0,3500.00,'Số',_binary '','DIEN',12.00,'Tiền điện',42000.00,NULL,1),(3,9,0,15000.00,'m³',_binary '','NUOC',9.00,'Tiền nước',135000.00,NULL,1),(4,NULL,NULL,100000.00,'Theo phòng',_binary '','DICH_VU',1.00,'Internet',100000.00,NULL,1),(5,NULL,NULL,3000000.00,'Phòng',_binary '','PHONG',1.00,'Tiền phòng',3000000.00,NULL,2),(6,23,12,3500.00,'Số',_binary '','DIEN',11.00,'Tiền điện',38500.00,NULL,2),(7,23,9,15000.00,'m³',_binary '','NUOC',14.00,'Tiền nước',210000.00,NULL,2),(8,NULL,NULL,100000.00,'Theo phòng',_binary '','DICH_VU',1.00,'Internet',100000.00,NULL,2),(9,NULL,NULL,4000000.00,'Phòng',_binary '','PHONG',1.00,'Tiền phòng',4000000.00,NULL,3),(10,23,0,3500.00,'Số',_binary '','DIEN',23.00,'Tiền điện',80500.00,NULL,3),(11,23,0,15000.00,'m³',_binary '','NUOC',23.00,'Tiền nước',345000.00,NULL,3),(12,NULL,NULL,100000.00,'Theo phòng',_binary '','DICH_VU',1.00,'Internet',100000.00,NULL,3),(13,NULL,NULL,80000.00,'Theo phòng',_binary '','DICH_VU',1.00,'Vệ sinh',80000.00,NULL,3),(14,NULL,NULL,99999.00,'Theo phòng',_binary '','DICH_VU',1.00,'Máy sấy',99999.00,NULL,3),(15,NULL,NULL,20000.00,'Theo phòng',_binary '','DICH_VU',1.00,'Máy giặt',20000.00,NULL,3),(16,NULL,NULL,3000000.00,'Phòng',_binary '','PHONG',1.00,'Tiền phòng',3000000.00,NULL,4),(17,23,12,3500.00,'Số',_binary '','DIEN',11.00,'Tiền điện',38500.00,NULL,4),(18,20,9,15000.00,'m³',_binary '','NUOC',11.00,'Tiền nước',165000.00,NULL,4),(19,NULL,NULL,100000.00,'Theo phòng',_binary '','DICH_VU',1.00,'Internet',100000.00,NULL,4);
/*!40000 ALTER TABLE chi_tiet_dich_vu ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `danh_muc_dich_vu`
--

DROP TABLE IF EXISTS danh_muc_dich_vu;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE danh_muc_dich_vu (
  id bigint NOT NULL AUTO_INCREMENT,
  hoat_dong bit(1) DEFAULT NULL,
  don_vi_tinh varchar(255) DEFAULT NULL,
  gia_mac_dinh decimal(38,2) DEFAULT NULL,
  ten_dich_vu varchar(255) DEFAULT NULL,
  ma_nha_tro bigint DEFAULT NULL,
  PRIMARY KEY (id),
  KEY FKel4ug2bep3dmc0ds6oocbgmnw (ma_nha_tro),
  CONSTRAINT FKel4ug2bep3dmc0ds6oocbgmnw FOREIGN KEY (ma_nha_tro) REFERENCES nha_tro (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `danh_muc_dich_vu`
--

LOCK TABLES danh_muc_dich_vu WRITE;
/*!40000 ALTER TABLE danh_muc_dich_vu DISABLE KEYS */;
/*!40000 ALTER TABLE danh_muc_dich_vu ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_template`
--

DROP TABLE IF EXISTS email_template;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE email_template (
  id bigint NOT NULL AUTO_INCREMENT,
  bat_buoc bit(1) NOT NULL,
  ma_mau varchar(255) NOT NULL,
  ngay_sua datetime(6) DEFAULT NULL,
  ngay_tao datetime(6) DEFAULT NULL,
  noi_dung text NOT NULL,
  ten_mau varchar(255) NOT NULL,
  tieu_de text NOT NULL,
  ma_nguoi_tao bigint DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY UKnwklfhlbj1oarbp6mpmmhp17x (ma_mau),
  KEY FKmx0957wncmswcy3x0w5m8dobi (ma_nguoi_tao),
  CONSTRAINT FKmx0957wncmswcy3x0w5m8dobi FOREIGN KEY (ma_nguoi_tao) REFERENCES nguoi_dung (id)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_template`
--

LOCK TABLES email_template WRITE;
/*!40000 ALTER TABLE email_template DISABLE KEYS */;
INSERT INTO email_template VALUES (1,_binary '','NHAC_THANH_TOAN','2026-06-26 17:18:22.281382','2026-06-26 17:18:22.281382','SmartRental\nHệ thống quản lý nhà trọ thông minh\n\nXin chào {tenant_name},\n\nHóa đơn cho tháng {month} của phòng {room} - {property} sẽ đến hạn thanh toán vào ngày {due_date} với tổng số tiền {amount} VND.\n\nVui lòng truy cập các liên kết bên dưới để xem chi tiết và thanh toán hóa đơn.\n\nLiên kết xem hóa đơn:\n{invoice_url}\n\nLiên kết thanh toán:\n{payment_url}\n\nMã hóa đơn:\n{invoice_code}\n\nTrân trọng,\n\nĐội ngũ SmartRental','Nhắc nhở thanh toán','[SmartRental] Hóa đơn tiền thuê {month} - {invoice_code}',NULL),(2,_binary '','QUA_HAN','2026-06-26 17:18:22.309890','2026-06-26 17:18:22.309890','Xin chào {tenant_name},\n\nHóa đơn của bạn tại phòng {room} - {property} đã quá hạn thanh toán.\n\nSố tiền cần thanh toán:\n{amount} VND\n\nNgày đến hạn:\n{due_date}\n\nSố ngày quá hạn:\n{overdue_days}\n\nPhí trả chậm:\n{late_fee}\n\nVui lòng thanh toán trong thời gian sớm nhất để tránh phát sinh thêm chi phí.\n\nTrân trọng,\n\nĐội ngũ SmartRental','Thông báo quá hạn','[SmartRental] Hóa đơn quá hạn thanh toán - {invoice_code}',NULL),(3,_binary '','XAC_NHAN_TT','2026-06-26 17:18:22.316898','2026-06-26 17:18:22.316898','Xin chào {tenant_name},\n\nSmartRental đã ghi nhận thanh toán thành công cho hóa đơn của bạn.\n\nPhòng:\n{room}\n\nNhà trọ:\n{property}\n\nSố tiền:\n{amount} VND\n\nPhương thức thanh toán:\n{payment_method}\n\nNgày thanh toán:\n{payment_date}\n\nXin cảm ơn bạn.\n\nTrân trọng,\n\nĐội ngũ SmartRental','Xác nhận thanh toán','[SmartRental] Xác nhận thanh toán thành công',NULL),(4,_binary '','HET_HAN_HD','2026-06-26 17:18:22.323202','2026-06-26 17:18:22.323202','Xin chào {tenant_name},\n\nHợp đồng thuê phòng {room} tại {property} sẽ hết hạn vào ngày {contract_end_date}.\n\nNếu bạn muốn tiếp tục thuê phòng, vui lòng liên hệ quản lý để gia hạn hợp đồng.\n\nTrân trọng,\n\nĐội ngũ SmartRental','Hết hạn hợp đồng','[SmartRental] Hợp đồng sắp hết hạn',NULL);
/*!40000 ALTER TABLE email_template ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `giao_dich`
--

DROP TABLE IF EXISTS giao_dich;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE giao_dich (
  id bigint NOT NULL AUTO_INCREMENT,
  du_lieutt varchar(255) DEFAULT NULL,
  ghi_chu varchar(255) DEFAULT NULL,
  hinh_thuctt enum('TIEN_MAT','TRUC_TUYEN') DEFAULT NULL,
  ma_congtt varchar(255) DEFAULT NULL,
  ma_giao_dich varchar(255) DEFAULT NULL,
  ngay_tao datetime(6) DEFAULT NULL,
  ngay_thanh_toan datetime(6) DEFAULT NULL,
  so_tien decimal(38,2) DEFAULT NULL,
  trang_thai enum('DANG_CHO','THANH_CONG','THAT_BAI') DEFAULT NULL,
  ma_hoa_don bigint DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY UKotwl4pnaikoq46h6gvfleugil (ma_giao_dich),
  KEY FKarjw18l2b27kvyl86fga3r400 (ma_hoa_don),
  CONSTRAINT FKarjw18l2b27kvyl86fga3r400 FOREIGN KEY (ma_hoa_don) REFERENCES hoa_don (id)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `giao_dich`
--

LOCK TABLES giao_dich WRITE;
/*!40000 ALTER TABLE giao_dich DISABLE KEYS */;
INSERT INTO giao_dich VALUES (1,NULL,'Thanh toan tien mat hoa don HD00002','TIEN_MAT',NULL,'TM-HD00002-1782471040712','2026-06-26 17:50:40.714300','2026-06-26 17:50:40.714300',3683350.00,'THANH_CONG',2),(2,'Bank:NCB;VnpTxn:15600476;PayDate:20260626180009;','VNPay thanh toan hoa don HD00001','TRUC_TUYEN','VNPAY','25906650','2026-06-26 18:00:20.699874','2026-06-26 18:00:20.699874',3604700.00,'THANH_CONG',1);
/*!40000 ALTER TABLE giao_dich ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hoa_don`
--

DROP TABLE IF EXISTS hoa_don;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE hoa_don (
  id bigint NOT NULL AUTO_INCREMENT,
  chi_so_dien_cu int DEFAULT NULL,
  chi_so_dien_moi int DEFAULT NULL,
  chi_so_nuoc_cu int DEFAULT NULL,
  chi_so_nuoc_moi int DEFAULT NULL,
  ghi_chu varchar(255) DEFAULT NULL,
  gia_dien decimal(38,2) DEFAULT NULL,
  gia_nuoc decimal(38,2) DEFAULT NULL,
  han_thanh_toan date DEFAULT NULL,
  kieu_tinh_nuoc enum('CHI_SO','THEO_NGUOI','THEO_PHONG') DEFAULT NULL,
  ky_hoa_don date DEFAULT NULL,
  ma_hoa_don varchar(255) DEFAULT NULL,
  ngay_sua datetime(6) DEFAULT NULL,
  ngay_tao datetime(6) DEFAULT NULL,
  phi_phat decimal(38,2) DEFAULT NULL,
  tien_phong decimal(38,2) DEFAULT NULL,
  tong_tien decimal(38,2) DEFAULT NULL,
  trang_thai enum('CHUA_THANH_TOAN','DA_THANH_TOAN','QUA_HAN') DEFAULT NULL,
  ma_hop_dong bigint DEFAULT NULL,
  ma_nguoi_tao bigint DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY UKfj4reywl4b16h0boey72lcfrd (ma_hoa_don),
  KEY FKla8v8i4s1swicp96rnqpmanh0 (ma_hop_dong),
  KEY FKs08m777o6x920y2fit8rrm3yg (ma_nguoi_tao),
  CONSTRAINT FKla8v8i4s1swicp96rnqpmanh0 FOREIGN KEY (ma_hop_dong) REFERENCES hop_dong (id),
  CONSTRAINT FKs08m777o6x920y2fit8rrm3yg FOREIGN KEY (ma_nguoi_tao) REFERENCES nguoi_dung (id)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hoa_don`
--

LOCK TABLES hoa_don WRITE;
/*!40000 ALTER TABLE hoa_don DISABLE KEYS */;
INSERT INTO hoa_don VALUES (1,0,12,0,9,NULL,3500.00,15000.00,'2026-01-05','CHI_SO','2025-12-01','HD00001','2026-06-26 18:00:20.705966','2026-06-26 17:48:52.557425',327700.00,3000000.00,3604700.00,'DA_THANH_TOAN',1,1),(2,12,23,9,23,NULL,3500.00,15000.00,'2026-01-05','CHI_SO','2026-01-01','HD00002','2026-06-26 17:50:40.712742','2026-06-26 17:50:25.896521',334850.00,3000000.00,3683350.00,'DA_THANH_TOAN',1,1),(3,0,23,0,23,NULL,3500.00,15000.00,'2026-07-05','CHI_SO','2026-02-01','HD00003','2026-06-26 17:51:25.039255','2026-06-26 17:51:25.039255',0.00,4000000.00,4725499.00,'CHUA_THANH_TOAN',3,1),(4,12,23,9,20,NULL,3500.00,15000.00,'2026-03-05','CHI_SO','2026-02-01','HD00004','2026-06-26 18:01:18.011716','2026-06-26 18:01:18.011716',330350.00,3000000.00,3633850.00,'CHUA_THANH_TOAN',1,1);
/*!40000 ALTER TABLE hoa_don ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hoi_thoai_ai`
--

DROP TABLE IF EXISTS hoi_thoai_ai;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE hoi_thoai_ai (
  id bigint NOT NULL AUTO_INCREMENT,
  ngay_sua datetime(6) DEFAULT NULL,
  ngay_tao datetime(6) DEFAULT NULL,
  tieu_de varchar(255) NOT NULL,
  trang_thai enum('DANG_HOAT_DONG','DA_XOA','LUU_TRU') DEFAULT NULL,
  ma_nguoi_dung bigint NOT NULL,
  PRIMARY KEY (id),
  KEY FKb98riu1f3sxlbf8i0rp17auu6 (ma_nguoi_dung),
  CONSTRAINT FKb98riu1f3sxlbf8i0rp17auu6 FOREIGN KEY (ma_nguoi_dung) REFERENCES nguoi_dung (id)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hoi_thoai_ai`
--

LOCK TABLES hoi_thoai_ai WRITE;
/*!40000 ALTER TABLE hoi_thoai_ai DISABLE KEYS */;
INSERT INTO hoi_thoai_ai VALUES (1,'2026-06-30 18:32:13.925915','2026-06-29 22:39:50.202560','Cho toi biet cac phong dang trong hien tai','DANG_HOAT_DONG',1),(2,'2026-06-30 18:31:06.694881','2026-06-30 18:31:01.054186','Hiện tại khu Hoàng Anh 2 còn phòng nào trống?','DANG_HOAT_DONG',1);
/*!40000 ALTER TABLE hoi_thoai_ai ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hop_dong`
--

DROP TABLE IF EXISTS hop_dong;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE hop_dong (
  id bigint NOT NULL AUTO_INCREMENT,
  chu_ky_thanh_toan int DEFAULT NULL,
  dieu_khoan varchar(255) DEFAULT NULL,
  file_hop_dong varchar(255) DEFAULT NULL,
  gia_dien decimal(18,2) DEFAULT NULL,
  gia_nuoc decimal(18,2) DEFAULT NULL,
  gia_thue decimal(38,2) DEFAULT NULL,
  kieu_tinh_nuoc enum('CHI_SO','THEO_NGUOI','THEO_PHONG') DEFAULT NULL,
  ly_do_huy varchar(255) DEFAULT NULL,
  ma_hop_dong varchar(255) DEFAULT NULL,
  ngay_bat_dau date DEFAULT NULL,
  ngay_huy date DEFAULT NULL,
  ngay_ket_thuc date DEFAULT NULL,
  ngay_sua datetime(6) DEFAULT NULL,
  ngay_tao datetime(6) DEFAULT NULL,
  ngay_thanh_toan int DEFAULT NULL,
  tien_coc decimal(38,2) DEFAULT NULL,
  trang_thai enum('DANG_HIEU_LUC','DA_HET_HAN','DA_HUY') DEFAULT NULL,
  ma_khach_thue bigint DEFAULT NULL,
  ma_nguoi_tao bigint DEFAULT NULL,
  ma_phong_tro bigint DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY UK1gcrgca5o7t8609khe2gdgax9 (ma_hop_dong),
  KEY FKl84pr5neacl535li6v779m1vk (ma_khach_thue),
  KEY FKqmy15blunqcvu7efn0ofrvu6u (ma_nguoi_tao),
  KEY FKj9sfvr504as8m24mlvte7rgop (ma_phong_tro),
  CONSTRAINT FKj9sfvr504as8m24mlvte7rgop FOREIGN KEY (ma_phong_tro) REFERENCES phong_tro (id),
  CONSTRAINT FKl84pr5neacl535li6v779m1vk FOREIGN KEY (ma_khach_thue) REFERENCES khach_thue (id),
  CONSTRAINT FKqmy15blunqcvu7efn0ofrvu6u FOREIGN KEY (ma_nguoi_tao) REFERENCES nguoi_dung (id)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hop_dong`
--

LOCK TABLES hop_dong WRITE;
/*!40000 ALTER TABLE hop_dong DISABLE KEYS */;
INSERT INTO hop_dong VALUES (1,5,'- Thanh toán đầy đủ trước ngày thanh toán hằng tháng\n- Không được nuôi thú cưng\n- Giữ gìn vệ sinh chung',NULL,NULL,NULL,3000000.00,NULL,NULL,'HD001','2026-06-26',NULL,'2027-06-26','2026-06-26 17:39:27.943933','2026-06-26 17:39:27.943933',5,3000000.00,'DANG_HIEU_LUC',1,1,1),(2,5,'- Thanh toán đầy đủ trước ngày thanh toán hằng tháng\n- Không được nuôi thú cưng\n- Giữ gìn vệ sinh chung',NULL,NULL,NULL,3000000.00,NULL,NULL,'HD002','2025-11-04',NULL,'2026-07-14','2026-06-26 17:40:19.041544','2026-06-26 17:40:19.041544',5,3000000.00,'DANG_HIEU_LUC',2,1,2),(3,5,'- Thanh toán đầy đủ trước ngày thanh toán hằng tháng\n- Không được nuôi thú cưng\n- Giữ gìn vệ sinh chung',NULL,NULL,NULL,4000000.00,NULL,NULL,'HD003','2024-06-26',NULL,'2025-06-26','2026-06-26 17:41:25.169959','2026-06-26 17:41:25.169959',5,4000000.00,'DANG_HIEU_LUC',3,1,3),(4,5,'- Thanh toán đầy đủ trước ngày thanh toán hằng tháng\n- Không được nuôi thú cưng\n- Giữ gìn vệ sinh chung',NULL,NULL,NULL,5000000.00,NULL,'Nhầm ','HD004','2026-06-15','2026-06-26','2026-06-16','2026-06-26 17:45:24.808346','2026-06-26 17:44:53.985268',5,5000000.00,'DA_HUY',4,1,5);
/*!40000 ALTER TABLE hop_dong ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hop_dong_dich_vu`
--

DROP TABLE IF EXISTS hop_dong_dich_vu;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE hop_dong_dich_vu (
  id bigint NOT NULL AUTO_INCREMENT,
  don_gia decimal(38,2) DEFAULT NULL,
  kieu_tinh varchar(255) DEFAULT NULL,
  la_dich_vu_bo_sung bit(1) DEFAULT NULL,
  ten_dich_vu varchar(255) DEFAULT NULL,
  ma_dich_vu bigint DEFAULT NULL,
  ma_hop_dong bigint DEFAULT NULL,
  PRIMARY KEY (id),
  KEY FK3loybxkkd4ikw6ab8rw378wpy (ma_dich_vu),
  KEY FKcn9q7r6cg1hwxsunrdx0phnla (ma_hop_dong),
  CONSTRAINT FK3loybxkkd4ikw6ab8rw378wpy FOREIGN KEY (ma_dich_vu) REFERENCES danh_muc_dich_vu (id),
  CONSTRAINT FKcn9q7r6cg1hwxsunrdx0phnla FOREIGN KEY (ma_hop_dong) REFERENCES hop_dong (id)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hop_dong_dich_vu`
--

LOCK TABLES hop_dong_dich_vu WRITE;
/*!40000 ALTER TABLE hop_dong_dich_vu DISABLE KEYS */;
INSERT INTO hop_dong_dich_vu VALUES (1,3500.00,'Theo chỉ số',_binary '','Điện',NULL,1),(2,15000.00,'Theo m3',_binary '','Nước',NULL,1),(3,100000.00,'Theo phòng',_binary '','Internet',NULL,1),(4,3500.00,'Theo chỉ số',_binary '','Điện',NULL,2),(5,15000.00,'Theo m3',_binary '','Nước',NULL,2),(6,100000.00,'Theo phòng',_binary '','Internet',NULL,2),(7,80000.00,'Theo phòng',_binary '','Vệ sinh',NULL,2),(8,50000.00,'Theo phòng',_binary '','Thang máy',NULL,2),(9,100000.00,'Theo phòng',_binary '','Gửi xe',NULL,2),(10,3500.00,'Theo chỉ số',_binary '','Điện',NULL,3),(11,15000.00,'Theo m3',_binary '','Nước',NULL,3),(12,100000.00,'Theo phòng',_binary '','Internet',NULL,3),(13,80000.00,'Theo phòng',_binary '','Vệ sinh',NULL,3),(14,99999.00,'Theo phòng',_binary '','Máy sấy',NULL,3),(15,20000.00,'Theo phòng',_binary '','Máy giặt',NULL,3),(16,3500.00,'Theo chỉ số',_binary '','Điện',NULL,4),(17,15000.00,'Theo m3',_binary '','Nước',NULL,4),(18,100000.00,'Theo phòng',_binary '','Internet',NULL,4),(19,80000.00,'Theo phòng',_binary '','Vệ sinh',NULL,4);
/*!40000 ALTER TABLE hop_dong_dich_vu ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `khach_thue`
--

DROP TABLE IF EXISTS khach_thue;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE khach_thue (
  id bigint NOT NULL AUTO_INCREMENT,
  cccd varchar(255) DEFAULT NULL,
  dia_chi varchar(255) DEFAULT NULL,
  email varchar(255) DEFAULT NULL,
  ghi_chu varchar(255) DEFAULT NULL,
  gioi_tinh enum('KHAC','NAM','NU') DEFAULT NULL,
  hinh_anh varchar(255) DEFAULT NULL,
  ho_ten varchar(255) DEFAULT NULL,
  ngay_bat_dau_thue date DEFAULT NULL,
  ngay_sinh date DEFAULT NULL,
  ngay_sua datetime(6) DEFAULT NULL,
  ngay_tao datetime(6) DEFAULT NULL,
  sdt varchar(255) DEFAULT NULL,
  tien_coc decimal(38,2) DEFAULT NULL,
  trang_thai enum('CHUA_NHAN_PHONG','DANG_THUE','DA_CHUYEN_DI') DEFAULT NULL,
  ma_phong_tro bigint DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY UK85oclnumq1cn940mrobkscm7l (cccd),
  KEY FK1hexgcn8widd77t6sddhk5co8 (ma_phong_tro),
  CONSTRAINT FK1hexgcn8widd77t6sddhk5co8 FOREIGN KEY (ma_phong_tro) REFERENCES phong_tro (id)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `khach_thue`
--

LOCK TABLES khach_thue WRITE;
/*!40000 ALTER TABLE khach_thue DISABLE KEYS */;
INSERT INTO khach_thue VALUES (1,'034252252252','Thanh hóa','ledoantu04@gmail.com',NULL,NULL,NULL,'Lê Doãn Tú','2026-06-26','2002-02-20','2026-06-26 17:39:27.961479','2026-06-26 17:32:56.126625','0123456789',3000000.00,'DANG_THUE',1),(2,'034343243243','Ninh bình','l.doantu04@gmail.com',NULL,NULL,NULL,'Nguyễn Văn Minh','2025-11-04','2004-06-10','2026-06-26 17:40:19.056781','2026-06-26 17:35:10.391863','03434343434',3000000.00,'DANG_THUE',2),(3,'343434343434','Đà nẵng','demoabc@gmail.com',NULL,NULL,NULL,'Nguyễn Văn A','2024-06-26','2002-02-22','2026-06-26 17:41:25.180899','2026-06-26 17:37:17.358051','03434343434',4000000.00,'DANG_THUE',3),(4,'045454545454','Bắc ninh','demo2@gmail.com',NULL,NULL,NULL,'Nguyễn Văn B',NULL,'2002-02-22','2026-06-26 17:45:24.819040','2026-06-26 17:42:58.626324','0123456789',NULL,'CHUA_NHAN_PHONG',NULL),(5,'047389489383','Bắc ninh','demo3@gmail.com',NULL,NULL,NULL,'Nguyên Văn C',NULL,'2023-06-17','2026-06-26 17:44:15.145923','2026-06-26 17:44:04.325807','0123456789',NULL,'DA_CHUYEN_DI',NULL);
/*!40000 ALTER TABLE khach_thue ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `khach_thue_anh_giay_to`
--

DROP TABLE IF EXISTS khach_thue_anh_giay_to;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE khach_thue_anh_giay_to (
  ma_khach_thue bigint NOT NULL,
  url_anh varchar(255) DEFAULT NULL,
  KEY FK2nfc4flli5s4bmff9t55cijhl (ma_khach_thue),
  CONSTRAINT FK2nfc4flli5s4bmff9t55cijhl FOREIGN KEY (ma_khach_thue) REFERENCES khach_thue (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `khach_thue_anh_giay_to`
--

LOCK TABLES khach_thue_anh_giay_to WRITE;
/*!40000 ALTER TABLE khach_thue_anh_giay_to DISABLE KEYS */;
INSERT INTO khach_thue_anh_giay_to VALUES (1,'https://res.cloudinary.com/dpppgqhdc/image/upload/v1782469962/rental-management/ok4l6nv58fjcgzb7d98p.jpg'),(1,'https://res.cloudinary.com/dpppgqhdc/image/upload/v1782469965/rental-management/ysyvc0iqewfy1opsd4lu.jpg'),(2,'https://res.cloudinary.com/dpppgqhdc/image/upload/v1782470102/rental-management/diubacuztrmw9k6hdpcc.jpg');
/*!40000 ALTER TABLE khach_thue_anh_giay_to ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ma_otp`
--

DROP TABLE IF EXISTS ma_otp;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE ma_otp (
  id bigint NOT NULL AUTO_INCREMENT,
  da_su_dung bit(1) DEFAULT NULL,
  email varchar(255) DEFAULT NULL,
  ma_xac_thuc varchar(255) DEFAULT NULL,
  ngay_tao datetime(6) DEFAULT NULL,
  thoi_han datetime(6) DEFAULT NULL,
  ma_nguoi_dung bigint DEFAULT NULL,
  PRIMARY KEY (id),
  KEY FKlpumj34et6moc1oqo20ub5tg3 (ma_nguoi_dung),
  CONSTRAINT FKlpumj34et6moc1oqo20ub5tg3 FOREIGN KEY (ma_nguoi_dung) REFERENCES nguoi_dung (id)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ma_otp`
--

LOCK TABLES ma_otp WRITE;
/*!40000 ALTER TABLE ma_otp DISABLE KEYS */;
INSERT INTO ma_otp VALUES (5,_binary '','ledoantu04@gmail.com','124635','2026-06-30 18:29:13.598692','2026-06-30 18:34:13.598692',1);
/*!40000 ALTER TABLE ma_otp ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nguoi_dung`
--

DROP TABLE IF EXISTS nguoi_dung;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE nguoi_dung (
  id bigint NOT NULL AUTO_INCREMENT,
  cccd varchar(255) DEFAULT NULL,
  dia_chi varchar(255) DEFAULT NULL,
  email varchar(255) NOT NULL,
  ghi_chu varchar(255) DEFAULT NULL,
  ho_ten varchar(255) DEFAULT NULL,
  ngay_sinh date DEFAULT NULL,
  ngay_sua datetime(6) DEFAULT NULL,
  ngay_tao datetime(6) DEFAULT NULL,
  ngay_vao_lam date DEFAULT NULL,
  sdt varchar(255) DEFAULT NULL,
  trang_thai enum('HOAT_DONG','KHOA') DEFAULT NULL,
  vai_tro enum('NHAN_VIEN','QUAN_LY') DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY UKmajqh5g4djy2tp3p9dvr64brp (email)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nguoi_dung`
--

LOCK TABLES nguoi_dung WRITE;
/*!40000 ALTER TABLE nguoi_dung DISABLE KEYS */;
INSERT INTO nguoi_dung VALUES (1,'343434343434','Thanh hóa','ledoantu04@gmail.com','Khu A','Le Doan Tu','2004-06-09','2026-06-26 17:47:11.333014','2026-06-26 17:20:19.000000','2026-06-26','0901111111','HOAT_DONG','QUAN_LY');
/*!40000 ALTER TABLE nguoi_dung ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nguoi_o_cung`
--

DROP TABLE IF EXISTS nguoi_o_cung;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE nguoi_o_cung (
  id bigint NOT NULL AUTO_INCREMENT,
  cccd varchar(255) DEFAULT NULL,
  ho_ten varchar(255) DEFAULT NULL,
  ngay_tao datetime(6) DEFAULT NULL,
  quan_he varchar(255) DEFAULT NULL,
  sdt varchar(255) DEFAULT NULL,
  ma_khach_thue bigint DEFAULT NULL,
  PRIMARY KEY (id),
  KEY FKhfemlrh07vfeqwf0kaph6ejam (ma_khach_thue),
  CONSTRAINT FKhfemlrh07vfeqwf0kaph6ejam FOREIGN KEY (ma_khach_thue) REFERENCES khach_thue (id)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nguoi_o_cung`
--

LOCK TABLES nguoi_o_cung WRITE;
/*!40000 ALTER TABLE nguoi_o_cung DISABLE KEYS */;
INSERT INTO nguoi_o_cung VALUES (1,'034252252222','Nguyễn văn A','2026-06-26 17:32:56.132395','Bạn','',1),(3,'','Lê văn a','2026-06-26 17:35:25.862653','','',2),(4,'','Lê văn B','2026-06-26 17:35:25.862653','','',2),(5,'','Nguyên văn E','2026-06-26 17:44:04.328828','','',5);
/*!40000 ALTER TABLE nguoi_o_cung ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nha_tro`
--

DROP TABLE IF EXISTS nha_tro;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE nha_tro (
  id bigint NOT NULL AUTO_INCREMENT,
  dia_chi varchar(255) DEFAULT NULL,
  ghi_chu varchar(255) DEFAULT NULL,
  ngay_sua datetime(6) DEFAULT NULL,
  ngay_tao datetime(6) DEFAULT NULL,
  so_tang int DEFAULT NULL,
  ten_tro varchar(255) DEFAULT NULL,
  tong_phong int DEFAULT NULL,
  trang_thai enum('HOAT_DONG','NGUNG') DEFAULT NULL,
  ma_nguoi_tao bigint DEFAULT NULL,
  PRIMARY KEY (id),
  KEY FKmtu63ilg4mkym6bp2eiv2xk7h (ma_nguoi_tao),
  CONSTRAINT FKmtu63ilg4mkym6bp2eiv2xk7h FOREIGN KEY (ma_nguoi_tao) REFERENCES nguoi_dung (id)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nha_tro`
--

LOCK TABLES nha_tro WRITE;
/*!40000 ALTER TABLE nha_tro DISABLE KEYS */;
INSERT INTO nha_tro VALUES (1,'123 Láng, Đống Đa, Hà nội','Gần trường, chợ','2026-06-26 17:24:04.752950','2026-06-26 17:24:04.752950',4,'Nhà trọ Quang Linh',12,'HOAT_DONG',1),(2,'666 Tây Sơn, Đống Đa, HN','','2026-06-26 17:26:22.915798','2026-06-26 17:24:40.974569',5,'Nhà trọ Minh Anh',20,'HOAT_DONG',1),(3,'234 Trần Phú, Hà Đông, HN','','2026-06-26 17:25:49.908135','2026-06-26 17:25:49.908135',6,'Nhà trọ Hoàng Anh',30,'HOAT_DONG',1),(4,'123 Xuân La, Tây Hồ, Hn','','2026-06-26 17:27:12.284267','2026-06-26 17:27:12.284267',4,' Nhà trọ Hoàng Anh 2',12,'NGUNG',1);
/*!40000 ALTER TABLE nha_tro ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nhan_vien_nha_tro`
--

DROP TABLE IF EXISTS nhan_vien_nha_tro;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE nhan_vien_nha_tro (
  ma_nhan_vien bigint NOT NULL,
  ma_nha_tro bigint NOT NULL,
  PRIMARY KEY (ma_nhan_vien,ma_nha_tro),
  KEY FK5o63fx79sy44obnfip2n1k90k (ma_nha_tro),
  CONSTRAINT FK5o63fx79sy44obnfip2n1k90k FOREIGN KEY (ma_nha_tro) REFERENCES nha_tro (id),
  CONSTRAINT FKb2co6d6vdld22ng6g20wejqxj FOREIGN KEY (ma_nhan_vien) REFERENCES nguoi_dung (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nhan_vien_nha_tro`
--

LOCK TABLES nhan_vien_nha_tro WRITE;
/*!40000 ALTER TABLE nhan_vien_nha_tro DISABLE KEYS */;
/*!40000 ALTER TABLE nhan_vien_nha_tro ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `phong_tro`
--

DROP TABLE IF EXISTS phong_tro;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE phong_tro (
  id bigint NOT NULL AUTO_INCREMENT,
  dien_tich decimal(38,2) DEFAULT NULL,
  ghi_chu varchar(255) DEFAULT NULL,
  gia_thue decimal(38,2) DEFAULT NULL,
  ma_phong varchar(255) DEFAULT NULL,
  ngay_sua datetime(6) DEFAULT NULL,
  ngay_tao datetime(6) DEFAULT NULL,
  so_nguoi int DEFAULT NULL,
  tang int DEFAULT NULL,
  trang_thai enum('BAO_TRI','DANG_THUE','TRONG') DEFAULT NULL,
  ma_nha_tro bigint DEFAULT NULL,
  PRIMARY KEY (id),
  KEY FKdme68ji0aeqxo069bmt76mbeh (ma_nha_tro),
  CONSTRAINT FKdme68ji0aeqxo069bmt76mbeh FOREIGN KEY (ma_nha_tro) REFERENCES nha_tro (id)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `phong_tro`
--

LOCK TABLES phong_tro WRITE;
/*!40000 ALTER TABLE phong_tro DISABLE KEYS */;
INSERT INTO phong_tro VALUES (1,20.00,'',3000000.00,'P201','2026-06-26 17:39:27.961479','2026-06-26 17:27:48.616021',3,2,'DANG_THUE',1),(2,20.00,'',3000000.00,'P202','2026-06-26 17:40:19.056781','2026-06-26 17:28:29.350063',3,2,'DANG_THUE',1),(3,25.00,'',4000000.00,'P305','2026-06-26 17:41:25.180899','2026-06-26 17:29:03.825367',4,3,'DANG_THUE',3),(4,30.00,'',5000000.00,'P402','2026-06-26 17:45:54.588212','2026-06-26 17:30:03.236857',3,4,'BAO_TRI',3),(5,30.00,'',5000000.00,'P305','2026-06-26 17:45:24.821958','2026-06-26 17:30:37.104580',3,3,'TRONG',4);
/*!40000 ALTER TABLE phong_tro ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `thong_bao`
--

DROP TABLE IF EXISTS thong_bao;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE thong_bao (
  id bigint NOT NULL AUTO_INCREMENT,
  da_doc bit(1) DEFAULT NULL,
  loai enum('HE_THONG','HOA_DON','HOP_DONG_HET_HAN','THANH_TOAN') DEFAULT NULL,
  ma_tham_chieu bigint DEFAULT NULL,
  ngay_tao datetime(6) DEFAULT NULL,
  noi_dung text,
  tieu_de varchar(255) DEFAULT NULL,
  ma_nguoi_dung bigint DEFAULT NULL,
  PRIMARY KEY (id),
  KEY FK9tifr25r3ng2mujydfkriwmtn (ma_nguoi_dung),
  CONSTRAINT FK9tifr25r3ng2mujydfkriwmtn FOREIGN KEY (ma_nguoi_dung) REFERENCES nguoi_dung (id)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `thong_bao`
--

LOCK TABLES thong_bao WRITE;
/*!40000 ALTER TABLE thong_bao DISABLE KEYS */;
INSERT INTO thong_bao VALUES (1,_binary '\0','HOP_DONG_HET_HAN',1,'2026-06-26 17:41:49.514088','Hop dong phong P201 cua Lê Doãn Tú se ket thuc vao ngay 26/06/2027 (con 0 ngay).','Hop dong sap het han',1),(2,_binary '\0','HOP_DONG_HET_HAN',2,'2026-06-26 17:41:54.152804','Hop dong phong P202 cua Nguyễn Văn Minh se ket thuc vao ngay 14/07/2026 (con 18 ngay).','Hop dong sap het han',1),(3,_binary '\0','HOP_DONG_HET_HAN',3,'2026-06-26 17:41:57.786694','Hop dong phong P305 cua Nguyễn Văn A se ket thuc vao ngay 26/06/2025 (con 0 ngay).','Hop dong sap het han',1),(4,_binary '\0','HOA_DON',1,'2026-06-26 17:48:57.219777','Hoa don thang 12/2025 phong P201 cua Lê Doãn Tú - tong tien 3.604.700 VND, han thanh toan 05/01/2026.','Hoa don moi: HD00001',1),(5,_binary '\0','HOA_DON',1,'2026-06-26 17:49:11.413757','Hoa don phong P201 cua Lê Doãn Tú da qua han 172 ngay (han 05/01/2026, tong tien 3.604.700 VND).','Hoa don qua han: HD00001',1),(6,_binary '\0','HOA_DON',2,'2026-06-26 17:50:29.491354','Hoa don thang 01/2026 phong P201 cua Lê Doãn Tú - tong tien 3.683.350 VND, han thanh toan 05/01/2026.','Hoa don moi: HD00002',1),(7,_binary '','THANH_TOAN',2,'2026-06-26 17:50:40.723491','Giao dich TIEN_MAT thanh cong - phong P201, khach thue Lê Doãn Tú, so tien 3.683.350 VND.','Thanh toan thanh cong: HD00002',1),(8,_binary '\0','HOA_DON',3,'2026-06-26 17:51:28.829568','Hoa don thang 02/2026 phong P305 cua Nguyễn Văn A - tong tien 4.725.499 VND, han thanh toan 05/07/2026.','Hoa don moi: HD00003',1),(9,_binary '\0','THANH_TOAN',1,'2026-06-26 18:00:20.707489','Giao dich VNPay thanh cong - phong P201, khach thue Lê Doãn Tú, so tien 3.604.700 VND.','Thanh toan thanh cong: HD00001',1),(10,_binary '\0','HOA_DON',4,'2026-06-26 18:01:23.023855','Hoa don thang 02/2026 phong P201 cua Lê Doãn Tú - tong tien 3.633.850 VND, han thanh toan 05/03/2026.','Hoa don moi: HD00004',1),(11,_binary '\0','HOA_DON',4,'2026-06-26 18:01:24.217262','Hoa don phong P201 cua Lê Doãn Tú da qua han 113 ngay (han 05/03/2026, tong tien 3.633.850 VND).','Hoa don qua han: HD00004',1);
/*!40000 ALTER TABLE thong_bao ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tin_nhan_ai`
--

DROP TABLE IF EXISTS tin_nhan_ai;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE tin_nhan_ai (
  id bigint NOT NULL AUTO_INCREMENT,
  du_lieu_json text,
  ngay_tao datetime(6) DEFAULT NULL,
  noi_dung text NOT NULL,
  vai_tro enum('CONG_CU','HE_THONG','NGUOI_DUNG','TRO_LY') NOT NULL,
  ma_hoi_thoai bigint NOT NULL,
  PRIMARY KEY (id),
  KEY FKrwqbtr3iaf1ol9nmai97jeh0d (ma_hoi_thoai),
  CONSTRAINT FKrwqbtr3iaf1ol9nmai97jeh0d FOREIGN KEY (ma_hoi_thoai) REFERENCES hoi_thoai_ai (id)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tin_nhan_ai`
--

LOCK TABLES tin_nhan_ai WRITE;
/*!40000 ALTER TABLE tin_nhan_ai DISABLE KEYS */;
INSERT INTO tin_nhan_ai VALUES (1,NULL,'2026-06-29 22:39:50.286659','Cho toi biet cac phong dang trong hien tai','NGUOI_DUNG',1),(2,'[]','2026-06-29 22:39:55.632144','Hiện tại có 1 phòng đang trống:\n1. Phòng P305 - Nhà trọ: Nhà trọ Hoàng Anh 2 - Giá: 5,000,000 VND - Diện tích: 30.00m2','TRO_LY',1),(3,NULL,'2026-06-30 18:31:01.059137','Hiện tại khu Hoàng Anh 2 còn phòng nào trống?','NGUOI_DUNG',2),(4,'[]','2026-06-30 18:31:06.690565','Tôi xin lỗi, tôi chỉ có thể tra cứu phòng trống dựa trên Mã nhà trọ (Motel ID).\nBạn có Mã nhà trọ của khu Hoàng Anh 2 không?','TRO_LY',2),(5,NULL,'2026-06-30 18:31:49.378806','liệt kê hóa đơn chưa thanh toán của tháng này','NGUOI_DUNG',1),(6,'[]','2026-06-30 18:31:53.418458','Danh sách hóa đơn chưa thanh toán (2 hóa đơn):\n1. Mã: HD00004 - Khách: Lê Doãn Tú - Phòng: P201 - Tổng: 3,633,850 VND - Trạng thái: CHUA_THANH_TOAN\n2. Mã: HD00003 - Khách: Nguyễn Văn A - Phòng: P305 - Tổng: 4,725,499 VND - Trạng thái: CHUA_THANH_TOAN','TRO_LY',1),(7,NULL,'2026-06-30 18:32:10.732184','tổng doanh thu tháng này là bao nhiêu','NGUOI_DUNG',1),(8,'[]','2026-06-30 18:32:13.919475','Tổng doanh thu tháng này (tháng 6/2026) là 7,288,050 VND từ 2 hóa đơn đã thanh toán.','TRO_LY',1);
/*!40000 ALTER TABLE tin_nhan_ai ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-04 18:56:19
