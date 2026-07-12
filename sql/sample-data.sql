-- Car Rental SQLite Sample Data
-- Generated from sanitized arac_kiralama.db
-- All personal-data-shaped values are synthetic examples.

PRAGMA foreign_keys = OFF;
BEGIN TRANSACTION;

-- Drop business triggers while loading snapshot data.
DROP TRIGGER IF EXISTS trg_acemi_surucu_engel;
DROP TRIGGER IF EXISTS trg_bakim_baslangic;
DROP TRIGGER IF EXISTS trg_bakim_tamamlandi;
DROP TRIGGER IF EXISTS trg_belge_suresi_doldu_pasif;
DROP TRIGGER IF EXISTS trg_depozito_iade_kontrol;
DROP TRIGGER IF EXISTS trg_ehliyet_sinifi_kontrol;
DROP TRIGGER IF EXISTS trg_ek_surucu_ana_musteri_engel;
DROP TRIGGER IF EXISTS trg_ek_surucu_ehliyet_gecersiz;
DROP TRIGGER IF EXISTS trg_ek_surucu_ehliyet_sinifi;
DROP TRIGGER IF EXISTS trg_ek_surucu_tekrar_engel;
DROP TRIGGER IF EXISTS trg_gecersiz_belge_kiralama_engel;
DROP TRIGGER IF EXISTS trg_gecikme_olustur;
DROP TRIGGER IF EXISTS trg_gecikme_tekrar_engel;
DROP TRIGGER IF EXISTS trg_hasar_acildi_pasif;
DROP TRIGGER IF EXISTS trg_hasar_servis_tamamlandi;
DROP TRIGGER IF EXISTS trg_hasar_servise_alindi;
DROP TRIGGER IF EXISTS trg_iade_islem_yonu;
DROP TRIGGER IF EXISTS trg_kara_liste_engel;
DROP TRIGGER IF EXISTS trg_kiralama_aktif_arac;
DROP TRIGGER IF EXISTS trg_kiralama_bakimda_engel;
DROP TRIGGER IF EXISTS trg_kiralama_basladi_arac;
DROP TRIGGER IF EXISTS trg_kiralama_bitti_arac;
DROP TRIGGER IF EXISTS trg_kiralama_kirada_engel;
DROP TRIGGER IF EXISTS trg_kiralama_tarih_cakisma;
DROP TRIGGER IF EXISTS trg_pasif_musteri_engel;
DROP TRIGGER IF EXISTS trg_suresi_dolmus_ehliyet;
DROP TRIGGER IF EXISTS trg_teslim_km_guncelle;

-- Clear existing table data before inserting the snapshot.
DELETE FROM Ulkeler;
DELETE FROM Segment_Fiyatlari;
DELETE FROM Protokol_Indirimleri;
DELETE FROM Personeller;
DELETE FROM Odemeler;
DELETE FROM Musteriler;
DELETE FROM Musteri_Ehliyetleri;
DELETE FROM Kiralamalar;
DELETE FROM Kiralama_Kontrol;
DELETE FROM Kiralama_Ek_Suruculer;
DELETE FROM Hasar_Servis_Sureci;
DELETE FROM Hasar_Kayitlari;
DELETE FROM Gecikme_Kayitlari;
DELETE FROM Fiyat_Hesap_Giris;
DELETE FROM Ehliyet_Siniflari;
DELETE FROM Bakim_Kayitlari;
DELETE FROM Araclar;
DELETE FROM Arac_Modelleri;
DELETE FROM Arac_Belgeleri;

-- Sanitized data snapshot.
INSERT INTO Ulkeler VALUES(1,'Türkiye','TR',1);
INSERT INTO Ulkeler VALUES(2,'Almanya','DE',1);
INSERT INTO Ulkeler VALUES(3,'Fransa','FR',1);
INSERT INTO Ulkeler VALUES(4,'İngiltere','GB',1);
INSERT INTO Ulkeler VALUES(5,'İtalya','IT',1);
INSERT INTO Ulkeler VALUES(6,'İspanya','ES',1);
INSERT INTO Ulkeler VALUES(7,'Hollanda','NL',1);
INSERT INTO Ulkeler VALUES(8,'Belçika','BE',1);
INSERT INTO Ulkeler VALUES(9,'Avusturya','AT',1);
INSERT INTO Ulkeler VALUES(10,'İsviçre','CH',1);
INSERT INTO Ulkeler VALUES(11,'Polonya','PL',1);
INSERT INTO Ulkeler VALUES(12,'Rusya','RU',0);
INSERT INTO Ulkeler VALUES(13,'Ukrayna','UA',0);
INSERT INTO Ulkeler VALUES(14,'Yunanistan','GR',0);
INSERT INTO Ulkeler VALUES(15,'Bulgaristan','BG',0);
INSERT INTO Ulkeler VALUES(16,'Amerika Birleşik Dev.','US',1);
INSERT INTO Ulkeler VALUES(17,'Kanada','CA',1);
INSERT INTO Ulkeler VALUES(18,'Avustralya','AU',1);
INSERT INTO Ulkeler VALUES(19,'Japonya','JP',0);
INSERT INTO Ulkeler VALUES(20,'Çin','CN',0);
INSERT INTO Ulkeler VALUES(21,'Güney Kore','KR',0);
INSERT INTO Ulkeler VALUES(22,'Hindistan','IN',1);
INSERT INTO Ulkeler VALUES(23,'İran','IR',0);
INSERT INTO Ulkeler VALUES(24,'Suudi Arabistan','SA',0);
INSERT INTO Ulkeler VALUES(25,'BAE','AE',0);
INSERT INTO Ulkeler VALUES(26,'Azerbaycan','AZ',1);
INSERT INTO Ulkeler VALUES(27,'Kazakistan','KZ',0);
INSERT INTO Ulkeler VALUES(28,'Romanya','RO',1);
INSERT INTO Ulkeler VALUES(29,'Macaristan','HU',1);
INSERT INTO Ulkeler VALUES(30,'Çekya','CZ',1);
INSERT INTO Musteriler VALUES(1,'Customer','Sample 001','1970-02-07','90000000001',NULL,'05000000001','customer001@example.test','Sample Address 001','Sample City 01',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(2,'Customer','Sample 002','1970-03-16','90000000002',NULL,'05000000002','customer002@example.test','Sample Address 002','Sample City 02',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(3,'Customer','Sample 003','1970-04-22','90000000003',NULL,'05000000003','customer003@example.test','Sample Address 003','Sample City 03',1,1,'Synthetic blacklist note','2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(4,'Customer','Sample 004','1970-05-29','90000000004',NULL,'05000000004','customer004@example.test','Sample Address 004','Sample City 04',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(5,'Customer','Sample 005','1970-07-05','90000000005',NULL,'05000000005','customer005@example.test','Sample Address 005','Sample City 05',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(6,'Customer','Sample 006','1970-08-11','90000000006',NULL,'05000000006','customer006@example.test','Sample Address 006','Sample City 01',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(7,'Customer','Sample 007','1970-09-17','90000000007',NULL,'05000000007','customer007@example.test','Sample Address 007','Sample City 02',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(8,'Customer','Sample 008','1970-10-24','90000000008',NULL,'05000000008','customer008@example.test','Sample Address 008','Sample City 03',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(9,'Customer','Sample 009','1970-11-30','90000000009',NULL,'05000000009','customer009@example.test','Sample Address 009','Sample City 04',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(10,'Customer','Sample 010','1971-01-06','90000000010',NULL,'05000000010','customer010@example.test','Sample Address 010','Sample City 05',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(11,'Customer','Sample 011','1971-02-12','90000000011',NULL,'05000000011','customer011@example.test','Sample Address 011','Sample City 01',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(12,'Customer','Sample 012','1971-03-21','90000000012',NULL,'05000000012','customer012@example.test','Sample Address 012','Sample City 02',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(13,'Customer','Sample 013','1971-04-27','90000000013',NULL,'05000000013','customer013@example.test','Sample Address 013','Sample City 03',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(14,'Customer','Sample 014','1971-06-03','90000000014',NULL,'05000000014','customer014@example.test','Sample Address 014','Sample City 04',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(15,'Customer','Sample 015','1971-07-10','90000000015',NULL,'05000000015','customer015@example.test','Sample Address 015','Sample City 05',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(16,'Customer','Sample 016','1971-08-16','90000000016',NULL,'05000000016','customer016@example.test','Sample Address 016','Sample City 01',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(17,'Customer','Sample 017','1971-09-22','90000000017',NULL,'05000000017','customer017@example.test','Sample Address 017','Sample City 02',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(18,'Customer','Sample 018','1971-10-29','90000000018',NULL,'05000000018','customer018@example.test','Sample Address 018','Sample City 03',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(19,'Customer','Sample 019','1971-12-05','90000000019',NULL,'05000000019','customer019@example.test','Sample Address 019','Sample City 04',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(20,'Customer','Sample 020','1972-01-11','90000000020',NULL,'05000000020','customer020@example.test','Sample Address 020','Sample City 05',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(21,'Customer','Sample 021','1972-02-17','90000000021',NULL,'05000000021','customer021@example.test','Sample Address 021','Sample City 01',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(22,'Customer','Sample 022','1972-03-25','90000000022',NULL,'05000000022','customer022@example.test','Sample Address 022','Sample City 02',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(23,'Customer','Sample 023','1972-05-01','90000000023',NULL,'05000000023','customer023@example.test','Sample Address 023','Sample City 03',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(24,'Customer','Sample 024','1972-06-07','90000000024',NULL,'05000000024','customer024@example.test','Sample Address 024','Sample City 04',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(25,'Customer','Sample 025','1972-07-14','90000000025',NULL,'05000000025','customer025@example.test','Sample Address 025','Sample City 05',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(26,'Customer','Sample 026','1972-08-20','90000000026',NULL,'05000000026','customer026@example.test','Sample Address 026','Sample City 01',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(27,'Customer','Sample 027','1972-09-26','90000000027',NULL,'05000000027','customer027@example.test','Sample Address 027','Sample City 02',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(28,'Customer','Sample 028','1972-11-02','90000000028',NULL,'05000000028','customer028@example.test','Sample Address 028','Sample City 03',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(29,'Customer','Sample 029','1972-12-09','90000000029',NULL,'05000000029','customer029@example.test','Sample Address 029','Sample City 04',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(30,'Customer','Sample 030','1973-01-15','90000000030',NULL,'05000000030','customer030@example.test','Sample Address 030','Sample City 05',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(31,'Customer','Sample 031','1973-02-21',NULL,'PPT00000031','05000000031','customer031@example.test','Sample Address 031','Sample City 01',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(32,'Customer','Sample 032','1973-03-30',NULL,'PPT00000032','05000000032','customer032@example.test','Sample Address 032','Sample City 02',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(33,'Customer','Sample 033','1973-05-06',NULL,'PPT00000033','05000000033','customer033@example.test','Sample Address 033','Sample City 03',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(34,'Customer','Sample 034','1973-06-12',NULL,'PPT00000034','05000000034','customer034@example.test','Sample Address 034','Sample City 04',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(35,'Customer','Sample 035','1973-07-19',NULL,'PPT00000035','05000000035','customer035@example.test','Sample Address 035','Sample City 05',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(36,'Customer','Sample 036','1973-08-25','90000000036',NULL,'05000000036','customer036@example.test','Sample Address 036','Sample City 01',1,1,'Synthetic blacklist note','2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(37,'Customer','Sample 037','1973-10-01','90000000037',NULL,'05000000037','customer037@example.test','Sample Address 037','Sample City 02',1,1,'Synthetic blacklist note','2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(38,'Customer','Sample 038','1973-11-07','90000000038',NULL,'05000000038','customer038@example.test','Sample Address 038','Sample City 03',1,1,'Synthetic blacklist note','2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(39,'Customer','Sample 039','1973-12-14','90000000039',NULL,'05000000039','customer039@example.test','Sample Address 039','Sample City 04',0,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(40,'Customer','Sample 040','1974-01-20','90000000040',NULL,'05000000040','customer040@example.test','Sample Address 040','Sample City 05',0,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(41,'Customer','Sample 041','1974-02-26','90000000041',NULL,'05000000041','customer041@example.test','Sample Address 041','Sample City 01',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(42,'Customer','Sample 042','1974-04-04','90000000042',NULL,'05000000042','customer042@example.test','Sample Address 042','Sample City 02',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(43,'Customer','Sample 043','1974-05-11','90000000043',NULL,'05000000043','customer043@example.test','Sample Address 043','Sample City 03',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(44,'Customer','Sample 044','1974-06-17','90000000044',NULL,'05000000044','customer044@example.test','Sample Address 044','Sample City 04',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(45,'Customer','Sample 045','1974-07-24','90000000045',NULL,'05000000045','customer045@example.test','Sample Address 045','Sample City 05',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(46,'Customer','Sample 046','1974-08-30','90000000046',NULL,'05000000046','customer046@example.test','Sample Address 046','Sample City 01',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(47,'Customer','Sample 047','1974-10-06','90000000047',NULL,'05000000047','customer047@example.test','Sample Address 047','Sample City 02',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(48,'Customer','Sample 048','1974-11-12','90000000048',NULL,'05000000048','customer048@example.test','Sample Address 048','Sample City 03',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(49,'Customer','Sample 049','1974-12-19','90000000049',NULL,'05000000049','customer049@example.test','Sample Address 049','Sample City 04',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(50,'Customer','Sample 050','1975-01-25','90000000050',NULL,'05000000050','customer050@example.test','Sample Address 050','Sample City 05',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(51,'Customer','Sample 051','1975-03-03','90000000051',NULL,'05000000051','customer051@example.test','Sample Address 051','Sample City 01',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(52,'Customer','Sample 052','1975-04-09','90000000052',NULL,'05000000052','customer052@example.test','Sample Address 052','Sample City 02',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(53,'Customer','Sample 053','1975-05-16','90000000053',NULL,'05000000053','customer053@example.test','Sample Address 053','Sample City 03',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(54,'Customer','Sample 054','1975-06-22','90000000054',NULL,'05000000054','customer054@example.test','Sample Address 054','Sample City 04',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(55,'Customer','Sample 055','1975-07-29','90000000055',NULL,'05000000055','customer055@example.test','Sample Address 055','Sample City 05',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(56,'Customer','Sample 056','1975-09-04','90000000056',NULL,'05000000056','customer056@example.test','Sample Address 056','Sample City 01',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(57,'Customer','Sample 057','1975-10-11','90000000057',NULL,'05000000057','customer057@example.test','Sample Address 057','Sample City 02',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(58,'Customer','Sample 058','1975-11-17','90000000058',NULL,'05000000058','customer058@example.test','Sample Address 058','Sample City 03',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(59,'Customer','Sample 059','1975-12-24','90000000059',NULL,'05000000059','customer059@example.test','Sample Address 059','Sample City 04',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(60,'Customer','Sample 060','1976-01-30','90000000060',NULL,'05000000060','customer060@example.test','Sample Address 060','Sample City 05',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(61,'Customer','Sample 061','1976-03-07','90000000061',NULL,'05000000061','customer061@example.test','Sample Address 061','Sample City 01',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(62,'Customer','Sample 062','1976-04-13','90000000062',NULL,'05000000062','customer062@example.test','Sample Address 062','Sample City 02',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(63,'Customer','Sample 063','1976-05-20','90000000063',NULL,'05000000063','customer063@example.test','Sample Address 063','Sample City 03',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(64,'Customer','Sample 064','1976-06-26','90000000064',NULL,'05000000064','customer064@example.test','Sample Address 064','Sample City 04',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(65,'Customer','Sample 065','1976-08-02','90000000065',NULL,'05000000065','customer065@example.test','Sample Address 065','Sample City 05',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(66,'Customer','Sample 066','1976-09-08','90000000066',NULL,'05000000066','customer066@example.test','Sample Address 066','Sample City 01',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(67,'Customer','Sample 067','1976-10-15','90000000067',NULL,'05000000067','customer067@example.test','Sample Address 067','Sample City 02',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(68,'Customer','Sample 068','1976-11-21','90000000068',NULL,'05000000068','customer068@example.test','Sample Address 068','Sample City 03',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(69,'Customer','Sample 069','1976-12-28','90000000069',NULL,'05000000069','customer069@example.test','Sample Address 069','Sample City 04',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(70,'Customer','Sample 070','1977-02-03','90000000070',NULL,'05000000070','customer070@example.test','Sample Address 070','Sample City 05',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(71,'Customer','Sample 071','1977-03-12','90000000071',NULL,'05000000071','customer071@example.test','Sample Address 071','Sample City 01',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(72,'Customer','Sample 072','1977-04-18','90000000072',NULL,'05000000072','customer072@example.test','Sample Address 072','Sample City 02',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(73,'Customer','Sample 073','1977-05-25','90000000073',NULL,'05000000073','customer073@example.test','Sample Address 073','Sample City 03',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(74,'Customer','Sample 074','1977-07-01','90000000074',NULL,'05000000074','customer074@example.test','Sample Address 074','Sample City 04',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(75,'Customer','Sample 075','1977-08-07','90000000075',NULL,'05000000075','customer075@example.test','Sample Address 075','Sample City 05',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(76,'Customer','Sample 076','1977-09-13','90000000076',NULL,'05000000076','customer076@example.test','Sample Address 076','Sample City 01',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(77,'Customer','Sample 077','1977-10-20','90000000077',NULL,'05000000077','customer077@example.test','Sample Address 077','Sample City 02',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(78,'Customer','Sample 078','1977-11-26','90000000078',NULL,'05000000078','customer078@example.test','Sample Address 078','Sample City 03',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(79,'Customer','Sample 079','1978-01-02','90000000079',NULL,'05000000079','customer079@example.test','Sample Address 079','Sample City 04',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(80,'Customer','Sample 080','1978-02-08','90000000080',NULL,'05000000080','customer080@example.test','Sample Address 080','Sample City 05',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(81,'Customer','Sample 081','1978-03-17','90000000081',NULL,'05000000081','customer081@example.test','Sample Address 081','Sample City 01',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(82,'Customer','Sample 082','1978-04-23','90000000082',NULL,'05000000082','customer082@example.test','Sample Address 082','Sample City 02',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(83,'Customer','Sample 083','1978-05-30','90000000083',NULL,'05000000083','customer083@example.test','Sample Address 083','Sample City 03',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(84,'Customer','Sample 084','1978-07-06','90000000084',NULL,'05000000084','customer084@example.test','Sample Address 084','Sample City 04',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(85,'Customer','Sample 085','1978-08-12','90000000085',NULL,'05000000085','customer085@example.test','Sample Address 085','Sample City 05',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(86,'Customer','Sample 086','1978-09-18','90000000086',NULL,'05000000086','customer086@example.test','Sample Address 086','Sample City 01',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(87,'Customer','Sample 087','1978-10-25','90000000087',NULL,'05000000087','customer087@example.test','Sample Address 087','Sample City 02',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(88,'Customer','Sample 088','1978-12-01','90000000088',NULL,'05000000088','customer088@example.test','Sample Address 088','Sample City 03',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(89,'Customer','Sample 089','1979-01-07','90000000089',NULL,'05000000089','customer089@example.test','Sample Address 089','Sample City 04',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(90,'Customer','Sample 090','1979-02-13','90000000090',NULL,'05000000090','customer090@example.test','Sample Address 090','Sample City 05',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(91,'Customer','Sample 091','1979-03-22','90000000091',NULL,'05000000091','customer091@example.test','Sample Address 091','Sample City 01',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(92,'Customer','Sample 092','1979-04-28','90000000092',NULL,'05000000092','customer092@example.test','Sample Address 092','Sample City 02',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(93,'Customer','Sample 093','1979-06-04','90000000093',NULL,'05000000093','customer093@example.test','Sample Address 093','Sample City 03',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(94,'Customer','Sample 094','1979-07-11','90000000094',NULL,'05000000094','customer094@example.test','Sample Address 094','Sample City 04',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(95,'Customer','Sample 095','1979-08-17','90000000095',NULL,'05000000095','customer095@example.test','Sample Address 095','Sample City 05',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(96,'Customer','Sample 096','1979-09-23','90000000096',NULL,'05000000096','customer096@example.test','Sample Address 096','Sample City 01',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(97,'Customer','Sample 097','1979-10-30','90000000097',NULL,'05000000097','customer097@example.test','Sample Address 097','Sample City 02',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(98,'Customer','Sample 098','1979-12-06','90000000098',NULL,'05000000098','customer098@example.test','Sample Address 098','Sample City 03',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(99,'Customer','Sample 099','1980-01-12','90000000099',NULL,'05000000099','customer099@example.test','Sample Address 099','Sample City 04',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Musteriler VALUES(100,'Customer','Sample 100','1980-02-18',NULL,'PPT00000100','05000000100','customer100@example.test','Sample Address 100','Sample City 05',1,0,NULL,'2026-04-26 15:59:38','2026-04-26 15:59:38');
INSERT INTO Ehliyet_Siniflari VALUES(1,'A1','Hafif motosiklet (125cc altı)');
INSERT INTO Ehliyet_Siniflari VALUES(2,'A2','Orta motosiklet');
INSERT INTO Ehliyet_Siniflari VALUES(3,'A','Ağır motosiklet');
INSERT INTO Ehliyet_Siniflari VALUES(4,'B','Otomobil (standart)');
INSERT INTO Ehliyet_Siniflari VALUES(5,'B1','Trikeye özgü hafif araç');
INSERT INTO Ehliyet_Siniflari VALUES(6,'BE','Otomobil + hafif römork');
INSERT INTO Ehliyet_Siniflari VALUES(7,'C1','Orta kamyon (3.5-7.5 ton)');
INSERT INTO Ehliyet_Siniflari VALUES(8,'C','Ağır kamyon (7.5 ton üzeri)');
INSERT INTO Ehliyet_Siniflari VALUES(9,'CE','Ağır kamyon + römork');
INSERT INTO Ehliyet_Siniflari VALUES(10,'D1','Minibüs (16 kişiye kadar)');
INSERT INTO Ehliyet_Siniflari VALUES(11,'D','Otobüs');
INSERT INTO Ehliyet_Siniflari VALUES(12,'DE','Otobüs + römork');
INSERT INTO Musteri_Ehliyetleri VALUES(1,1,4,'SYN-LIC-00001','2015-06-10','2030-06-10',1,1,NULL,'/sample-documents/licenses/license-00001.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(2,2,4,'SYN-LIC-00002','2012-03-22','2027-03-22',1,1,NULL,'/sample-documents/licenses/license-00002.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(3,3,4,'SYN-LIC-00003','2010-09-15','2028-09-15',1,1,NULL,'/sample-documents/licenses/license-00003.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(4,4,4,'SYN-LIC-00004','2014-01-08','2029-01-08',1,1,NULL,'/sample-documents/licenses/license-00004.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(5,5,4,'SYN-LIC-00005','2008-07-20','2028-07-20',1,1,NULL,'/sample-documents/licenses/license-00005.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(6,6,4,'SYN-LIC-00006','2016-11-30','2031-11-30',1,1,NULL,'/sample-documents/licenses/license-00006.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(7,7,4,'SYN-LIC-00007','2005-04-14','2030-04-14',1,1,NULL,'/sample-documents/licenses/license-00007.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(8,8,4,'SYN-LIC-00008','2013-08-05','2028-08-05',1,1,NULL,'/sample-documents/licenses/license-00008.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(9,9,4,'SYN-LIC-00009','2003-12-19','2028-12-19',1,1,NULL,'/sample-documents/licenses/license-00009.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(10,10,4,'SYN-LIC-00010','2017-05-25','2032-05-25',1,1,NULL,'/sample-documents/licenses/license-00010.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(11,11,4,'SYN-LIC-00011','2000-02-11','2030-02-11',1,1,NULL,'/sample-documents/licenses/license-00011.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(12,12,4,'SYN-LIC-00012','2011-10-07','2026-10-07',1,1,NULL,'/sample-documents/licenses/license-00012.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(13,13,4,'SYN-LIC-00013','2009-06-28','2029-06-28',1,1,NULL,'/sample-documents/licenses/license-00013.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(14,14,4,'SYN-LIC-00014','2014-03-16','2029-03-16',1,1,NULL,'/sample-documents/licenses/license-00014.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(15,15,4,'SYN-LIC-00015','2007-09-02','2027-09-02',1,1,NULL,'/sample-documents/licenses/license-00015.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(16,16,4,'SYN-LIC-00016','2016-12-20','2031-12-20',1,1,NULL,'/sample-documents/licenses/license-00016.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(17,17,4,'SYN-LIC-00017','2010-04-11','2030-04-11',1,1,NULL,'/sample-documents/licenses/license-00017.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(18,18,4,'SYN-LIC-00018','2004-07-30','2029-07-30',1,1,NULL,'/sample-documents/licenses/license-00018.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(19,19,4,'SYN-LIC-00019','2019-01-15','2035-01-15',1,1,NULL,'/sample-documents/licenses/license-00019.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(20,20,4,'SYN-LIC-00020','2015-08-22','2030-08-22',1,1,NULL,'/sample-documents/licenses/license-00020.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(21,21,4,'SYN-LIC-00021','2006-03-04','2031-03-04',1,1,NULL,'/sample-documents/licenses/license-00021.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(22,22,4,'SYN-LIC-00022','2018-10-17','2033-10-17',1,1,NULL,'/sample-documents/licenses/license-00022.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(23,23,4,'SYN-LIC-00023','2012-06-09','2027-06-09',1,1,NULL,'/sample-documents/licenses/license-00023.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(24,24,4,'SYN-LIC-00024','2003-11-28','2028-11-28',1,1,NULL,'/sample-documents/licenses/license-00024.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(25,25,4,'SYN-LIC-00025','2000-05-16','2030-05-16',1,1,NULL,'/sample-documents/licenses/license-00025.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(26,26,4,'SYN-LIC-00026','2020-02-08','2035-02-08',1,1,NULL,'/sample-documents/licenses/license-00026.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(27,27,4,'SYN-LIC-00027','2011-07-19','2031-07-19',1,1,NULL,'/sample-documents/licenses/license-00027.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(28,28,4,'SYN-LIC-00028','2008-12-03','2028-12-03',1,1,NULL,'/sample-documents/licenses/license-00028.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(29,29,4,'SYN-LIC-00029','2002-09-25','2027-09-25',1,1,NULL,'/sample-documents/licenses/license-00029.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(30,30,4,'SYN-LIC-00030','2017-04-13','2032-04-13',1,1,NULL,'/sample-documents/licenses/license-00030.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(31,31,4,'SYN-LIC-00031','2004-03-20','2034-03-20',2,0,'2024-01-10','/sample-documents/licenses/license-00031.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(32,32,4,'SYN-LIC-00032','2009-07-14','2029-07-14',3,0,'2023-11-05','/sample-documents/licenses/license-00032.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(33,33,4,'SYN-LIC-00033','2007-11-22','2027-11-22',4,0,'2024-03-15','/sample-documents/licenses/license-00033.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(34,34,4,'SYN-LIC-00034','2013-05-08','2033-05-08',6,0,'2024-02-20','/sample-documents/licenses/license-00034.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(35,35,4,'SYN-LIC-00035','2006-09-30','2031-09-30',5,0,'2023-12-01','/sample-documents/licenses/license-00035.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(36,36,4,'SYN-LIC-00036','2005-02-14','2030-02-14',1,1,NULL,'/sample-documents/licenses/license-00036.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(37,37,4,'SYN-LIC-00037','2007-08-22','2027-08-22',1,1,NULL,'/sample-documents/licenses/license-00037.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(38,38,4,'SYN-LIC-00038','2009-11-05','2029-11-05',1,1,NULL,'/sample-documents/licenses/license-00038.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(39,39,4,'SYN-LIC-00039','2016-06-18','2031-06-18',1,1,NULL,'/sample-documents/licenses/license-00039.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(40,40,4,'SYN-LIC-00040','2012-09-27','2027-09-27',1,1,NULL,'/sample-documents/licenses/license-00040.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(41,41,4,'SYN-LIC-00041','2013-04-22','2028-04-22',1,1,NULL,'/sample-documents/licenses/license-00041.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(42,42,4,'SYN-LIC-00042','2015-10-11','2030-10-11',1,1,NULL,'/sample-documents/licenses/license-00042.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(43,43,4,'SYN-LIC-00043','2010-07-04','2030-07-04',1,1,NULL,'/sample-documents/licenses/license-00043.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(44,44,4,'SYN-LIC-00044','2008-02-28','2028-02-28',1,1,NULL,'/sample-documents/licenses/license-00044.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(45,45,4,'SYN-LIC-00045','2003-11-15','2028-11-15',1,1,NULL,'/sample-documents/licenses/license-00045.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(46,46,4,'SYN-LIC-00046','2019-05-30','2034-05-30',1,1,NULL,'/sample-documents/licenses/license-00046.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(47,47,4,'SYN-LIC-00047','2012-01-17','2027-01-17',1,1,NULL,'/sample-documents/licenses/license-00047.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(48,48,4,'SYN-LIC-00048','2016-08-09','2031-08-09',1,1,NULL,'/sample-documents/licenses/license-00048.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(49,49,4,'SYN-LIC-00049','2007-03-25','2032-03-25',1,1,NULL,'/sample-documents/licenses/license-00049.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(50,50,4,'SYN-LIC-00050','2021-06-14','2036-06-14',1,1,NULL,'/sample-documents/licenses/license-00050.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(51,51,4,'SYN-LIC-00051','2009-12-02','2029-12-02',1,1,NULL,'/sample-documents/licenses/license-00051.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(52,52,4,'SYN-LIC-00052','2014-04-19','2034-04-19',1,1,NULL,'/sample-documents/licenses/license-00052.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(53,53,4,'SYN-LIC-00053','2011-09-07','2031-09-07',1,1,NULL,'/sample-documents/licenses/license-00053.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(54,54,4,'SYN-LIC-00054','2006-06-23','2026-06-23',1,1,NULL,'/sample-documents/licenses/license-00054.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(55,55,4,'SYN-LIC-00055','2018-02-10','2033-02-10',1,1,NULL,'/sample-documents/licenses/license-00055.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(56,56,4,'SYN-LIC-00056','2013-07-28','2028-07-28',1,1,NULL,'/sample-documents/licenses/license-00056.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(57,57,4,'SYN-LIC-00057','2010-11-15','2030-11-15',1,1,NULL,'/sample-documents/licenses/license-00057.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(58,58,4,'SYN-LIC-00058','2005-05-03','2030-05-03',1,1,NULL,'/sample-documents/licenses/license-00058.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(59,59,4,'SYN-LIC-00059','2020-08-20','2035-08-20',1,1,NULL,'/sample-documents/licenses/license-00059.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(60,60,4,'SYN-LIC-00060','2016-03-08','2031-03-08',1,1,NULL,'/sample-documents/licenses/license-00060.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(61,61,4,'SYN-LIC-00061','2008-10-26','2028-10-26',1,1,NULL,'/sample-documents/licenses/license-00061.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(62,62,4,'SYN-LIC-00062','2012-12-13','2032-12-13',1,1,NULL,'/sample-documents/licenses/license-00062.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(63,63,4,'SYN-LIC-00063','2003-07-31','2028-07-31',1,1,NULL,'/sample-documents/licenses/license-00063.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(64,64,4,'SYN-LIC-00064','2017-01-18','2032-01-18',1,1,NULL,'/sample-documents/licenses/license-00064.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(65,65,4,'SYN-LIC-00065','2009-05-06','2029-05-06',1,1,NULL,'/sample-documents/licenses/license-00065.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(66,66,4,'SYN-LIC-00066','2015-09-24','2030-09-24',1,1,NULL,'/sample-documents/licenses/license-00066.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(67,67,4,'SYN-LIC-00067','2011-02-12','2031-02-12',1,1,NULL,'/sample-documents/licenses/license-00067.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(68,68,4,'SYN-LIC-00068','2007-06-30','2027-06-30',1,1,NULL,'/sample-documents/licenses/license-00068.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(69,69,4,'SYN-LIC-00069','2019-10-17','2034-10-17',1,1,NULL,'/sample-documents/licenses/license-00069.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(70,70,4,'SYN-LIC-00070','2014-04-05','2029-04-05',1,1,NULL,'/sample-documents/licenses/license-00070.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(71,71,4,'SYN-LIC-00071','2006-08-23','2031-08-23',1,1,NULL,'/sample-documents/licenses/license-00071.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(72,72,4,'SYN-LIC-00072','2010-12-10','2030-12-10',1,1,NULL,'/sample-documents/licenses/license-00072.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(73,73,4,'SYN-LIC-00073','2004-03-28','2029-03-28',1,1,NULL,'/sample-documents/licenses/license-00073.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(74,74,4,'SYN-LIC-00074','2018-07-15','2033-07-15',1,1,NULL,'/sample-documents/licenses/license-00074.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(75,75,4,'SYN-LIC-00075','2013-11-03','2028-11-03',1,1,NULL,'/sample-documents/licenses/license-00075.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(76,76,4,'SYN-LIC-00076','2022-02-20','2037-02-20',1,1,NULL,'/sample-documents/licenses/license-00076.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(77,77,4,'SYN-LIC-00077','2009-06-08','2034-06-08',1,1,NULL,'/sample-documents/licenses/license-00077.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(78,78,4,'SYN-LIC-00078','2005-10-27','2030-10-27',1,1,NULL,'/sample-documents/licenses/license-00078.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(79,79,4,'SYN-LIC-00079','2016-04-14','2031-04-14',1,1,NULL,'/sample-documents/licenses/license-00079.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(80,80,4,'SYN-LIC-00080','2011-08-01','2031-08-01',1,1,NULL,'/sample-documents/licenses/license-00080.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(81,81,4,'SYN-LIC-00081','2008-01-19','2028-01-19',1,1,NULL,'/sample-documents/licenses/license-00081.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(82,82,4,'SYN-LIC-00082','2014-05-07','2029-05-07',1,1,NULL,'/sample-documents/licenses/license-00082.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(83,83,4,'SYN-LIC-00083','2020-09-24','2035-09-24',1,1,NULL,'/sample-documents/licenses/license-00083.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(84,84,4,'SYN-LIC-00084','2007-02-12','2032-02-12',1,1,NULL,'/sample-documents/licenses/license-00084.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(85,85,4,'SYN-LIC-00085','2012-06-29','2027-06-29',1,1,NULL,'/sample-documents/licenses/license-00085.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(86,86,4,'SYN-LIC-00086','2017-10-16','2032-10-16',1,1,NULL,'/sample-documents/licenses/license-00086.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(87,87,4,'SYN-LIC-00087','2003-04-04','2028-04-04',1,1,NULL,'/sample-documents/licenses/license-00087.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(88,88,4,'SYN-LIC-00088','2015-07-22','2030-07-22',1,1,NULL,'/sample-documents/licenses/license-00088.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(89,89,4,'SYN-LIC-00089','2010-11-09','2030-11-09',1,1,NULL,'/sample-documents/licenses/license-00089.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(90,90,4,'SYN-LIC-00090','2006-03-27','2031-03-27',1,1,NULL,'/sample-documents/licenses/license-00090.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(91,91,4,'SYN-LIC-00091','2019-07-14','2034-07-14',1,1,NULL,'/sample-documents/licenses/license-00091.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(92,92,4,'SYN-LIC-00092','2013-01-01','2028-01-01',1,1,NULL,'/sample-documents/licenses/license-00092.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(93,93,4,'SYN-LIC-00093','2009-04-19','2029-04-19',1,1,NULL,'/sample-documents/licenses/license-00093.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(94,94,4,'SYN-LIC-00094','2005-08-07','2030-08-07',1,1,NULL,'/sample-documents/licenses/license-00094.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(95,98,4,'SYN-LIC-00095','2002-11-25','2032-11-25',1,1,NULL,'/sample-documents/licenses/license-00095.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(96,99,4,'SYN-LIC-00096','1998-05-15','2028-05-15',1,1,NULL,'/sample-documents/licenses/license-00096.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(97,100,4,'SYN-LIC-00097','2006-09-03','2031-09-03',1,1,NULL,'/sample-documents/licenses/license-00097.pdf','Gecerli','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(98,95,4,'SYN-LIC-00098','2004-02-15','2023-02-15',1,1,NULL,'/sample-documents/licenses/license-00098.pdf','Suresi_Doldu','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(99,96,4,'SYN-LIC-00099','2010-06-28','2024-06-28',1,1,NULL,'/sample-documents/licenses/license-00099.pdf','Iptal','2026-04-26 15:59:58');
INSERT INTO Musteri_Ehliyetleri VALUES(100,97,4,'SYN-LIC-00100','2012-10-11','2032-10-11',1,1,NULL,'/sample-documents/licenses/license-00100.pdf','Suresi_Doldu','2026-04-26 15:59:58');
INSERT INTO Arac_Modelleri VALUES(1,4,'Brand 01','Model 01',2021,'Hatchback',5,268,1200.0,'Manuel','Benzin',5.5,'OnCekis');
INSERT INTO Arac_Modelleri VALUES(2,4,'Brand 02','Model 02',2022,'Sedan',5,520,1368.0,'Manuel','Benzin',5.799999999999999823,'OnCekis');
INSERT INTO Arac_Modelleri VALUES(3,4,'Brand 03','Model 03',2020,'Hatchback',5,285,1000.0,'Otomatik','Benzin',5.200000000000000177,'OnCekis');
INSERT INTO Arac_Modelleri VALUES(4,4,'Brand 04','Model 04',2021,'Hatchback',5,352,1200.0,'Manuel','Benzin',5.400000000000000355,'OnCekis');
INSERT INTO Arac_Modelleri VALUES(5,4,'Brand 05','Model 05',2022,'Sedan',5,470,1800.0,'Otomatik','Hibrit',3.799999999999999823,'OnCekis');
INSERT INTO Arac_Modelleri VALUES(6,4,'Brand 06','Model 06',2021,'Hatchback',5,380,1500.0,'Otomatik','Dizel',4.5,'OnCekis');
INSERT INTO Arac_Modelleri VALUES(7,4,'Brand 07','Model 07',2022,'Sedan',5,503,1600.0,'Otomatik','Benzin',6.200000000000000177,'OnCekis');
INSERT INTO Arac_Modelleri VALUES(8,4,'Brand 08','Model 08',2020,'Sedan',5,485,1500.0,'Manuel','Dizel',4.799999999999999823,'OnCekis');
INSERT INTO Arac_Modelleri VALUES(9,4,'Brand 09','Model 09',2021,'Sedan',5,600,2000.0,'Otomatik','Dizel',4.599999999999999644,'OnCekis');
INSERT INTO Arac_Modelleri VALUES(10,4,'Brand 10','Model 10',2022,'Sedan',5,480,2000.0,'Otomatik','Benzin',7.200000000000000177,'ArkaCekis');
INSERT INTO Arac_Modelleri VALUES(11,4,'Brand 11','Model 11',2022,'Sedan',5,480,2000.0,'Otomatik','Benzin',6.799999999999999823,'DortCekis');
INSERT INTO Arac_Modelleri VALUES(12,4,'Brand 12','Model 12',2021,'Sedan',5,455,1500.0,'Otomatik','Dizel',5.400000000000000355,'ArkaCekis');
INSERT INTO Arac_Modelleri VALUES(13,4,'Brand 13','Model 13',2022,'Sedan',5,442,2000.0,'Otomatik','Hibrit',4.5,'OnCekis');
INSERT INTO Arac_Modelleri VALUES(14,4,'Brand 14','Model 14',2021,'Sedan',5,454,2500.0,'Otomatik','Hibrit',4.799999999999999823,'OnCekis');
INSERT INTO Arac_Modelleri VALUES(15,4,'Brand 15','Model 15',2023,'Sedan',5,530,2000.0,'Otomatik','Benzin',8.5,'ArkaCekis');
INSERT INTO Arac_Modelleri VALUES(16,4,'Brand 16','Model 16',2023,'Sedan',5,540,2000.0,'Otomatik','Dizel',6.200000000000000177,'ArkaCekis');
INSERT INTO Arac_Modelleri VALUES(17,4,'Brand 17','Model 17',2022,'Sedan',5,530,3000.0,'Otomatik','Dizel',6.0,'DortCekis');
INSERT INTO Arac_Modelleri VALUES(18,4,'Brand 18','Model 18',2022,'Sedan',4,495,2900.0,'Otomatik','Hibrit',7.200000000000000177,'DortCekis');
INSERT INTO Arac_Modelleri VALUES(19,4,'Brand 19','Model 19',2022,'SUV',5,580,2500.0,'Otomatik','Hibrit',4.799999999999999823,'DortCekis');
INSERT INTO Arac_Modelleri VALUES(20,4,'Brand 20','Model 20',2021,'SUV',5,513,1600.0,'Otomatik','Dizel',5.200000000000000177,'DortCekis');
INSERT INTO Arac_Modelleri VALUES(21,4,'Brand 21','Model 21',2022,'SUV',5,650,3000.0,'Otomatik','Dizel',6.799999999999999823,'DortCekis');
INSERT INTO Arac_Modelleri VALUES(22,4,'Brand 22','Model 22',2021,'SUV',5,615,1500.0,'Otomatik','Dizel',5.5,'DortCekis');
INSERT INTO Arac_Modelleri VALUES(23,4,'Brand 23','Model 23',2022,'SUV',5,528,1500.0,'Otomatik','Hibrit',4.900000000000000355,'DortCekis');
INSERT INTO Arac_Modelleri VALUES(24,4,'Brand 24','Model 24',2021,'Minivan',7,572,1600.0,'Manuel','Dizel',5.799999999999999823,'OnCekis');
INSERT INTO Arac_Modelleri VALUES(25,4,'Brand 25','Model 25',2020,'Minivan',7,710,1600.0,'Otomatik','Benzin',7.5,'OnCekis');
INSERT INTO Arac_Modelleri VALUES(26,4,'Brand 26','Model 26',2022,'Minivan',7,785,2000.0,'Otomatik','Dizel',6.200000000000000177,'OnCekis');
INSERT INTO Arac_Modelleri VALUES(27,4,'Brand 27','Model 27',2021,'Minivan',7,743,1600.0,'Otomatik','Dizel',5.700000000000000177,'OnCekis');
INSERT INTO Arac_Modelleri VALUES(28,7,'Brand 28','Model 28',2022,'Panelvan',3,6000,2000.0,'Manuel','Dizel',9.5,'ArkaCekis');
INSERT INTO Arac_Modelleri VALUES(29,7,'Brand 29','Model 29',2021,'Panelvan',3,7500,2100.0,'Manuel','Dizel',10.19999999999999928,'ArkaCekis');
INSERT INTO Arac_Modelleri VALUES(30,7,'Brand 30','Model 30',2022,'Panelvan',3,7200,2000.0,'Manuel','Dizel',9.80000000000000072,'ArkaCekis');
INSERT INTO Araclar VALUES(1,1,'00 SYN 001','SYNVIN00000000001','SYNENG0000001','Beyaz',45200,'Bakimda','Synthetic Policy 001',1,0,'0037','Ekonomi','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(2,1,'00 SYN 002','SYNVIN00000000002','SYNENG0000002','Gri',62100,'Bakimda','Synthetic Policy 002',1,0,'0074','Ekonomi','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(3,2,'00 SYN 003','SYNVIN00000000003','SYNENG0000003','Siyah',38900,'Kiralanabilir','Synthetic Policy 003',1,0,'0111','Ekonomi','2026-04-26 15:59:24','2026-05-20 22:11:14');
INSERT INTO Araclar VALUES(4,2,'00 SYN 004','SYNVIN00000000004','SYNENG0000004','Kırmızı',71500,'Kirada','Synthetic Policy 004',1,0,'0148','Ekonomi','2026-04-26 15:59:24','2026-05-20 22:40:11');
INSERT INTO Araclar VALUES(5,3,'00 SYN 005','SYNVIN00000000005','SYNENG0000005','Mavi',29000,'Bakimda','Synthetic Policy 005',1,0,'0185','Ekonomi','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(6,3,'00 SYN 006','SYNVIN00000000006','SYNENG0000006','Beyaz',55300,'Kirada','Synthetic Policy 006',1,0,'0222','Ekonomi','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(7,4,'00 SYN 007','SYNVIN00000000007','SYNENG0000007','Gümüş',48700,'Kiralanabilir','Synthetic Policy 007',1,1,'0259','Ekonomi','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(8,4,'00 SYN 008','SYNVIN00000000008','SYNENG0000008','Beyaz',33200,'Kirada','Synthetic Policy 008',1,0,'0296','Ekonomi','2026-04-26 15:59:24','2026-05-20 22:11:14');
INSERT INTO Araclar VALUES(9,1,'00 SYN 009','SYNVIN00000000009','SYNENG0000009','Lacivert',59800,'Kiralanabilir','Synthetic Policy 009',1,0,'0333','Ekonomi','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(10,1,'00 SYN 010','SYNVIN00000000010','SYNENG0000010','Gri',41100,'Kiralanabilir','Synthetic Policy 010',1,0,'0370','Ekonomi','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(11,2,'00 SYN 011','SYNVIN00000000011','SYNENG0000011','Beyaz',26500,'Kirada','Synthetic Policy 011',1,0,'0407','Ekonomi','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(12,2,'00 SYN 012','SYNVIN00000000012','SYNENG0000012','Kırmızı',83400,'Bakimda','Synthetic Policy 012',1,0,'0444','Ekonomi','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(13,3,'00 SYN 013','SYNVIN00000000013','SYNENG0000013','Beyaz',37900,'Kirada','Synthetic Policy 013',1,1,'0481','Ekonomi','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(14,4,'00 SYN 014','SYNVIN00000000014','SYNENG0000014','Gri',52200,'Kirada','Synthetic Policy 014',1,0,'0518','Ekonomi','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(15,1,'00 SYN 015','SYNVIN00000000015','SYNENG0000015','Siyah',44600,'Kiralanabilir','Synthetic Policy 015',1,0,'0555','Ekonomi','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(16,2,'00 SYN 016','SYNVIN00000000016','SYNENG0000016','Mavi',67300,'Bakimda','Synthetic Policy 016',1,0,'0592','Ekonomi','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(17,3,'00 SYN 017','SYNVIN00000000017','SYNENG0000017','Beyaz',31800,'Bakimda','Synthetic Policy 017',1,0,'0629','Ekonomi','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(18,4,'00 SYN 018','SYNVIN00000000018','SYNENG0000018','Gümüş',78100,'Bakimda','Synthetic Policy 018',1,1,'0666','Ekonomi','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(19,1,'00 SYN 019','SYNVIN00000000019','SYNENG0000019','Beyaz',22700,'Kiralanabilir','Synthetic Policy 019',1,0,'0703','Ekonomi','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(20,2,'00 SYN 020','SYNVIN00000000020','SYNENG0000020','Lacivert',56900,'Pasif','Synthetic Policy 020',1,0,'0740','Ekonomi','2026-04-26 15:59:24','2026-04-26 16:29:33');
INSERT INTO Araclar VALUES(21,5,'00 SYN 021','SYNVIN00000000021','SYNENG0000021','Gri',38400,'Kiralanabilir','Synthetic Policy 021',1,0,'0777','Orta','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(22,5,'00 SYN 022','SYNVIN00000000022','SYNENG0000022','Beyaz',51200,'Bakimda','Synthetic Policy 022',1,0,'0814','Orta','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(23,6,'00 SYN 023','SYNVIN00000000023','SYNENG0000023','Siyah',43700,'Bakimda','Synthetic Policy 023',1,0,'0851','Orta','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(24,6,'00 SYN 024','SYNVIN00000000024','SYNENG0000024','Beyaz',29900,'Kiralanabilir','Synthetic Policy 024',1,1,'0888','Orta','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(25,7,'00 SYN 025','SYNVIN00000000025','SYNENG0000025','Kırmızı',66800,'Kiralanabilir','Synthetic Policy 025',1,0,'0925','Orta','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(26,7,'00 SYN 026','SYNVIN00000000026','SYNENG0000026','Gri',55100,'Kirada','Synthetic Policy 026',1,0,'0962','Orta','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(27,8,'00 SYN 027','SYNVIN00000000027','SYNENG0000027','Mavi',48300,'Bakimda','Synthetic Policy 027',1,0,'0999','Orta','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(28,8,'00 SYN 028','SYNVIN00000000028','SYNENG0000028','Beyaz',37600,'Kiralanabilir','Synthetic Policy 028',1,0,'1036','Orta','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(29,9,'00 SYN 029','SYNVIN00000000029','SYNENG0000029','Gümüş',72400,'Kirada','Synthetic Policy 029',1,1,'1073','Orta','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(30,9,'00 SYN 030','SYNVIN00000000030','SYNENG0000030','Siyah',44900,'Kiralanabilir','Synthetic Policy 030',1,0,'1110','Orta','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(31,5,'00 SYN 031','SYNVIN00000000031','SYNENG0000031','Beyaz',31700,'Kiralanabilir','Synthetic Policy 031',1,0,'1147','Orta','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(32,6,'00 SYN 032','SYNVIN00000000032','SYNENG0000032','Lacivert',59300,'Bakimda','Synthetic Policy 032',1,0,'1184','Orta','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(33,7,'00 SYN 033','SYNVIN00000000033','SYNENG0000033','Gri',46700,'Kirada','Synthetic Policy 033',1,0,'1221','Orta','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(34,8,'00 SYN 034','SYNVIN00000000034','SYNENG0000034','Kırmızı',63200,'Kiralanabilir','Synthetic Policy 034',1,0,'1258','Orta','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(35,9,'00 SYN 035','SYNVIN00000000035','SYNENG0000035','Beyaz',28800,'Kirada','Synthetic Policy 035',1,1,'1295','Orta','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(36,5,'00 SYN 036','SYNVIN00000000036','SYNENG0000036','Gümüş',78600,'Kiralanabilir','Synthetic Policy 036',1,0,'1332','Orta','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(37,6,'00 SYN 037','SYNVIN00000000037','SYNENG0000037','Beyaz',35400,'Pasif','Synthetic Policy 037',1,0,'1369','Orta','2026-04-26 15:59:24','2026-04-26 16:29:33');
INSERT INTO Araclar VALUES(38,7,'00 SYN 038','SYNVIN00000000038','SYNENG0000038','Siyah',54800,'Kiralanabilir','Synthetic Policy 038',1,0,'1406','Orta','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(39,8,'00 SYN 039','SYNVIN00000000039','SYNENG0000039','Mavi',41200,'Kiralanabilir','Synthetic Policy 039',1,0,'1443','Orta','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(40,9,'00 SYN 040','SYNVIN00000000040','SYNENG0000040','Beyaz',67900,'Kiralanabilir','Synthetic Policy 040',1,1,'1480','Orta','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(41,10,'00 SYN 041','SYNVIN00000000041','SYNENG0000041','Siyah',32600,'Bakimda','Synthetic Policy 041',1,0,'1517','Ust','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(42,11,'00 SYN 042','SYNVIN00000000042','SYNENG0000042','Gri',48100,'Kiralanabilir','Synthetic Policy 042',1,0,'1554','Ust','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(43,12,'00 SYN 043','SYNVIN00000000043','SYNENG0000043','Beyaz',39800,'Bakimda','Synthetic Policy 043',1,0,'1591','Ust','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(44,13,'00 SYN 044','SYNVIN00000000044','SYNENG0000044','Gümüş',27300,'Kiralanabilir','Synthetic Policy 044',1,1,'1628','Ust','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(45,14,'00 SYN 045','SYNVIN00000000045','SYNENG0000045','Siyah',53700,'Bakimda','Synthetic Policy 045',1,0,'1665','Ust','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(46,10,'00 SYN 046','SYNVIN00000000046','SYNENG0000046','Beyaz',44500,'Bakimda','Synthetic Policy 046',1,0,'1702','Ust','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(47,11,'00 SYN 047','SYNVIN00000000047','SYNENG0000047','Lacivert',61200,'Kiralanabilir','Synthetic Policy 047',1,0,'1739','Ust','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(48,12,'00 SYN 048','SYNVIN00000000048','SYNENG0000048','Gri',36900,'Kiralanabilir','Synthetic Policy 048',1,0,'1776','Ust','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(49,13,'00 SYN 049','SYNVIN00000000049','SYNENG0000049','Beyaz',29100,'Kiralanabilir','Synthetic Policy 049',1,1,'1813','Ust','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(50,14,'00 SYN 050','SYNVIN00000000050','SYNENG0000050','Gümüş',71800,'Kirada','Synthetic Policy 050',1,0,'1850','Ust','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(51,10,'00 SYN 051','SYNVIN00000000051','SYNENG0000051','Siyah',43400,'Kiralanabilir','Synthetic Policy 051',1,0,'1887','Ust','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(52,11,'00 SYN 052','SYNVIN00000000052','SYNENG0000052','Kırmızı',58700,'Kirada','Synthetic Policy 052',1,0,'1924','Ust','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(53,12,'00 SYN 053','SYNVIN00000000053','SYNENG0000053','Beyaz',35200,'Kiralanabilir','Synthetic Policy 053',1,0,'1961','Ust','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(54,13,'00 SYN 054','SYNVIN00000000054','SYNENG0000054','Gri',26800,'Kiralanabilir','Synthetic Policy 054',1,1,'1998','Ust','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(55,14,'00 SYN 055','SYNVIN00000000055','SYNENG0000055','Mavi',69300,'Kiralanabilir','Synthetic Policy 055',1,0,'2035','Ust','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(56,15,'00 SYN 056','SYNVIN00000000056','SYNENG0000056','Siyah',28400,'Kiralanabilir','Synthetic Policy 056',1,0,'2072','Luks','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(57,16,'00 SYN 057','SYNVIN00000000057','SYNENG0000057','Lacivert',41700,'Bakimda','Synthetic Policy 057',1,0,'2109','Luks','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(58,17,'00 SYN 058','SYNVIN00000000058','SYNENG0000058','Gri',33900,'Kiralanabilir','Synthetic Policy 058',1,0,'2146','Luks','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(59,18,'00 SYN 059','SYNVIN00000000059','SYNENG0000059','Beyaz',19200,'Kiralanabilir','Synthetic Policy 059',1,1,'2183','Luks','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(60,15,'00 SYN 060','SYNVIN00000000060','SYNENG0000060','Siyah',56800,'Kirada','Synthetic Policy 060',1,0,'2220','Luks','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(61,16,'00 SYN 061','SYNVIN00000000061','SYNENG0000061','Gümüş',37200,'Kiralanabilir','Synthetic Policy 061',1,0,'2257','Luks','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(62,17,'00 SYN 062','SYNVIN00000000062','SYNENG0000062','Beyaz',44600,'Kiralanabilir','Synthetic Policy 062',1,0,'2294','Luks','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(63,18,'00 SYN 063','SYNVIN00000000063','SYNENG0000063','Siyah',22900,'Kirada','Synthetic Policy 063',1,1,'2331','Luks','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(64,15,'00 SYN 064','SYNVIN00000000064','SYNENG0000064','Lacivert',61300,'Kiralanabilir','Synthetic Policy 064',1,0,'2368','Luks','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(65,16,'00 SYN 065','SYNVIN00000000065','SYNENG0000065','Beyaz',49700,'Kiralanabilir','Synthetic Policy 065',1,0,'2405','Luks','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(66,17,'00 SYN 066','SYNVIN00000000066','SYNENG0000066','Gri',31500,'Kiralanabilir','Synthetic Policy 066',1,0,'2442','Luks','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(67,18,'00 SYN 067','SYNVIN00000000067','SYNENG0000067','Kırmızı',24800,'Kiralanabilir','Synthetic Policy 067',1,1,'2479','Luks','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(68,19,'00 SYN 068','SYNVIN00000000068','SYNENG0000068','Beyaz',45300,'Bakimda','Synthetic Policy 068',1,0,'2516','SUV','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(69,19,'00 SYN 069','SYNVIN00000000069','SYNENG0000069','Gri',62100,'Kiralanabilir','Synthetic Policy 069',1,1,'2553','SUV','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(70,20,'00 SYN 070','SYNVIN00000000070','SYNENG0000070','Siyah',38800,'Bakimda','Synthetic Policy 070',1,0,'2590','SUV','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(71,20,'00 SYN 071','SYNVIN00000000071','SYNENG0000071','Beyaz',57400,'Kiralanabilir','Synthetic Policy 071',1,0,'2627','SUV','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(72,21,'00 SYN 072','SYNVIN00000000072','SYNENG0000072','Lacivert',29600,'Kiralanabilir','Synthetic Policy 072',1,0,'2664','SUV','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(73,21,'00 SYN 073','SYNVIN00000000073','SYNENG0000073','Siyah',74900,'Kiralanabilir','Synthetic Policy 073',1,1,'2701','SUV','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(74,22,'00 SYN 074','SYNVIN00000000074','SYNENG0000074','Gümüş',43200,'Kirada','Synthetic Policy 074',1,0,'2738','SUV','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(75,22,'00 SYN 075','SYNVIN00000000075','SYNENG0000075','Beyaz',31900,'Kiralanabilir','Synthetic Policy 075',1,0,'2775','SUV','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(76,23,'00 SYN 076','SYNVIN00000000076','SYNENG0000076','Gri',67800,'Kirada','Synthetic Policy 076',1,1,'2812','SUV','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(77,23,'00 SYN 077','SYNVIN00000000077','SYNENG0000077','Kırmızı',48500,'Kiralanabilir','Synthetic Policy 077',1,0,'2849','SUV','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(78,19,'00 SYN 078','SYNVIN00000000078','SYNENG0000078','Beyaz',26700,'Kirada','Synthetic Policy 078',1,0,'2886','SUV','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(79,20,'00 SYN 079','SYNVIN00000000079','SYNENG0000079','Siyah',55300,'Kiralanabilir','Synthetic Policy 079',1,0,'2923','SUV','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(80,21,'00 SYN 080','SYNVIN00000000080','SYNENG0000080','Gri',39100,'Kirada','Synthetic Policy 080',1,1,'2960','SUV','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(81,22,'00 SYN 081','SYNVIN00000000081','SYNENG0000081','Beyaz',71600,'Kiralanabilir','Synthetic Policy 081',1,0,'2997','SUV','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(82,23,'00 SYN 082','SYNVIN00000000082','SYNENG0000082','Lacivert',44800,'Pasif','Synthetic Policy 082',1,0,'3034','SUV','2026-04-26 15:59:24','2026-04-26 16:29:33');
INSERT INTO Araclar VALUES(83,19,'00 SYN 083','SYNVIN00000000083','SYNENG0000083','Beyaz',33600,'Kiralanabilir','Synthetic Policy 083',1,1,'3071','SUV','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(84,20,'00 SYN 084','SYNVIN00000000084','SYNENG0000084','Gri',58900,'Kiralanabilir','Synthetic Policy 084',1,0,'3108','SUV','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(85,21,'00 SYN 085','SYNVIN00000000085','SYNENG0000085','Siyah',47200,'Bakimda','Synthetic Policy 085',1,0,'3145','SUV','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(86,24,'00 SYN 086','SYNVIN00000000086','SYNENG0000086','Beyaz',52400,'Kiralanabilir','Synthetic Policy 086',1,0,'3182','Minivan','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(87,24,'00 SYN 087','SYNVIN00000000087','SYNENG0000087','Gri',39700,'Kiralanabilir','Synthetic Policy 087',1,0,'3219','Minivan','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(88,25,'00 SYN 088','SYNVIN00000000088','SYNENG0000088','Lacivert',67300,'Bakimda','Synthetic Policy 088',1,1,'3256','Minivan','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(89,25,'00 SYN 089','SYNVIN00000000089','SYNENG0000089','Beyaz',44100,'Bakimda','Synthetic Policy 089',1,0,'3293','Minivan','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(90,26,'00 SYN 090','SYNVIN00000000090','SYNENG0000090','Siyah',31800,'Kiralanabilir','Synthetic Policy 090',1,0,'3330','Minivan','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(91,26,'00 SYN 091','SYNVIN00000000091','SYNENG0000091','Gümüş',58600,'Kiralanabilir','Synthetic Policy 091',1,0,'3367','Minivan','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(92,27,'00 SYN 092','SYNVIN00000000092','SYNENG0000092','Beyaz',43500,'Bakimda','Synthetic Policy 092',1,1,'3404','Minivan','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(93,27,'00 SYN 093','SYNVIN00000000093','SYNENG0000093','Gri',76200,'Kirada','Synthetic Policy 093',1,0,'3441','Minivan','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(94,24,'00 SYN 094','SYNVIN00000000094','SYNENG0000094','Kırmızı',28900,'Kirada','Synthetic Policy 094',1,0,'3478','Minivan','2026-04-26 15:59:24','2026-04-26 15:59:58');
INSERT INTO Araclar VALUES(95,25,'00 SYN 095','SYNVIN00000000095','SYNENG0000095','Beyaz',61400,'Kiralanabilir','Synthetic Policy 095',1,0,'3515','Minivan','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(96,28,'00 SYN 096','SYNVIN00000000096','SYNENG0000096','Beyaz',89300,'Kiralanabilir','Synthetic Policy 096',1,0,NULL,'Ticari','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(97,28,'00 SYN 097','SYNVIN00000000097','SYNENG0000097','Gri',103600,'Kiralanabilir','Synthetic Policy 097',1,0,NULL,'Ticari','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(98,29,'00 SYN 098','SYNVIN00000000098','SYNENG0000098','Beyaz',76400,'Kiralanabilir','Synthetic Policy 098',1,0,NULL,'Ticari','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(99,29,'00 SYN 099','SYNVIN00000000099','SYNENG0000099','Gümüş',94800,'Kiralanabilir','Synthetic Policy 099',1,0,NULL,'Ticari','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(100,30,'00 SYN 100','SYNVIN00000000100','SYNENG0000100','Beyaz',87100,'Pasif','Synthetic Policy 100',1,0,NULL,'Ticari','2026-04-26 15:59:24','2026-04-26 16:29:33');
INSERT INTO Araclar VALUES(101,30,'00 SYN 101','SYNVIN00000000101','SYNENG0000101','Gri',112400,'Kiralanabilir','Synthetic Policy 101',1,0,NULL,'Ticari','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(102,28,'00 SYN 102','SYNVIN00000000102','SYNENG0000102','Beyaz',68200,'Kiralanabilir','Synthetic Policy 102',1,0,NULL,'Ticari','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(103,29,'00 SYN 103','SYNVIN00000000103','SYNENG0000103','Siyah',85600,'Kiralanabilir','Synthetic Policy 103',1,0,NULL,'Ticari','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(104,30,'00 SYN 104','SYNVIN00000000104','SYNENG0000104','Gri',97300,'Kiralanabilir','Synthetic Policy 104',1,0,NULL,'Ticari','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Araclar VALUES(105,28,'00 SYN 105','SYNVIN00000000105','SYNENG0000105','Beyaz',73900,'Kiralanabilir','Synthetic Policy 105',1,0,NULL,'Ticari','2026-04-26 15:59:24','2026-04-26 15:59:24');
INSERT INTO Arac_Belgeleri VALUES(1,1,'Ruhsat','DOC-000001','2021-03-01','2031-03-01','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(2,1,'Trafik Sigortasi','DOC-000002','2024-03-01','2026-03-01','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(3,1,'Kasko','DOC-000003','2024-03-01','2025-09-01','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(4,1,'Muayene','DOC-000004','2023-09-10','2025-09-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(5,2,'Ruhsat','DOC-000005','2021-04-15','2031-04-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(6,2,'Trafik Sigortasi','DOC-000006','2024-04-15','2026-04-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(7,2,'Kasko','DOC-000007','2024-04-15','2025-10-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(8,2,'Muayene','DOC-000008','2023-10-20','2025-10-20','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(9,3,'Ruhsat','DOC-000009','2022-01-10','2032-01-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(10,3,'Trafik Sigortasi','DOC-000010','2024-01-10','2026-01-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(11,3,'Kasko','DOC-000011','2024-01-10','2025-07-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(12,3,'Muayene','DOC-000012','2024-01-15','2026-01-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(13,4,'Ruhsat','DOC-000013','2022-02-20','2032-02-20','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(14,4,'Trafik Sigortasi','DOC-000014','2024-02-20','2026-02-20','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(15,4,'Kasko','DOC-000015','2024-02-20','2025-08-20','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(16,4,'Muayene','DOC-000016','2023-08-25','2025-08-25','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(17,5,'Ruhsat','DOC-000017','2020-06-05','2030-06-05','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(18,5,'Trafik Sigortasi','DOC-000018','2024-06-05','2026-06-05','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(19,5,'Kasko','DOC-000019','2024-06-05','2025-12-05','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(20,5,'Muayene','DOC-000020','2024-06-10','2026-06-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(21,6,'Ruhsat','DOC-000021','2020-07-18','2030-07-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(22,6,'Trafik Sigortasi','DOC-000022','2024-07-18','2026-07-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(23,6,'Kasko','DOC-000023','2024-07-18','2026-01-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(24,6,'Muayene','DOC-000024','2024-07-20','2026-07-20','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(25,7,'Ruhsat','DOC-000025','2021-09-12','2031-09-12','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(26,7,'Trafik Sigortasi','DOC-000026','2024-09-12','2026-09-12','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(27,7,'Kasko','DOC-000027','2024-09-12','2026-03-12','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(28,7,'Muayene','DOC-000028','2023-09-15','2025-09-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(29,8,'Ruhsat','DOC-000029','2021-10-25','2031-10-25','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(30,8,'Trafik Sigortasi','DOC-000030','2024-10-25','2026-10-25','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(31,8,'Kasko','DOC-000031','2024-10-25','2026-04-25','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(32,8,'Muayene','DOC-000032','2024-10-28','2026-10-28','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(33,9,'Ruhsat','DOC-000033','2021-11-08','2031-11-08','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(34,9,'Trafik Sigortasi','DOC-000034','2024-11-08','2026-11-08','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(35,9,'Kasko','DOC-000035','2024-11-08','2026-05-08','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(36,9,'Muayene','DOC-000036','2024-11-10','2026-11-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(37,10,'Ruhsat','DOC-000037','2021-12-20','2031-12-20','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(38,10,'Trafik Sigortasi','DOC-000038','2024-12-20','2026-12-20','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(39,10,'Kasko','DOC-000039','2024-12-20','2026-06-20','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(40,10,'Muayene','DOC-000040','2024-12-22','2026-12-22','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(41,11,'Ruhsat','DOC-000041','2022-01-05','2032-01-05','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(42,11,'Trafik Sigortasi','DOC-000042','2025-01-05','2027-01-05','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(43,11,'Kasko','DOC-000043','2025-01-05','2026-07-05','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(44,11,'Muayene','DOC-000044','2025-01-08','2027-01-08','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(45,12,'Ruhsat','DOC-000045','2022-02-18','2032-02-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(46,12,'Trafik Sigortasi','DOC-000046','2025-02-18','2027-02-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(47,12,'Kasko','DOC-000047','2025-02-18','2026-08-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(48,12,'Muayene','DOC-000048','2025-02-20','2027-02-20','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(49,13,'Ruhsat','DOC-000049','2020-03-02','2030-03-02','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(50,13,'Trafik Sigortasi','DOC-000050','2025-03-02','2027-03-02','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(51,13,'Kasko','DOC-000051','2025-03-02','2026-09-02','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(52,13,'Muayene','DOC-000052','2025-03-05','2027-03-05','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(53,14,'Ruhsat','DOC-000053','2021-04-15','2031-04-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(54,14,'Trafik Sigortasi','DOC-000054','2025-04-15','2027-04-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(55,14,'Kasko','DOC-000055','2025-04-15','2026-10-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(56,14,'Muayene','DOC-000056','2025-04-18','2027-04-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(57,15,'Ruhsat','DOC-000057','2021-05-28','2031-05-28','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(58,15,'Trafik Sigortasi','DOC-000058','2025-05-28','2027-05-28','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(59,15,'Kasko','DOC-000059','2025-05-28','2026-11-28','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(60,15,'Muayene','DOC-000060','2025-05-30','2027-05-30','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(61,16,'Ruhsat','DOC-000061','2022-06-10','2032-06-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(62,16,'Trafik Sigortasi','DOC-000062','2025-06-10','2027-06-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(63,16,'Kasko','DOC-000063','2025-06-10','2026-12-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(64,16,'Muayene','DOC-000064','2025-06-12','2027-06-12','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(65,17,'Ruhsat','DOC-000065','2020-07-22','2030-07-22','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(66,17,'Trafik Sigortasi','DOC-000066','2025-07-22','2027-07-22','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(67,17,'Kasko','DOC-000067','2025-07-22','2027-01-22','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(68,17,'Muayene','DOC-000068','2025-07-25','2027-07-25','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(69,18,'Ruhsat','DOC-000069','2021-09-05','2031-09-05','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(70,18,'Trafik Sigortasi','DOC-000070','2025-09-05','2027-09-05','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(71,18,'Kasko','DOC-000071','2025-09-05','2027-03-05','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(72,18,'Muayene','DOC-000072','2025-09-08','2027-09-08','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(73,19,'Ruhsat','DOC-000073','2021-10-18','2031-10-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(74,19,'Trafik Sigortasi','DOC-000074','2025-10-18','2027-10-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(75,19,'Kasko','DOC-000075','2025-10-18','2027-04-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(76,19,'Muayene','DOC-000076','2025-10-20','2027-10-20','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(77,20,'Ruhsat','DOC-000077','2022-11-30','2032-11-30','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(78,20,'Trafik Sigortasi','DOC-000078','2025-11-30','2025-12-31','Synthetic vehicle document record','Gecersiz');
INSERT INTO Arac_Belgeleri VALUES(79,20,'Kasko','DOC-000079','2025-11-30','2027-05-30','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(80,20,'Muayene','DOC-000080','2025-12-02','2025-12-31','Synthetic vehicle document record','Gecersiz');
INSERT INTO Arac_Belgeleri VALUES(81,21,'Ruhsat','DOC-000081','2022-01-20','2032-01-20','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(82,21,'Trafik Sigortasi','DOC-000082','2024-01-20','2026-01-20','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(83,21,'Kasko','DOC-000083','2024-01-20','2026-01-20','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(84,21,'Muayene','DOC-000084','2024-01-22','2026-01-22','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(85,22,'Ruhsat','DOC-000085','2022-02-14','2032-02-14','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(86,22,'Trafik Sigortasi','DOC-000086','2024-02-14','2026-02-14','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(87,22,'Kasko','DOC-000087','2024-02-14','2026-02-14','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(88,22,'Muayene','DOC-000088','2024-02-16','2026-02-16','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(89,23,'Ruhsat','DOC-000089','2021-03-28','2031-03-28','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(90,23,'Trafik Sigortasi','DOC-000090','2024-03-28','2026-03-28','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(91,23,'Kasko','DOC-000091','2024-03-28','2026-03-28','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(92,23,'Muayene','DOC-000092','2024-03-30','2026-03-30','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(93,24,'Ruhsat','DOC-000093','2021-05-10','2031-05-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(94,24,'Trafik Sigortasi','DOC-000094','2024-05-10','2026-05-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(95,24,'Kasko','DOC-000095','2024-05-10','2026-05-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(96,24,'Muayene','DOC-000096','2024-05-12','2026-05-12','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(97,25,'Ruhsat','DOC-000097','2022-06-24','2032-06-24','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(98,25,'Trafik Sigortasi','DOC-000098','2024-06-24','2026-06-24','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(99,25,'Kasko','DOC-000099','2024-06-24','2026-06-24','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(100,25,'Muayene','DOC-000100','2024-06-26','2026-06-26','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(101,26,'Ruhsat','DOC-000101','2022-08-08','2032-08-08','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(102,26,'Trafik Sigortasi','DOC-000102','2024-08-08','2026-08-08','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(103,26,'Kasko','DOC-000103','2024-08-08','2026-08-08','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(104,26,'Muayene','DOC-000104','2024-08-10','2026-08-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(105,27,'Ruhsat','DOC-000105','2020-09-22','2030-09-22','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(106,27,'Trafik Sigortasi','DOC-000106','2024-09-22','2026-09-22','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(107,27,'Kasko','DOC-000107','2024-09-22','2026-09-22','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(108,27,'Muayene','DOC-000108','2024-09-24','2026-09-24','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(109,28,'Ruhsat','DOC-000109','2020-11-05','2030-11-05','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(110,28,'Trafik Sigortasi','DOC-000110','2024-11-05','2026-11-05','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(111,28,'Kasko','DOC-000111','2024-11-05','2026-11-05','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(112,28,'Muayene','DOC-000112','2024-11-07','2026-11-07','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(113,29,'Ruhsat','DOC-000113','2021-12-19','2031-12-19','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(114,29,'Trafik Sigortasi','DOC-000114','2024-12-19','2026-12-19','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(115,29,'Kasko','DOC-000115','2024-12-19','2026-12-19','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(116,29,'Muayene','DOC-000116','2024-12-21','2026-12-21','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(117,30,'Ruhsat','DOC-000117','2021-02-03','2031-02-03','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(118,30,'Trafik Sigortasi','DOC-000118','2025-02-03','2027-02-03','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(119,30,'Kasko','DOC-000119','2025-02-03','2027-02-03','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(120,30,'Muayene','DOC-000120','2025-02-05','2027-02-05','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(121,31,'Ruhsat','DOC-000121','2022-03-15','2032-03-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(122,31,'Trafik Sigortasi','DOC-000122','2025-03-15','2027-03-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(123,31,'Kasko','DOC-000123','2025-03-15','2027-03-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(124,31,'Muayene','DOC-000124','2025-03-17','2027-03-17','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(125,32,'Ruhsat','DOC-000125','2021-04-28','2031-04-28','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(126,32,'Trafik Sigortasi','DOC-000126','2025-04-28','2027-04-28','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(127,32,'Kasko','DOC-000127','2025-04-28','2027-04-28','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(128,32,'Muayene','DOC-000128','2025-04-30','2027-04-30','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(129,33,'Ruhsat','DOC-000129','2022-06-11','2032-06-11','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(130,33,'Trafik Sigortasi','DOC-000130','2025-06-11','2027-06-11','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(131,33,'Kasko','DOC-000131','2025-06-11','2027-06-11','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(132,33,'Muayene','DOC-000132','2025-06-13','2027-06-13','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(133,34,'Ruhsat','DOC-000133','2020-07-25','2030-07-25','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(134,34,'Trafik Sigortasi','DOC-000134','2025-07-25','2027-07-25','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(135,34,'Kasko','DOC-000135','2025-07-25','2027-07-25','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(136,34,'Muayene','DOC-000136','2025-07-27','2027-07-27','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(137,35,'Ruhsat','DOC-000137','2021-09-08','2031-09-08','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(138,35,'Trafik Sigortasi','DOC-000138','2025-09-08','2027-09-08','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(139,35,'Kasko','DOC-000139','2025-09-08','2027-09-08','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(140,35,'Muayene','DOC-000140','2025-09-10','2027-09-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(141,36,'Ruhsat','DOC-000141','2022-10-22','2032-10-22','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(142,36,'Trafik Sigortasi','DOC-000142','2025-10-22','2027-10-22','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(143,36,'Kasko','DOC-000143','2025-10-22','2027-10-22','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(144,36,'Muayene','DOC-000144','2025-10-24','2027-10-24','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(145,37,'Ruhsat','DOC-000145','2021-12-05','2031-12-05','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(146,37,'Trafik Sigortasi','DOC-000146','2025-12-05','2025-12-31','Synthetic vehicle document record','Gecersiz');
INSERT INTO Arac_Belgeleri VALUES(147,37,'Kasko','DOC-000147','2025-12-05','2027-12-05','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(148,37,'Muayene','DOC-000148','2025-12-07','2025-12-31','Synthetic vehicle document record','Gecersiz');
INSERT INTO Arac_Belgeleri VALUES(149,38,'Ruhsat','DOC-000149','2020-01-18','2030-01-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(150,38,'Trafik Sigortasi','DOC-000150','2024-01-18','2026-01-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(151,38,'Kasko','DOC-000151','2024-01-18','2026-01-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(152,38,'Muayene','DOC-000152','2024-01-20','2026-01-20','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(153,39,'Ruhsat','DOC-000153','2020-03-04','2030-03-04','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(154,39,'Trafik Sigortasi','DOC-000154','2024-03-04','2026-03-04','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(155,39,'Kasko','DOC-000155','2024-03-04','2026-03-04','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(156,39,'Muayene','DOC-000156','2024-03-06','2026-03-06','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(157,40,'Ruhsat','DOC-000157','2021-04-17','2031-04-17','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(158,40,'Trafik Sigortasi','DOC-000158','2024-04-17','2026-04-17','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(159,40,'Kasko','DOC-000159','2024-04-17','2026-04-17','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(160,40,'Muayene','DOC-000160','2024-04-19','2026-04-19','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(161,41,'Ruhsat','DOC-000161','2022-05-30','2032-05-30','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(162,41,'Trafik Sigortasi','DOC-000162','2024-05-30','2026-05-30','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(163,41,'Kasko','DOC-000163','2024-05-30','2026-05-30','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(164,41,'Muayene','DOC-000164','2024-06-01','2026-06-01','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(165,42,'Ruhsat','DOC-000165','2022-07-13','2032-07-13','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(166,42,'Trafik Sigortasi','DOC-000166','2024-07-13','2026-07-13','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(167,42,'Kasko','DOC-000167','2024-07-13','2026-07-13','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(168,42,'Muayene','DOC-000168','2024-07-15','2026-07-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(169,43,'Ruhsat','DOC-000169','2021-08-27','2031-08-27','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(170,43,'Trafik Sigortasi','DOC-000170','2024-08-27','2026-08-27','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(171,43,'Kasko','DOC-000171','2024-08-27','2026-08-27','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(172,43,'Muayene','DOC-000172','2024-08-29','2026-08-29','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(173,44,'Ruhsat','DOC-000173','2022-10-10','2032-10-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(174,44,'Trafik Sigortasi','DOC-000174','2024-10-10','2026-10-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(175,44,'Kasko','DOC-000175','2024-10-10','2026-10-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(176,44,'Muayene','DOC-000176','2024-10-12','2026-10-12','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(177,45,'Ruhsat','DOC-000177','2021-11-24','2031-11-24','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(178,45,'Trafik Sigortasi','DOC-000178','2024-11-24','2026-11-24','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(179,45,'Kasko','DOC-000179','2024-11-24','2026-11-24','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(180,45,'Muayene','DOC-000180','2024-11-26','2026-11-26','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(181,46,'Ruhsat','DOC-000181','2022-01-08','2032-01-08','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(182,46,'Trafik Sigortasi','DOC-000182','2025-01-08','2027-01-08','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(183,46,'Kasko','DOC-000183','2025-01-08','2027-01-08','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(184,46,'Muayene','DOC-000184','2025-01-10','2027-01-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(185,47,'Ruhsat','DOC-000185','2022-02-21','2032-02-21','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(186,47,'Trafik Sigortasi','DOC-000186','2025-02-21','2027-02-21','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(187,47,'Kasko','DOC-000187','2025-02-21','2027-02-21','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(188,47,'Muayene','DOC-000188','2025-02-23','2027-02-23','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(189,48,'Ruhsat','DOC-000189','2021-04-06','2031-04-06','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(190,48,'Trafik Sigortasi','DOC-000190','2025-04-06','2027-04-06','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(191,48,'Kasko','DOC-000191','2025-04-06','2027-04-06','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(192,48,'Muayene','DOC-000192','2025-04-08','2027-04-08','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(193,49,'Ruhsat','DOC-000193','2022-05-20','2032-05-20','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(194,49,'Trafik Sigortasi','DOC-000194','2025-05-20','2027-05-20','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(195,49,'Kasko','DOC-000195','2025-05-20','2027-05-20','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(196,49,'Muayene','DOC-000196','2025-05-22','2027-05-22','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(197,50,'Ruhsat','DOC-000197','2021-07-04','2031-07-04','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(198,50,'Trafik Sigortasi','DOC-000198','2025-07-04','2027-07-04','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(199,50,'Kasko','DOC-000199','2025-07-04','2027-07-04','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(200,50,'Muayene','DOC-000200','2025-07-06','2027-07-06','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(201,51,'Ruhsat','DOC-000201','2022-08-18','2032-08-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(202,51,'Trafik Sigortasi','DOC-000202','2025-08-18','2027-08-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(203,51,'Kasko','DOC-000203','2025-08-18','2027-08-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(204,51,'Muayene','DOC-000204','2025-08-20','2027-08-20','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(205,52,'Ruhsat','DOC-000205','2022-10-01','2032-10-01','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(206,52,'Trafik Sigortasi','DOC-000206','2025-10-01','2027-10-01','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(207,52,'Kasko','DOC-000207','2025-10-01','2027-10-01','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(208,52,'Muayene','DOC-000208','2025-10-03','2027-10-03','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(209,53,'Ruhsat','DOC-000209','2021-11-15','2031-11-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(210,53,'Trafik Sigortasi','DOC-000210','2025-11-15','2027-11-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(211,53,'Kasko','DOC-000211','2025-11-15','2027-11-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(212,53,'Muayene','DOC-000212','2025-11-17','2027-11-17','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(213,54,'Ruhsat','DOC-000213','2022-12-29','2032-12-29','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(214,54,'Trafik Sigortasi','DOC-000214','2025-12-29','2027-12-29','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(215,54,'Kasko','DOC-000215','2025-12-29','2027-12-29','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(216,54,'Muayene','DOC-000216','2025-12-31','2027-12-31','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(217,55,'Ruhsat','DOC-000217','2021-02-12','2031-02-12','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(218,55,'Trafik Sigortasi','DOC-000218','2025-02-12','2027-02-12','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(219,55,'Kasko','DOC-000219','2025-02-12','2027-02-12','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(220,55,'Muayene','DOC-000220','2025-02-14','2027-02-14','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(221,56,'Ruhsat','DOC-000221','2023-03-01','2033-03-01','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(222,56,'Trafik Sigortasi','DOC-000222','2024-03-01','2026-03-01','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(223,56,'Kasko','DOC-000223','2024-03-01','2026-03-01','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(224,56,'Muayene','DOC-000224','2024-03-03','2026-03-03','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(225,57,'Ruhsat','DOC-000225','2023-04-14','2033-04-14','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(226,57,'Trafik Sigortasi','DOC-000226','2024-04-14','2026-04-14','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(227,57,'Kasko','DOC-000227','2024-04-14','2026-04-14','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(228,57,'Muayene','DOC-000228','2024-04-16','2026-04-16','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(229,58,'Ruhsat','DOC-000229','2022-05-28','2032-05-28','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(230,58,'Trafik Sigortasi','DOC-000230','2024-05-28','2026-05-28','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(231,58,'Kasko','DOC-000231','2024-05-28','2026-05-28','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(232,58,'Muayene','DOC-000232','2024-05-30','2026-05-30','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(233,59,'Ruhsat','DOC-000233','2022-07-11','2032-07-11','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(234,59,'Trafik Sigortasi','DOC-000234','2024-07-11','2026-07-11','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(235,59,'Kasko','DOC-000235','2024-07-11','2026-07-11','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(236,59,'Muayene','DOC-000236','2024-07-13','2026-07-13','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(237,60,'Ruhsat','DOC-000237','2023-08-25','2033-08-25','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(238,60,'Trafik Sigortasi','DOC-000238','2024-08-25','2026-08-25','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(239,60,'Kasko','DOC-000239','2024-08-25','2026-08-25','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(240,60,'Muayene','DOC-000240','2024-08-27','2026-08-27','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(241,61,'Ruhsat','DOC-000241','2023-10-08','2033-10-08','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(242,61,'Trafik Sigortasi','DOC-000242','2024-10-08','2026-10-08','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(243,61,'Kasko','DOC-000243','2024-10-08','2026-10-08','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(244,61,'Muayene','DOC-000244','2024-10-10','2026-10-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(245,62,'Ruhsat','DOC-000245','2022-11-22','2032-11-22','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(246,62,'Trafik Sigortasi','DOC-000246','2024-11-22','2026-11-22','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(247,62,'Kasko','DOC-000247','2024-11-22','2026-11-22','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(248,62,'Muayene','DOC-000248','2024-11-24','2026-11-24','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(249,63,'Ruhsat','DOC-000249','2022-01-06','2032-01-06','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(250,63,'Trafik Sigortasi','DOC-000250','2025-01-06','2027-01-06','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(251,63,'Kasko','DOC-000251','2025-01-06','2027-01-06','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(252,63,'Muayene','DOC-000252','2025-01-08','2027-01-08','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(253,64,'Ruhsat','DOC-000253','2023-02-19','2033-02-19','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(254,64,'Trafik Sigortasi','DOC-000254','2025-02-19','2027-02-19','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(255,64,'Kasko','DOC-000255','2025-02-19','2027-02-19','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(256,64,'Muayene','DOC-000256','2025-02-21','2027-02-21','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(257,65,'Ruhsat','DOC-000257','2023-04-04','2033-04-04','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(258,65,'Trafik Sigortasi','DOC-000258','2025-04-04','2027-04-04','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(259,65,'Kasko','DOC-000259','2025-04-04','2027-04-04','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(260,65,'Muayene','DOC-000260','2025-04-06','2027-04-06','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(261,66,'Ruhsat','DOC-000261','2022-05-18','2032-05-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(262,66,'Trafik Sigortasi','DOC-000262','2025-05-18','2027-05-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(263,66,'Kasko','DOC-000263','2025-05-18','2027-05-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(264,66,'Muayene','DOC-000264','2025-05-20','2027-05-20','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(265,67,'Ruhsat','DOC-000265','2022-07-01','2032-07-01','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(266,67,'Trafik Sigortasi','DOC-000266','2025-07-01','2027-07-01','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(267,67,'Kasko','DOC-000267','2025-07-01','2027-07-01','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(268,67,'Muayene','DOC-000268','2025-07-03','2027-07-03','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(269,68,'Ruhsat','DOC-000269','2022-08-15','2032-08-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(270,68,'Trafik Sigortasi','DOC-000270','2024-08-15','2026-08-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(271,68,'Kasko','DOC-000271','2024-08-15','2026-08-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(272,68,'Muayene','DOC-000272','2024-08-17','2026-08-17','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(273,69,'Ruhsat','DOC-000273','2022-09-28','2032-09-28','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(274,69,'Trafik Sigortasi','DOC-000274','2024-09-28','2026-09-28','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(275,69,'Kasko','DOC-000275','2024-09-28','2026-09-28','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(276,69,'Muayene','DOC-000276','2024-09-30','2026-09-30','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(277,70,'Ruhsat','DOC-000277','2021-11-12','2031-11-12','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(278,70,'Trafik Sigortasi','DOC-000278','2024-11-12','2026-11-12','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(279,70,'Kasko','DOC-000279','2024-11-12','2026-11-12','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(280,70,'Muayene','DOC-000280','2024-11-14','2026-11-14','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(281,71,'Ruhsat','DOC-000281','2021-12-26','2031-12-26','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(282,71,'Trafik Sigortasi','DOC-000282','2024-12-26','2026-12-26','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(283,71,'Kasko','DOC-000283','2024-12-26','2026-12-26','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(284,71,'Muayene','DOC-000284','2024-12-28','2026-12-28','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(285,72,'Ruhsat','DOC-000285','2022-02-09','2032-02-09','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(286,72,'Trafik Sigortasi','DOC-000286','2025-02-09','2027-02-09','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(287,72,'Kasko','DOC-000287','2025-02-09','2027-02-09','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(288,72,'Muayene','DOC-000288','2025-02-11','2027-02-11','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(289,73,'Ruhsat','DOC-000289','2022-03-24','2032-03-24','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(290,73,'Trafik Sigortasi','DOC-000290','2025-03-24','2027-03-24','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(291,73,'Kasko','DOC-000291','2025-03-24','2027-03-24','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(292,73,'Muayene','DOC-000292','2025-03-26','2027-03-26','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(293,74,'Ruhsat','DOC-000293','2021-05-07','2031-05-07','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(294,74,'Trafik Sigortasi','DOC-000294','2025-05-07','2027-05-07','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(295,74,'Kasko','DOC-000295','2025-05-07','2027-05-07','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(296,74,'Muayene','DOC-000296','2025-05-09','2027-05-09','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(297,75,'Ruhsat','DOC-000297','2021-06-21','2031-06-21','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(298,75,'Trafik Sigortasi','DOC-000298','2025-06-21','2027-06-21','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(299,75,'Kasko','DOC-000299','2025-06-21','2027-06-21','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(300,75,'Muayene','DOC-000300','2025-06-23','2027-06-23','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(301,76,'Ruhsat','DOC-000301','2022-08-04','2032-08-04','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(302,76,'Trafik Sigortasi','DOC-000302','2025-08-04','2027-08-04','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(303,76,'Kasko','DOC-000303','2025-08-04','2027-08-04','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(304,76,'Muayene','DOC-000304','2025-08-06','2027-08-06','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(305,77,'Ruhsat','DOC-000305','2022-09-18','2032-09-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(306,77,'Trafik Sigortasi','DOC-000306','2025-09-18','2027-09-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(307,77,'Kasko','DOC-000307','2025-09-18','2027-09-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(308,77,'Muayene','DOC-000308','2025-09-20','2027-09-20','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(309,78,'Ruhsat','DOC-000309','2022-11-01','2032-11-01','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(310,78,'Trafik Sigortasi','DOC-000310','2025-11-01','2027-11-01','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(311,78,'Kasko','DOC-000311','2025-11-01','2027-11-01','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(312,78,'Muayene','DOC-000312','2025-11-03','2027-11-03','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(313,79,'Ruhsat','DOC-000313','2021-12-15','2031-12-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(314,79,'Trafik Sigortasi','DOC-000314','2025-12-15','2027-12-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(315,79,'Kasko','DOC-000315','2025-12-15','2027-12-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(316,79,'Muayene','DOC-000316','2025-12-17','2027-12-17','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(317,80,'Ruhsat','DOC-000317','2022-01-29','2032-01-29','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(318,80,'Trafik Sigortasi','DOC-000318','2024-01-29','2026-01-29','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(319,80,'Kasko','DOC-000319','2024-01-29','2026-01-29','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(320,80,'Muayene','DOC-000320','2024-01-31','2026-01-31','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(321,81,'Ruhsat','DOC-000321','2021-03-14','2031-03-14','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(322,81,'Trafik Sigortasi','DOC-000322','2024-03-14','2026-03-14','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(323,81,'Kasko','DOC-000323','2024-03-14','2026-03-14','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(324,81,'Muayene','DOC-000324','2024-03-16','2026-03-16','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(325,82,'Ruhsat','DOC-000325','2022-04-27','2032-04-27','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(326,82,'Trafik Sigortasi','DOC-000326','2024-04-27','2025-12-31','Synthetic vehicle document record','Gecersiz');
INSERT INTO Arac_Belgeleri VALUES(327,82,'Kasko','DOC-000327','2024-04-27','2026-04-27','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(328,82,'Muayene','DOC-000328','2024-04-29','2025-12-31','Synthetic vehicle document record','Gecersiz');
INSERT INTO Arac_Belgeleri VALUES(329,83,'Ruhsat','DOC-000329','2022-06-10','2032-06-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(330,83,'Trafik Sigortasi','DOC-000330','2024-06-10','2026-06-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(331,83,'Kasko','DOC-000331','2024-06-10','2026-06-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(332,83,'Muayene','DOC-000332','2024-06-12','2026-06-12','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(333,84,'Ruhsat','DOC-000333','2021-07-24','2031-07-24','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(334,84,'Trafik Sigortasi','DOC-000334','2024-07-24','2026-07-24','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(335,84,'Kasko','DOC-000335','2024-07-24','2026-07-24','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(336,84,'Muayene','DOC-000336','2024-07-26','2026-07-26','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(337,85,'Ruhsat','DOC-000337','2022-09-06','2032-09-06','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(338,85,'Trafik Sigortasi','DOC-000338','2024-09-06','2026-09-06','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(339,85,'Kasko','DOC-000339','2024-09-06','2026-09-06','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(340,85,'Muayene','DOC-000340','2024-09-08','2026-09-08','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(341,86,'Ruhsat','DOC-000341','2021-10-20','2031-10-20','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(342,86,'Trafik Sigortasi','DOC-000342','2024-10-20','2026-10-20','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(343,86,'Kasko','DOC-000343','2024-10-20','2026-10-20','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(344,86,'Muayene','DOC-000344','2024-10-22','2026-10-22','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(345,87,'Ruhsat','DOC-000345','2021-12-03','2031-12-03','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(346,87,'Trafik Sigortasi','DOC-000346','2024-12-03','2026-12-03','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(347,87,'Kasko','DOC-000347','2024-12-03','2026-12-03','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(348,87,'Muayene','DOC-000348','2024-12-05','2026-12-05','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(349,88,'Ruhsat','DOC-000349','2020-01-17','2030-01-17','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(350,88,'Trafik Sigortasi','DOC-000350','2025-01-17','2027-01-17','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(351,88,'Kasko','DOC-000351','2025-01-17','2027-01-17','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(352,88,'Muayene','DOC-000352','2025-01-19','2027-01-19','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(353,89,'Ruhsat','DOC-000353','2020-03-02','2030-03-02','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(354,89,'Trafik Sigortasi','DOC-000354','2025-03-02','2027-03-02','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(355,89,'Kasko','DOC-000355','2025-03-02','2027-03-02','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(356,89,'Muayene','DOC-000356','2025-03-04','2027-03-04','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(357,90,'Ruhsat','DOC-000357','2022-04-15','2032-04-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(358,90,'Trafik Sigortasi','DOC-000358','2025-04-15','2027-04-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(359,90,'Kasko','DOC-000359','2025-04-15','2027-04-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(360,90,'Muayene','DOC-000360','2025-04-17','2027-04-17','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(361,91,'Ruhsat','DOC-000361','2022-05-29','2032-05-29','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(362,91,'Trafik Sigortasi','DOC-000362','2025-05-29','2027-05-29','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(363,91,'Kasko','DOC-000363','2025-05-29','2027-05-29','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(364,91,'Muayene','DOC-000364','2025-05-31','2027-05-31','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(365,92,'Ruhsat','DOC-000365','2021-07-13','2031-07-13','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(366,92,'Trafik Sigortasi','DOC-000366','2025-07-13','2027-07-13','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(367,92,'Kasko','DOC-000367','2025-07-13','2027-07-13','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(368,92,'Muayene','DOC-000368','2025-07-15','2027-07-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(369,93,'Ruhsat','DOC-000369','2021-08-27','2031-08-27','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(370,93,'Trafik Sigortasi','DOC-000370','2025-08-27','2027-08-27','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(371,93,'Kasko','DOC-000371','2025-08-27','2027-08-27','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(372,93,'Muayene','DOC-000372','2025-08-29','2027-08-29','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(373,94,'Ruhsat','DOC-000373','2021-10-10','2031-10-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(374,94,'Trafik Sigortasi','DOC-000374','2025-10-10','2027-10-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(375,94,'Kasko','DOC-000375','2025-10-10','2027-10-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(376,94,'Muayene','DOC-000376','2025-10-12','2027-10-12','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(377,95,'Ruhsat','DOC-000377','2020-11-24','2030-11-24','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(378,95,'Trafik Sigortasi','DOC-000378','2025-11-24','2027-11-24','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(379,95,'Kasko','DOC-000379','2025-11-24','2027-11-24','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(380,95,'Muayene','DOC-000380','2025-11-26','2027-11-26','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(381,96,'Ruhsat','DOC-000381','2022-01-08','2032-01-08','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(382,96,'Trafik Sigortasi','DOC-000382','2024-01-08','2026-01-08','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(383,96,'Kasko','DOC-000383','2024-01-08','2026-01-08','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(384,96,'Muayene','DOC-000384','2024-01-10','2025-01-10','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(385,97,'Ruhsat','DOC-000385','2022-02-22','2032-02-22','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(386,97,'Trafik Sigortasi','DOC-000386','2024-02-22','2026-02-22','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(387,97,'Kasko','DOC-000387','2024-02-22','2026-02-22','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(388,97,'Muayene','DOC-000388','2024-02-24','2025-02-24','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(389,98,'Ruhsat','DOC-000389','2021-04-07','2031-04-07','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(390,98,'Trafik Sigortasi','DOC-000390','2024-04-07','2026-04-07','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(391,98,'Kasko','DOC-000391','2024-04-07','2026-04-07','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(392,98,'Muayene','DOC-000392','2024-04-09','2025-04-09','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(393,99,'Ruhsat','DOC-000393','2021-05-21','2031-05-21','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(394,99,'Trafik Sigortasi','DOC-000394','2024-05-21','2026-05-21','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(395,99,'Kasko','DOC-000395','2024-05-21','2026-05-21','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(396,99,'Muayene','DOC-000396','2024-05-23','2025-05-23','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(397,100,'Ruhsat','DOC-000397','2022-07-04','2032-07-04','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(398,100,'Trafik Sigortasi','DOC-000398','2024-07-04','2025-12-31','Synthetic vehicle document record','Gecersiz');
INSERT INTO Arac_Belgeleri VALUES(399,100,'Kasko','DOC-000399','2024-07-04','2026-07-04','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(400,100,'Muayene','DOC-000400','2024-07-06','2025-12-31','Synthetic vehicle document record','Gecersiz');
INSERT INTO Arac_Belgeleri VALUES(401,101,'Ruhsat','DOC-000401','2022-08-18','2032-08-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(402,101,'Trafik Sigortasi','DOC-000402','2024-08-18','2026-08-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(403,101,'Kasko','DOC-000403','2024-08-18','2026-08-18','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(404,101,'Muayene','DOC-000404','2024-08-20','2025-08-20','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(405,102,'Ruhsat','DOC-000405','2022-10-01','2032-10-01','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(406,102,'Trafik Sigortasi','DOC-000406','2025-10-01','2027-10-01','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(407,102,'Kasko','DOC-000407','2025-10-01','2027-10-01','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(408,102,'Muayene','DOC-000408','2025-10-03','2026-10-03','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(409,103,'Ruhsat','DOC-000409','2021-11-15','2031-11-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(410,103,'Trafik Sigortasi','DOC-000410','2025-11-15','2027-11-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(411,103,'Kasko','DOC-000411','2025-11-15','2027-11-15','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(412,103,'Muayene','DOC-000412','2025-11-17','2026-11-17','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(413,104,'Ruhsat','DOC-000413','2022-12-29','2032-12-29','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(414,104,'Trafik Sigortasi','DOC-000414','2025-12-29','2027-12-29','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(415,104,'Kasko','DOC-000415','2025-12-29','2027-12-29','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(416,104,'Muayene','DOC-000416','2025-12-31','2026-12-31','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(417,105,'Ruhsat','DOC-000417','2022-02-12','2032-02-12','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(418,105,'Trafik Sigortasi','DOC-000418','2025-02-12','2027-02-12','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(419,105,'Kasko','DOC-000419','2025-02-12','2027-02-12','Synthetic vehicle document record','Gecerli');
INSERT INTO Arac_Belgeleri VALUES(420,105,'Muayene','DOC-000420','2025-02-14','2026-02-14','Synthetic vehicle document record','Gecerli');
INSERT INTO Personeller VALUES(1,'80000000001','Staff','Member 001','E','1980-04-01','A+','2018-01-15',35000.0,'TR000000000000000000000001','05550000001',1,'Aktif');
INSERT INTO Personeller VALUES(2,'80000000002','Staff','Member 002','K','1980-07-01','B+','2019-03-01',32000.0,'TR000000000000000000000002','05550000002',1,'Aktif');
INSERT INTO Personeller VALUES(3,'80000000003','Staff','Member 003','E','1980-09-30','O+','2017-06-10',38000.0,'TR000000000000000000000003','05550000003',1,'Aktif');
INSERT INTO Personeller VALUES(4,'80000000004','Staff','Member 004','K','1980-12-30','0+','2020-02-14',30000.0,'TR000000000000000000000004','05550000004',0,'Aktif');
INSERT INTO Personeller VALUES(5,'80000000005','Staff','Member 005','E','1981-03-31','AB+','2016-08-20',42000.0,'TR000000000000000000000005','05550000005',1,'Aktif');
INSERT INTO Personeller VALUES(6,'80000000006','Staff','Member 006','K','1981-06-30','A-','2021-05-03',28000.0,'TR000000000000000000000006','05550000006',0,'Aktif');
INSERT INTO Personeller VALUES(7,'80000000007','Staff','Member 007','E','1981-09-29','B-','2019-11-18',36000.0,'TR000000000000000000000007','05550000007',1,'Aktif');
INSERT INTO Personeller VALUES(8,'80000000008','Staff','Member 008','K','1981-12-29','O-','2020-09-22',29500.0,'TR000000000000000000000008','05550000008',0,'Aktif');
INSERT INTO Personeller VALUES(9,'80000000009','Staff','Member 009','E','1982-03-30','AB-','2015-04-11',45000.0,'TR000000000000000000000009','05550000009',1,'Aktif');
INSERT INTO Personeller VALUES(10,'80000000010','Staff','Member 010','K','1982-06-29','A+','2022-01-07',27000.0,'TR000000000000000000000010','05550000010',0,'Aktif');
INSERT INTO Personeller VALUES(11,'80000000011','Staff','Member 011','E','1982-09-28','B+','2010-07-30',55000.0,'TR000000000000000000000011','05550000011',1,'Aktif');
INSERT INTO Personeller VALUES(12,'80000000012','Staff','Member 012','K','1982-12-28','O+','2018-12-15',31000.0,'TR000000000000000000000012','05550000012',0,'Izinli');
INSERT INTO Personeller VALUES(13,'80000000013','Staff','Member 013','E','1983-03-29','A+','2017-03-25',37000.0,'TR000000000000000000000013','05550000013',1,'Aktif');
INSERT INTO Personeller VALUES(14,'80000000014','Staff','Member 014','K','1983-06-28','B+','2021-08-10',29000.0,'TR000000000000000000000014','05550000014',0,'Aktif');
INSERT INTO Personeller VALUES(15,'80000000015','Staff','Member 015','E','1983-09-27','AB+','2016-02-28',40000.0,'TR000000000000000000000015','05550000015',1,'Ayrildi');
INSERT INTO Kiralamalar VALUES(1,1,1,1,2,'2024-01-10','2024-01-15','2024-01-15',500.0,3000.0,12000.0,0,1500.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(2,2,2,2,1,'2024-01-20','2024-01-27','2024-01-27',500.0,3000.0,12000.0,1,1500.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(3,3,3,1,3,'2024-02-05','2024-02-10','2024-02-10',500.0,3000.0,12000.0,0,1500.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(4,4,4,3,2,'2024-02-15','2024-02-28','2024-02-28',500.0,3000.0,12000.0,1,1500.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(5,5,5,2,1,'2024-03-01','2024-03-05','2024-03-05',550.0,3300.0,13200.0,0,1650.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(6,6,6,1,4,'2024-03-10','2024-03-17','2024-03-17',550.0,3300.0,13200.0,1,1650.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(7,7,7,4,2,'2024-04-01','2024-04-08','2024-04-08',500.0,3000.0,12000.0,0,1500.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(8,8,8,2,3,'2024-04-15','2024-04-20','2024-04-20',500.0,3000.0,12000.0,1,1500.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(9,9,9,3,1,'2024-05-02','2024-05-09','2024-05-09',500.0,3000.0,12000.0,0,1500.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(10,10,10,1,4,'2024-05-15','2024-05-22','2024-05-22',500.0,3000.0,12000.0,1,1500.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(11,21,11,2,1,'2024-01-08','2024-01-15','2024-01-15',800.0,4800.0,19200.0,1,2400.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(12,22,12,1,3,'2024-01-20','2024-01-25','2024-01-26',800.0,4800.0,19200.0,0,2400.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(13,23,13,3,2,'2024-02-03','2024-02-10','2024-02-10',800.0,4800.0,19200.0,1,2400.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(14,24,14,4,1,'2024-02-18','2024-02-25','2024-02-25',880.0,5280.0,21120.0,0,2640.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(15,25,15,2,4,'2024-03-04','2024-03-11','2024-03-11',800.0,4800.0,19200.0,1,2400.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(16,26,16,1,3,'2024-03-18','2024-03-25','2024-03-25',800.0,4800.0,19200.0,0,2400.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(17,27,17,3,2,'2024-04-02','2024-04-09','2024-04-09',800.0,4800.0,19200.0,1,2400.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(18,28,18,2,1,'2024-04-20','2024-04-27','2024-04-30',800.0,4800.0,19200.0,0,2400.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(19,29,19,4,3,'2024-05-06','2024-05-13','2024-05-13',880.0,5280.0,21120.0,1,2640.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(20,30,20,1,4,'2024-05-20','2024-05-27','2024-05-27',880.0,5280.0,21120.0,0,2640.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(21,41,21,2,1,'2024-01-15','2024-01-22','2024-01-22',1200.0,7200.0,28800.0,1,3600.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(22,42,22,1,3,'2024-02-01','2024-02-08','2024-02-08',1200.0,7200.0,28800.0,1,3600.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(23,43,23,3,2,'2024-02-20','2024-02-27','2024-02-28',1200.0,7200.0,28800.0,0,3600.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(24,44,24,4,1,'2024-03-08','2024-03-15','2024-03-15',1200.0,7200.0,28800.0,1,3600.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(25,45,25,2,4,'2024-03-25','2024-04-01','2024-04-01',1200.0,7200.0,28800.0,0,3600.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(26,56,26,1,2,'2024-01-12','2024-01-19','2024-01-19',2500.0,15000.0,60000.0,1,7500.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(27,57,27,3,1,'2024-02-05','2024-02-12','2024-02-13',2500.0,15000.0,60000.0,1,7500.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(28,58,28,2,4,'2024-03-01','2024-03-08','2024-03-08',2500.0,15000.0,60000.0,1,7500.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(29,59,29,4,3,'2024-04-10','2024-04-17','2024-04-17',2500.0,15000.0,60000.0,1,7500.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(30,68,30,1,2,'2024-01-08','2024-01-15','2024-01-15',1500.0,9000.0,36000.0,1,4500.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(31,69,41,2,3,'2024-01-22','2024-01-29','2024-01-29',1500.0,9000.0,36000.0,0,4500.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(32,70,42,3,1,'2024-02-12','2024-02-19','2024-02-21',1500.0,9000.0,36000.0,1,4500.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(33,71,43,4,2,'2024-03-04','2024-03-11','2024-03-11',1500.0,9000.0,36000.0,0,4500.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(34,72,44,1,4,'2024-03-25','2024-04-01','2024-04-01',1500.0,9000.0,36000.0,1,4500.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(35,73,45,2,3,'2024-04-15','2024-04-22','2024-04-22',1650.0,9900.0,39600.0,0,4950.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(36,86,46,3,1,'2024-01-10','2024-01-17','2024-01-17',1100.0,6600.0,26400.0,1,3300.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(37,87,47,1,4,'2024-02-14','2024-02-21','2024-02-21',1100.0,6600.0,26400.0,0,3300.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(38,90,48,4,2,'2024-03-18','2024-03-25','2024-03-25',1100.0,6600.0,26400.0,1,3300.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(39,91,49,2,3,'2024-04-22','2024-04-29','2024-04-29',1210.0,7260.0,29040.0,0,3630.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(40,1,50,1,4,'2024-06-01','2024-06-08','2024-06-08',500.0,3000.0,12000.0,0,1500.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(41,2,51,2,3,'2024-06-10','2024-06-17','2024-06-18',500.0,3000.0,12000.0,1,1500.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(42,3,52,3,1,'2024-06-20','2024-06-27','2024-06-27',500.0,3000.0,12000.0,0,1500.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(43,5,53,1,2,'2024-07-01','2024-07-08','2024-07-08',550.0,3300.0,13200.0,1,1650.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(44,7,54,4,3,'2024-07-10','2024-07-17','2024-07-17',500.0,3000.0,12000.0,0,1500.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(45,22,55,2,1,'2024-06-05','2024-06-12','2024-06-12',800.0,4800.0,19200.0,1,2400.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(46,25,56,1,4,'2024-06-18','2024-06-25','2024-06-26',800.0,4800.0,19200.0,0,2400.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(47,41,57,3,2,'2024-05-10','2024-05-17','2024-05-17',1200.0,7200.0,28800.0,1,3600.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(48,43,58,2,1,'2024-05-25','2024-06-01','2024-06-01',1200.0,7200.0,28800.0,0,3600.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(49,56,59,4,3,'2024-05-15','2024-05-22','2024-05-22',2500.0,15000.0,60000.0,1,7500.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(50,68,60,1,2,'2024-05-08','2024-05-15','2024-05-15',1500.0,9000.0,36000.0,1,4500.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(51,71,61,3,4,'2024-05-20','2024-05-27','2024-05-27',1500.0,9000.0,36000.0,0,4500.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(52,46,98,2,1,'2024-03-04','2024-03-11','2024-03-11',1200.0,7200.0,28800.0,0,3600.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(53,47,99,1,3,'2024-04-08','2024-04-15','2024-04-15',1200.0,7200.0,28800.0,0,3600.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(54,48,100,3,2,'2024-05-12','2024-05-19','2024-05-19',1200.0,7200.0,28800.0,1,3600.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(55,31,62,4,1,'2024-02-01','2024-03-01','2024-03-01',800.0,4800.0,19200.0,1,5000.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(56,32,63,1,3,'2024-03-05','2024-04-05','2024-04-05',800.0,4800.0,19200.0,0,5000.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(57,60,64,2,4,'2024-02-15','2024-03-15','2024-03-15',2500.0,15000.0,60000.0,1,10000.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(58,74,65,3,1,'2024-04-01','2024-04-29','2024-04-29',1500.0,9000.0,36000.0,1,7000.0,'Bitti','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(59,4,66,1,NULL,'2025-04-10','2025-04-25',NULL,500.0,3000.0,12000.0,0,1500.0,'Basladi','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(60,6,67,2,NULL,'2025-04-12','2025-04-22',NULL,550.0,3300.0,13200.0,1,1650.0,'Basladi','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(61,11,68,3,NULL,'2025-04-15','2025-04-30',NULL,500.0,3000.0,12000.0,0,1500.0,'Basladi','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(62,13,69,4,NULL,'2025-04-18','2025-05-02',NULL,550.0,3300.0,13200.0,0,1650.0,'Basladi','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(63,14,70,1,NULL,'2025-04-20','2025-04-28',NULL,500.0,3000.0,12000.0,1,1500.0,'Basladi','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(64,23,71,2,NULL,'2025-04-08','2025-04-22',NULL,800.0,4800.0,19200.0,1,2400.0,'Basladi','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(65,26,72,3,NULL,'2025-04-11','2025-04-25',NULL,880.0,5280.0,21120.0,0,2640.0,'Basladi','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(66,29,73,1,NULL,'2025-04-14','2025-04-28',NULL,880.0,5280.0,21120.0,1,2640.0,'Basladi','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(67,33,74,4,NULL,'2025-04-16','2025-04-30',NULL,800.0,4800.0,19200.0,0,2400.0,'Basladi','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(68,35,75,2,NULL,'2025-04-19','2025-05-03',NULL,880.0,5280.0,21120.0,1,2640.0,'Basladi','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(69,46,76,1,NULL,'2025-04-05','2025-04-19',NULL,1200.0,7200.0,28800.0,1,3600.0,'Basladi','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(70,50,77,3,NULL,'2025-04-10','2025-04-24',NULL,1200.0,7200.0,28800.0,0,3600.0,'Basladi','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(71,52,78,2,NULL,'2025-04-15','2025-04-29',NULL,1320.0,7920.0,31680.0,1,3960.0,'Basladi','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(72,60,79,4,NULL,'2025-04-08','2025-04-22',NULL,2500.0,15000.0,60000.0,1,7500.0,'Basladi','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(73,63,80,1,NULL,'2025-04-12','2025-04-26',NULL,2500.0,15000.0,60000.0,1,7500.0,'Basladi','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(74,74,81,2,NULL,'2025-04-06','2025-04-20',NULL,1500.0,9000.0,36000.0,1,4500.0,'Basladi','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(75,76,82,3,NULL,'2025-04-09','2025-04-23',NULL,1650.0,9900.0,39600.0,0,4950.0,'Basladi','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(76,78,83,1,NULL,'2025-04-13','2025-04-27',NULL,1500.0,9000.0,36000.0,1,4500.0,'Basladi','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(77,80,84,4,NULL,'2025-04-17','2025-05-01',NULL,1650.0,9900.0,39600.0,0,4950.0,'Basladi','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(78,93,85,2,NULL,'2025-04-10','2025-04-24',NULL,1210.0,7260.0,29040.0,1,3630.0,'Basladi','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(79,94,86,3,NULL,'2025-04-14','2025-04-28',NULL,1100.0,6600.0,26400.0,0,3300.0,'Basladi','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(80,15,87,1,NULL,'2024-08-01','2024-08-05',NULL,500.0,3000.0,12000.0,0,0.0,'Iptal','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(81,16,88,2,NULL,'2024-09-10','2024-09-15',NULL,500.0,3000.0,12000.0,0,0.0,'Iptal','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(82,36,89,3,NULL,'2024-10-05','2024-10-12',NULL,800.0,4800.0,19200.0,0,0.0,'Iptal','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Kiralamalar VALUES(990,3,1,1,NULL,'2026-08-01','2026-08-10',NULL,500.0,NULL,NULL,0,1500.0,'Basladi','2026-05-20 22:11:14','2026-05-20 22:11:14');
INSERT INTO Kiralamalar VALUES(991,8,1,1,NULL,'2026-04-01','2026-04-05',NULL,500.0,NULL,NULL,0,1500.0,'Basladi','2026-05-20 22:11:14','2026-05-20 22:11:14');
INSERT INTO Kiralama_Ek_Suruculer VALUES(1,59,67,67,1,'2026-04-26 15:59:58');
INSERT INTO Kiralama_Ek_Suruculer VALUES(2,59,68,68,1,'2026-04-26 15:59:58');
INSERT INTO Kiralama_Ek_Suruculer VALUES(3,60,69,69,1,'2026-04-26 15:59:58');
INSERT INTO Kiralama_Ek_Suruculer VALUES(4,61,70,70,1,'2026-04-26 15:59:58');
INSERT INTO Kiralama_Ek_Suruculer VALUES(5,62,71,71,1,'2026-04-26 15:59:58');
INSERT INTO Kiralama_Ek_Suruculer VALUES(6,63,72,72,1,'2026-04-26 15:59:58');
INSERT INTO Kiralama_Ek_Suruculer VALUES(7,64,73,73,1,'2026-04-26 15:59:58');
INSERT INTO Kiralama_Ek_Suruculer VALUES(8,65,74,74,1,'2026-04-26 15:59:58');
INSERT INTO Kiralama_Ek_Suruculer VALUES(9,66,75,75,1,'2026-04-26 15:59:58');
INSERT INTO Kiralama_Ek_Suruculer VALUES(10,67,76,76,1,'2026-04-26 15:59:58');
INSERT INTO Kiralama_Kontrol VALUES(1,1,44800,45200,100,85,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(2,2,61500,62100,90,75,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',45.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(3,3,38400,38900,100,90,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(4,4,69800,71500,85,70,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,250.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(5,5,28600,29000,100,95,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(6,6,54700,55300,90,80,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',30.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(7,7,48100,48700,100,90,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(8,8,32700,33200,95,85,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(9,9,59200,59800,100,80,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(10,10,40500,41100,90,75,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',60.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(11,11,37700,38400,100,90,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(12,12,50700,51200,95,80,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(13,13,43100,43700,100,85,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(14,14,29400,29900,90,75,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',90.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(15,15,66200,66800,100,90,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(16,16,54500,55100,85,70,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(17,17,47700,48300,100,85,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(18,18,37000,37600,90,65,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,300.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(19,19,71600,72400,100,80,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(20,20,44100,44900,95,85,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',45.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(21,21,31800,32600,100,90,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(22,22,47300,48100,100,85,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(23,23,39000,39800,95,75,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(24,24,26500,27300,90,80,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(25,25,52900,53700,100,90,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(26,26,27600,28400,100,90,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(27,27,40900,41700,100,85,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(28,28,33100,33900,95,80,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',120.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(29,29,18400,19200,100,90,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(30,30,44500,45300,100,85,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(31,31,61300,62100,95,80,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(32,32,38000,38800,100,75,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(33,33,56600,57400,90,80,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(34,34,28100,29600,100,85,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',75.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(35,35,26000,26700,100,90,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(36,36,51600,52400,100,85,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(37,37,38900,39700,90,75,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(38,38,30900,31800,100,80,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',60.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(39,39,75400,76200,95,85,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(40,40,44400,45200,100,90,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(41,41,60300,61500,95,80,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',45.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(42,42,26200,26500,100,90,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(43,43,54000,54800,90,75,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(44,44,65100,66800,100,85,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(45,45,44100,44500,100,90,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(46,46,27400,27600,95,85,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(47,47,40100,40900,100,80,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(48,48,32300,33100,90,75,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',105.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(49,49,30200,31500,100,90,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(50,50,58500,59300,95,80,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(51,51,56600,60000,100,85,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',180.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(52,52,43900,44500,100,90,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(53,53,57000,58500,90,75,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(54,54,43100,43900,100,85,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',90.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(55,55,30800,31800,95,80,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(56,56,40500,41200,100,90,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(57,57,60900,61700,100,85,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(58,58,35100,35900,95,80,'Synthetic pickup damage note','Synthetic return damage note','Synthetic pickup cleanliness note','Synthetic return cleanliness note',60.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(59,59,52200,NULL,100,NULL,'Synthetic pickup damage note',NULL,'Synthetic pickup cleanliness note',NULL,0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(60,60,44600,NULL,95,NULL,'Synthetic pickup damage note',NULL,'Synthetic pickup cleanliness note',NULL,0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(61,61,29500,NULL,100,NULL,'Synthetic pickup damage note',NULL,'Synthetic pickup cleanliness note',NULL,0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(62,62,55200,NULL,90,NULL,'Synthetic pickup damage note',NULL,'Synthetic pickup cleanliness note',NULL,0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(63,63,28700,NULL,100,NULL,'Synthetic pickup damage note',NULL,'Synthetic pickup cleanliness note',NULL,0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(64,64,43100,NULL,95,NULL,'Synthetic pickup damage note',NULL,'Synthetic pickup cleanliness note',NULL,0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(65,65,56500,NULL,100,NULL,'Synthetic pickup damage note',NULL,'Synthetic pickup cleanliness note',NULL,0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(66,66,59000,NULL,90,NULL,'Synthetic pickup damage note',NULL,'Synthetic pickup cleanliness note',NULL,0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(67,67,38900,NULL,100,NULL,'Synthetic pickup damage note',NULL,'Synthetic pickup cleanliness note',NULL,0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(68,68,47000,NULL,95,NULL,'Synthetic pickup damage note',NULL,'Synthetic pickup cleanliness note',NULL,0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(69,69,71400,NULL,100,NULL,'Synthetic pickup damage note',NULL,'Synthetic pickup cleanliness note',NULL,0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(70,70,31200,NULL,90,NULL,'Synthetic pickup damage note',NULL,'Synthetic pickup cleanliness note',NULL,0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(71,71,44600,NULL,100,NULL,'Synthetic pickup damage note',NULL,'Synthetic pickup cleanliness note',NULL,0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(72,72,22500,NULL,95,NULL,'Synthetic pickup damage note',NULL,'Synthetic pickup cleanliness note',NULL,0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(73,73,56700,NULL,100,NULL,'Synthetic pickup damage note',NULL,'Synthetic pickup cleanliness note',NULL,0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(74,74,74600,NULL,90,NULL,'Synthetic pickup damage note',NULL,'Synthetic pickup cleanliness note',NULL,0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(75,75,43000,NULL,100,NULL,'Synthetic pickup damage note',NULL,'Synthetic pickup cleanliness note',NULL,0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(76,76,47000,NULL,95,NULL,'Synthetic pickup damage note',NULL,'Synthetic pickup cleanliness note',NULL,0.0,0.0,'Synthetic inspection note');
INSERT INTO Kiralama_Kontrol VALUES(77,77,61100,NULL,100,NULL,'Synthetic pickup damage note',NULL,'Synthetic pickup cleanliness note',NULL,0.0,0.0,'Synthetic inspection note');
INSERT INTO Odemeler VALUES(1,1,1,'2024-01-10',2500.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(2,1,1,'2024-01-10',1500.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(3,1,2,'2024-01-15',1500.0,'Kredi Karti','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(4,2,2,'2024-01-20',3500.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(5,2,2,'2024-01-20',1500.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(6,2,1,'2024-01-27',1500.0,'Nakit','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(7,3,1,'2024-02-05',2500.0,'EFT','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(8,3,1,'2024-02-05',1500.0,'EFT','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(9,3,3,'2024-02-10',1500.0,'EFT','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(10,4,3,'2024-02-15',6500.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(11,4,3,'2024-02-15',1500.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(12,4,2,'2024-02-28',1500.0,'Kredi Karti','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(13,5,2,'2024-03-01',2200.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(14,5,2,'2024-03-01',1650.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(15,5,1,'2024-03-05',1650.0,'Nakit','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(16,6,1,'2024-03-10',4235.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(17,6,1,'2024-03-10',1650.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(18,6,4,'2024-03-17',1650.0,'Kredi Karti','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(19,7,4,'2024-04-01',3500.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(20,7,4,'2024-04-01',1500.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(21,7,2,'2024-04-08',1500.0,'Nakit','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(22,8,2,'2024-04-15',3000.0,'EFT','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(23,8,2,'2024-04-15',1500.0,'EFT','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(24,8,3,'2024-04-20',1500.0,'EFT','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(25,9,3,'2024-05-02',3500.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(26,9,3,'2024-05-02',1500.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(27,9,1,'2024-05-09',1500.0,'Kredi Karti','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(28,9,1,'2024-05-09',150.0,'Nakit','Ceza','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(29,10,1,'2024-05-15',3500.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(30,10,1,'2024-05-15',1500.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(31,10,4,'2024-05-22',1500.0,'Nakit','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(32,11,2,'2024-01-08',5600.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(33,11,2,'2024-01-08',2400.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(34,11,1,'2024-01-15',2400.0,'Kredi Karti','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(35,12,1,'2024-01-20',4000.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(36,12,1,'2024-01-20',2400.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(37,12,3,'2024-01-26',2400.0,'Nakit','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(38,13,3,'2024-02-03',5600.0,'EFT','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(39,13,3,'2024-02-03',2400.0,'EFT','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(40,13,2,'2024-02-10',2400.0,'EFT','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(41,14,4,'2024-02-18',4400.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(42,14,4,'2024-02-18',2640.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(43,14,1,'2024-02-25',2640.0,'Kredi Karti','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(44,14,1,'2024-02-25',90.0,'Nakit','Ceza','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(45,15,2,'2024-03-04',5600.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(46,15,2,'2024-03-04',2400.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(47,15,4,'2024-03-11',2400.0,'Nakit','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(48,16,1,'2024-03-18',5600.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(49,16,1,'2024-03-18',2400.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(50,16,3,'2024-03-25',2400.0,'Kredi Karti','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(51,17,3,'2024-04-02',5600.0,'EFT','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(52,17,3,'2024-04-02',2400.0,'EFT','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(53,17,2,'2024-04-09',2400.0,'EFT','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(54,18,2,'2024-04-20',5600.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(55,18,2,'2024-04-20',2400.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(56,18,1,'2024-04-30',2400.0,'Nakit','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(57,18,1,'2024-04-30',900.0,'Nakit','Gecikme','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(58,18,1,'2024-04-30',300.0,'Nakit','Ceza','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(59,19,4,'2024-05-06',6160.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(60,19,4,'2024-05-06',2640.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(61,19,3,'2024-05-13',2640.0,'Kredi Karti','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(62,20,1,'2024-05-20',6160.0,'EFT','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(63,20,1,'2024-05-20',2640.0,'EFT','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(64,20,4,'2024-05-27',2640.0,'EFT','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(65,21,2,'2024-01-15',9240.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(66,21,2,'2024-01-15',3600.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(67,21,1,'2024-01-22',3600.0,'Kredi Karti','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(68,22,1,'2024-02-01',8400.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(69,22,1,'2024-02-01',3600.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(70,22,3,'2024-02-08',3600.0,'Nakit','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(71,23,3,'2024-02-20',8400.0,'EFT','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(72,23,3,'2024-02-20',3600.0,'EFT','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(73,23,2,'2024-02-28',3600.0,'EFT','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(74,23,2,'2024-02-28',1800.0,'Nakit','Gecikme','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(75,24,4,'2024-03-08',8400.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(76,24,4,'2024-03-08',3600.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(77,24,1,'2024-03-15',3600.0,'Kredi Karti','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(78,25,2,'2024-03-25',8400.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(79,25,2,'2024-03-25',3600.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(80,25,4,'2024-04-01',3600.0,'Nakit','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(81,26,1,'2024-01-12',17500.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(82,26,1,'2024-01-12',7500.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(83,26,2,'2024-01-19',7500.0,'Kredi Karti','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(84,27,3,'2024-02-05',17500.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(85,27,3,'2024-02-05',7500.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(86,27,1,'2024-02-13',7500.0,'Nakit','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(87,27,1,'2024-02-13',3750.0,'Nakit','Gecikme','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(88,28,2,'2024-03-01',17500.0,'EFT','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(89,28,2,'2024-03-01',7500.0,'EFT','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(90,28,4,'2024-03-08',7500.0,'EFT','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(91,28,4,'2024-03-08',120.0,'Nakit','Ceza','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(92,29,4,'2024-04-10',17500.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(93,29,4,'2024-04-10',7500.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(94,29,3,'2024-04-17',7500.0,'Kredi Karti','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(95,30,1,'2024-01-08',10500.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(96,30,1,'2024-01-08',4500.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(97,30,2,'2024-01-15',4500.0,'Kredi Karti','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(98,31,2,'2024-01-22',10500.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(99,31,2,'2024-01-22',4500.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(100,31,3,'2024-01-29',4500.0,'Nakit','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(101,32,3,'2024-02-12',10500.0,'EFT','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(102,32,3,'2024-02-12',4500.0,'EFT','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(103,32,1,'2024-02-21',4500.0,'EFT','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(104,32,1,'2024-02-21',3000.0,'Nakit','Gecikme','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(105,33,4,'2024-03-04',10500.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(106,33,4,'2024-03-04',4500.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(107,33,2,'2024-03-11',4500.0,'Kredi Karti','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(108,34,2,'2024-03-25',10500.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(109,34,2,'2024-03-25',4950.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(110,34,4,'2024-04-01',4950.0,'Nakit','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(111,34,4,'2024-04-01',75.0,'Nakit','Ceza','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(112,35,2,'2024-04-15',9240.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(113,35,2,'2024-04-15',4950.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(114,35,3,'2024-04-22',4950.0,'Kredi Karti','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(115,36,3,'2024-01-10',7700.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(116,36,3,'2024-01-10',3300.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(117,36,1,'2024-01-17',3300.0,'Kredi Karti','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(118,37,1,'2024-02-14',7700.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(119,37,1,'2024-02-14',3300.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(120,37,4,'2024-02-21',3300.0,'Nakit','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(121,38,4,'2024-03-18',7700.0,'EFT','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(122,38,4,'2024-03-18',3300.0,'EFT','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(123,38,2,'2024-03-25',3300.0,'EFT','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(124,38,2,'2024-03-25',60.0,'Nakit','Ceza','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(125,39,2,'2024-04-22',8470.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(126,39,2,'2024-04-22',3630.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(127,39,3,'2024-04-29',3630.0,'Kredi Karti','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(128,40,1,'2024-06-01',3500.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(129,40,1,'2024-06-01',1500.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(130,40,4,'2024-06-08',1500.0,'Nakit','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(131,41,2,'2024-06-10',3500.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(132,41,2,'2024-06-10',1500.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(133,41,3,'2024-06-18',1500.0,'Kredi Karti','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(134,41,3,'2024-06-18',750.0,'Nakit','Gecikme','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(135,42,3,'2024-06-20',3500.0,'EFT','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(136,42,3,'2024-06-20',1500.0,'EFT','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(137,42,1,'2024-06-27',1500.0,'EFT','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(138,43,1,'2024-07-01',4400.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(139,43,1,'2024-07-01',1650.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(140,43,2,'2024-07-08',1650.0,'Nakit','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(141,44,4,'2024-07-10',3500.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(142,44,4,'2024-07-10',1500.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(143,44,3,'2024-07-17',1500.0,'Kredi Karti','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(144,45,2,'2024-06-05',5600.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(145,45,2,'2024-06-05',2400.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(146,45,1,'2024-06-12',2400.0,'Kredi Karti','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(147,46,1,'2024-06-18',5600.0,'EFT','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(148,46,1,'2024-06-18',2400.0,'EFT','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(149,46,4,'2024-06-26',2400.0,'EFT','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(150,46,4,'2024-06-26',1200.0,'Nakit','Gecikme','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(151,47,3,'2024-05-10',8400.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(152,47,3,'2024-05-10',3600.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(153,47,2,'2024-05-17',3600.0,'Nakit','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(154,48,2,'2024-05-25',8400.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(155,48,2,'2024-05-25',3600.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(156,48,1,'2024-06-01',3600.0,'Kredi Karti','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(157,49,4,'2024-05-15',17500.0,'EFT','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(158,49,4,'2024-05-15',7500.0,'EFT','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(159,49,3,'2024-05-22',7500.0,'EFT','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(160,50,1,'2024-05-08',10500.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(161,50,1,'2024-05-08',4500.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(162,50,2,'2024-05-15',4500.0,'Nakit','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(163,51,3,'2024-05-20',10500.0,'EFT','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(164,51,3,'2024-05-20',4500.0,'EFT','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(165,51,4,'2024-05-27',4500.0,'EFT','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(166,52,4,'2024-03-04',7560.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(167,52,4,'2024-03-04',3600.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(168,52,1,'2024-03-11',3600.0,'Kredi Karti','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(169,53,1,'2024-04-08',7560.0,'EFT','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(170,53,1,'2024-04-08',3600.0,'EFT','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(171,53,3,'2024-04-15',3600.0,'EFT','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(172,54,3,'2024-05-12',7560.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(173,54,3,'2024-05-12',3600.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(174,54,2,'2024-05-19',3600.0,'Nakit','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(175,55,4,'2024-02-01',15360.0,'EFT','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(176,55,4,'2024-02-01',5000.0,'EFT','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(177,55,1,'2024-03-01',5000.0,'EFT','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(178,56,1,'2024-03-05',15360.0,'EFT','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(179,56,1,'2024-03-05',5000.0,'EFT','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(180,56,2,'2024-04-05',5000.0,'EFT','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(181,57,2,'2024-02-15',51000.0,'EFT','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(182,57,2,'2024-02-15',10000.0,'EFT','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(183,57,3,'2024-03-15',10000.0,'EFT','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(184,58,3,'2024-04-01',37800.0,'EFT','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(185,58,3,'2024-04-01',7000.0,'EFT','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(186,58,1,'2024-04-29',7000.0,'EFT','Depozito','Iade Edildi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(187,59,1,'2025-04-10',2500.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(188,59,1,'2025-04-10',1500.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(189,60,2,'2025-04-12',3300.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(190,60,2,'2025-04-12',1650.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(191,61,3,'2025-04-15',2500.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(192,61,3,'2025-04-15',1500.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(193,62,4,'2025-04-18',2750.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(194,62,4,'2025-04-18',1650.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(195,63,1,'2025-04-20',2500.0,'EFT','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(196,63,1,'2025-04-20',1500.0,'EFT','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(197,64,2,'2025-04-08',5600.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(198,64,2,'2025-04-08',2400.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(199,65,3,'2025-04-11',6160.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(200,65,3,'2025-04-11',2640.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(201,66,1,'2025-04-14',6160.0,'EFT','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(202,66,1,'2025-04-14',2640.0,'EFT','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(203,67,4,'2025-04-16',5600.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(204,67,4,'2025-04-16',2400.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(205,68,2,'2025-04-19',6160.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(206,68,2,'2025-04-19',2640.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(207,69,1,'2025-04-05',8400.0,'EFT','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(208,69,1,'2025-04-05',3600.0,'EFT','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(209,70,3,'2025-04-10',8400.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(210,70,3,'2025-04-10',3600.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(211,71,2,'2025-04-15',9240.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(212,71,2,'2025-04-15',3960.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(213,72,4,'2025-04-08',17500.0,'EFT','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(214,72,4,'2025-04-08',7500.0,'EFT','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(215,73,1,'2025-04-12',17500.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(216,73,1,'2025-04-12',7500.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(217,74,2,'2025-04-06',10500.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(218,74,2,'2025-04-06',4500.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(219,75,3,'2025-04-09',9900.0,'EFT','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(220,75,3,'2025-04-09',4950.0,'EFT','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(221,76,1,'2025-04-13',10500.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(222,76,1,'2025-04-13',4500.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(223,77,4,'2025-04-17',9900.0,'Nakit','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(224,77,4,'2025-04-17',4950.0,'Nakit','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(225,78,2,'2025-04-10',8470.0,'EFT','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(226,78,2,'2025-04-10',3630.0,'EFT','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(227,79,3,'2025-04-14',7700.0,'Kredi Karti','Kira','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Odemeler VALUES(228,79,3,'2025-04-14',3300.0,'Kredi Karti','Depozito','Odeme Alindi','Synthetic payment note','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(1,1,'Periyodik','2023-06-15','2023-06-16','Synthetic maintenance note',1850.0,'Sample Service Center','2025-06-15',60000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(2,1,'Lastik Degisimi','2024-01-10','2024-01-10','Synthetic maintenance note',4200.0,'Sample Service Center','2026-01-10',80000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(3,2,'Periyodik','2023-04-20','2023-04-21','Synthetic maintenance note',1750.0,'Sample Service Center','2025-04-20',70000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(4,3,'Periyodik','2023-08-05','2023-08-06','Synthetic maintenance note',2300.0,'Sample Service Center','2025-08-05',50000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(5,3,'Ariza','2024-02-12','2024-02-14','Synthetic maintenance note',3800.0,'Sample Service Center',NULL,NULL,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(6,4,'Periyodik','2023-11-18','2023-11-19','Synthetic maintenance note',1900.0,'Sample Service Center','2025-11-18',85000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(7,5,'Periyodik','2024-03-22','2024-03-23','Synthetic maintenance note',1650.0,'Sample Service Center','2026-03-22',40000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(8,6,'Lastik Degisimi','2024-05-08','2024-05-08','Synthetic maintenance note',3600.0,'Sample Service Center','2025-11-08',65000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(9,7,'Periyodik','2023-07-14','2023-07-15','Synthetic maintenance note',1800.0,'Sample Service Center','2025-07-14',58000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(10,8,'Periyodik','2024-01-28','2024-01-29','Synthetic maintenance note',4500.0,'Sample Service Center','2026-01-28',50000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(11,10,'Periyodik','2023-09-03','2023-09-04','Synthetic maintenance note',1700.0,'Sample Service Center','2025-09-03',55000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(12,12,'Periyodik','2024-04-15','2024-04-16','Synthetic maintenance note',2100.0,'Sample Service Center','2026-04-15',95000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(13,15,'Periyodik','2023-12-10','2023-12-11','Synthetic maintenance note',1950.0,'Sample Service Center','2025-12-10',56000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(14,20,'Periyodik','2024-02-25','2024-02-26','Synthetic maintenance note',2400.0,'Sample Service Center','2026-02-25',70000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(15,21,'Periyodik','2023-05-18','2023-05-19','Synthetic maintenance note',3200.0,'Sample Service Center','2025-05-18',48000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(16,22,'Lastik Degisimi','2024-03-07','2024-03-07','Synthetic maintenance note',3800.0,'Sample Service Center','2024-11-07',60000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(17,23,'Periyodik','2023-10-25','2023-10-26','Synthetic maintenance note',4100.0,'Sample Service Center','2025-10-25',56000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(18,25,'Periyodik','2024-01-14','2024-01-15','Synthetic maintenance note',2000.0,'Sample Service Center','2026-01-14',80000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(19,27,'Periyodik','2023-07-29','2023-07-30','Synthetic maintenance note',2250.0,'Sample Service Center','2025-07-29',58000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(20,30,'Ariza','2024-03-18','2024-03-21','Synthetic maintenance note',7800.0,'Sample Service Center',NULL,NULL,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(21,33,'Periyodik','2023-08-12','2023-08-13','Synthetic maintenance note',2100.0,'Sample Service Center','2025-08-12',57000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(22,40,'Periyodik','2024-04-02','2024-04-03','Synthetic maintenance note',3100.0,'Sample Service Center','2026-04-02',80000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(23,41,'Periyodik','2023-06-28','2023-06-29','Synthetic maintenance note',3500.0,'Sample Service Center','2025-06-28',42000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(24,42,'Periyodik','2024-01-05','2024-01-07','Synthetic maintenance note',5200.0,'Sample Service Center','2026-01-05',60000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(25,43,'Periyodik','2023-11-14','2023-11-15','Synthetic maintenance note',4300.0,'Sample Service Center','2025-11-14',50000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(26,44,'Periyodik','2024-02-20','2024-02-21','Synthetic maintenance note',4000.0,'Sample Service Center','2026-02-20',38000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(27,56,'Periyodik','2023-09-10','2023-09-11','Synthetic maintenance note',5500.0,'Sample Service Center','2025-09-10',38000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(28,57,'Periyodik','2024-03-15','2024-03-16','Synthetic maintenance note',5800.0,'Sample Service Center','2026-03-15',50000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(29,60,'Lastik Degisimi','2024-05-20','2024-05-20','Synthetic maintenance note',8500.0,'Sample Service Center','2026-05-20',70000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(30,68,'Periyodik','2023-10-08','2023-10-09','Synthetic maintenance note',3800.0,'Sample Service Center','2025-10-08',55000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(31,70,'Periyodik','2024-02-14','2024-02-15','Synthetic maintenance note',2800.0,'Sample Service Center','2026-02-14',50000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(32,72,'Periyodik','2023-07-22','2023-07-24','Synthetic maintenance note',6200.0,'Sample Service Center','2025-07-22',38000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(33,74,'Periyodik','2024-04-28','2024-04-29','Synthetic maintenance note',3900.0,'Sample Service Center','2026-04-28',54000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(34,86,'Periyodik','2024-11-01','2024-11-03','Synthetic maintenance note',2400.0,'Sample Service Center','2026-11-01',62000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(35,87,'Ariza','2024-12-05','2024-12-08','Synthetic maintenance note',4100.0,'Sample Service Center',NULL,NULL,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(36,90,'Periyodik','2024-08-18','2024-08-19','Synthetic maintenance note',3200.0,'Sample Service Center','2026-08-18',43000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(37,91,'Lastik Degisimi','2024-10-12','2024-10-12','Synthetic maintenance note',5200.0,'Sample Service Center','2025-04-12',70000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(38,96,'Periyodik','2023-06-05','2023-06-07','Synthetic maintenance note',3800.0,'Sample Service Center','2025-06-05',110000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(39,98,'Periyodik','2023-09-18','2023-09-20','Synthetic maintenance note',4900.0,'Sample Service Center','2025-09-18',95000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(40,100,'Periyodik','2024-01-22','2024-01-24','Synthetic maintenance note',4200.0,'Sample Service Center','2026-01-22',100000,'Tamamlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(41,88,'Ariza','2025-04-10',NULL,'Synthetic maintenance note',0.0,'Sample Service Center',NULL,NULL,'Devam Ediyor','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(42,89,'Periyodik','2025-04-15',NULL,'Synthetic maintenance note',0.0,'Sample Service Center',NULL,NULL,'Planlandi','2026-04-26 15:59:58');
INSERT INTO Bakim_Kayitlari VALUES(43,92,'Lastik Degisimi','2025-04-18',NULL,'Synthetic maintenance note',0.0,'Sample Service Center',NULL,NULL,'Planlandi','2026-04-26 15:59:58');
INSERT INTO Hasar_Kayitlari VALUES(1,2,2,'2024-01-27','Synthetic damage note','Hafif',0,0,'Serviste','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Hasar_Kayitlari VALUES(2,4,4,'2024-02-28','Synthetic damage note','Hafif',0,0,'Serviste','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Hasar_Kayitlari VALUES(3,12,12,'2024-01-26','Synthetic damage note','Hafif',0,0,'Serviste','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Hasar_Kayitlari VALUES(4,18,18,'2024-04-30','Synthetic damage note','Orta',1,0,'Serviste','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Hasar_Kayitlari VALUES(5,23,23,'2024-02-28','Synthetic damage note','Orta',0,0,'Serviste','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Hasar_Kayitlari VALUES(6,27,27,'2024-02-13','Synthetic damage note','Hafif',0,0,'Serviste','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Hasar_Kayitlari VALUES(7,32,32,'2024-02-21','Synthetic damage note','Orta',1,0,'Serviste','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Hasar_Kayitlari VALUES(8,43,43,'2024-02-28','Synthetic damage note','Orta',1,0,'Serviste','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Hasar_Kayitlari VALUES(9,57,27,'2024-02-13','Synthetic damage note','Hafif',0,0,'Serviste','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Hasar_Kayitlari VALUES(10,70,32,'2024-02-21','Synthetic damage note','Hafif',0,0,'Serviste','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Hasar_Kayitlari VALUES(11,41,41,'2024-06-18','Synthetic damage note','Hafif',0,0,'Serviste','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Hasar_Kayitlari VALUES(12,46,46,'2024-06-26','Synthetic damage note','Hafif',0,0,'Serviste','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Hasar_Kayitlari VALUES(13,1,NULL,'2023-11-15','Synthetic damage note','Hafif',0,0,'Serviste','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Hasar_Kayitlari VALUES(14,5,NULL,'2024-01-08','Synthetic damage note','Hafif',0,0,'Serviste','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Hasar_Kayitlari VALUES(15,22,NULL,'2023-09-20','Synthetic damage note','Orta',0,0,'Serviste','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Hasar_Kayitlari VALUES(16,45,NULL,'2023-12-03','Synthetic damage note','Agir',1,0,'Serviste','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Hasar_Kayitlari VALUES(17,68,NULL,'2024-03-15','Synthetic damage note','Hafif',0,0,'Serviste','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Hasar_Kayitlari VALUES(18,85,NULL,'2023-08-22','Synthetic damage note','Hafif',0,0,'Serviste','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Hasar_Kayitlari VALUES(19,16,NULL,'2025-04-20','Synthetic damage note','Hafif',0,0,'Serviste','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Hasar_Kayitlari VALUES(20,17,NULL,'2025-04-22','Synthetic damage note','Orta',1,0,'Serviste','2026-04-26 15:59:58','2026-04-26 15:59:58');
INSERT INTO Hasar_Servis_Sureci VALUES(1,1,'Sample Repair Center',1200.0,80.0,0,'Bitti');
INSERT INTO Hasar_Servis_Sureci VALUES(2,2,'Sample Repair Center',850.0,90.0,0,'Bitti');
INSERT INTO Hasar_Servis_Sureci VALUES(3,3,'Sample Repair Center',600.0,70.0,0,'Bitti');
INSERT INTO Hasar_Servis_Sureci VALUES(4,4,'Sample Repair Center',4500.0,100.0,1,'Bitti');
INSERT INTO Hasar_Servis_Sureci VALUES(5,5,'Sample Repair Center',2800.0,85.0,0,'Bitti');
INSERT INTO Hasar_Servis_Sureci VALUES(6,6,'Sample Repair Center',2200.0,75.0,0,'Bitti');
INSERT INTO Hasar_Servis_Sureci VALUES(7,7,'Sample Repair Center',5500.0,100.0,1,'Bitti');
INSERT INTO Hasar_Servis_Sureci VALUES(8,8,'Sample Repair Center',3100.0,90.0,1,'Bitti');
INSERT INTO Hasar_Servis_Sureci VALUES(9,9,'Sample Repair Center',1800.0,80.0,0,'Bitti');
INSERT INTO Hasar_Servis_Sureci VALUES(10,10,'Sample Repair Center',1400.0,85.0,0,'Bitti');
INSERT INTO Hasar_Servis_Sureci VALUES(11,11,'Sample Repair Center',950.0,80.0,0,'Bitti');
INSERT INTO Hasar_Servis_Sureci VALUES(12,12,'Sample Repair Center',1750.0,75.0,0,'Bitti');
INSERT INTO Hasar_Servis_Sureci VALUES(13,13,'Sample Repair Center',750.0,60.0,0,'Bitti');
INSERT INTO Hasar_Servis_Sureci VALUES(14,14,'Sample Repair Center',900.0,40.0,1,'Bitti');
INSERT INTO Hasar_Servis_Sureci VALUES(15,15,'Sample Repair Center',12500.0,100.0,1,'Bitti');
INSERT INTO Hasar_Servis_Sureci VALUES(16,16,'Sample Repair Center',18000.0,100.0,1,'Bitti');
INSERT INTO Hasar_Servis_Sureci VALUES(17,17,'Sample Repair Center',3200.0,50.0,0,'Bitti');
INSERT INTO Hasar_Servis_Sureci VALUES(18,18,'Sample Repair Center',2600.0,60.0,0,'Bitti');
INSERT INTO Hasar_Servis_Sureci VALUES(19,19,'Sample Repair Center',0.0,0.0,0,'Bekliyor');
INSERT INTO Hasar_Servis_Sureci VALUES(20,20,'Sample Repair Center',0.0,0.0,0,'Bekliyor');
INSERT INTO Gecikme_Kayitlari VALUES(1,12,1,1200.0,1200.0,1,'Synthetic late return note','2026-04-26 15:59:58');
INSERT INTO Gecikme_Kayitlari VALUES(2,18,3,1200.0,3600.0,1,'Synthetic late return note','2026-04-26 15:59:58');
INSERT INTO Gecikme_Kayitlari VALUES(3,23,1,1800.0,1800.0,1,'Synthetic late return note','2026-04-26 15:59:58');
INSERT INTO Gecikme_Kayitlari VALUES(4,27,1,3750.0,3750.0,1,'Synthetic late return note','2026-04-26 15:59:58');
INSERT INTO Gecikme_Kayitlari VALUES(5,32,2,2250.0,4500.0,1,'Synthetic late return note','2026-04-26 15:59:58');
INSERT INTO Gecikme_Kayitlari VALUES(6,41,1,750.0,750.0,1,'Synthetic late return note','2026-04-26 15:59:58');
INSERT INTO Gecikme_Kayitlari VALUES(7,46,1,1200.0,1200.0,1,'Synthetic late return note','2026-04-26 15:59:58');
INSERT INTO Segment_Fiyatlari VALUES('Ekonomi',500.0,0.8499999999999999778,0.6999999999999999556,1.100000000000000089);
INSERT INTO Segment_Fiyatlari VALUES('Orta',800.0,0.8499999999999999778,0.6999999999999999556,1.100000000000000089);
INSERT INTO Segment_Fiyatlari VALUES('Ust',1200.0,0.8499999999999999778,0.6999999999999999556,1.120000000000000107);
INSERT INTO Segment_Fiyatlari VALUES('Luks',2500.0,0.8199999999999999512,0.6800000000000000488,1.0);
INSERT INTO Segment_Fiyatlari VALUES('SUV',1500.0,0.8299999999999999601,0.6899999999999999467,1.080000000000000072);
INSERT INTO Segment_Fiyatlari VALUES('Minivan',1100.0,0.839999999999999969,0.6999999999999999556,1.100000000000000089);
INSERT INTO Segment_Fiyatlari VALUES('Ticari',700.0,0.8599999999999999867,0.7199999999999999734,1.050000000000000044);
INSERT INTO Protokol_Indirimleri VALUES(1,'Sample Organization','Sample Role',NULL,0.1000000000000000055,'Synthetic protocol discount');
INSERT INTO Protokol_Indirimleri VALUES(2,'Sample Organization','Sample Role','Preferred Sample',0.5,'Synthetic protocol discount');
INSERT INTO Fiyat_Hesap_Giris VALUES(1,5,30,'Sample Organization','Sample Role','Preferred Sample');
DELETE FROM sqlite_sequence;
INSERT INTO sqlite_sequence VALUES('Protokol_Indirimleri',2);
INSERT INTO sqlite_sequence VALUES('Ulkeler',30);
INSERT INTO sqlite_sequence VALUES('Ehliyet_Siniflari',12);
INSERT INTO sqlite_sequence VALUES('Personeller',15);
INSERT INTO sqlite_sequence VALUES('Arac_Modelleri',30);
INSERT INTO sqlite_sequence VALUES('Araclar',105);
INSERT INTO sqlite_sequence VALUES('Musteriler',100);
INSERT INTO sqlite_sequence VALUES('Musteri_Ehliyetleri',100);
INSERT INTO sqlite_sequence VALUES('Arac_Belgeleri',420);
INSERT INTO sqlite_sequence VALUES('Bakim_Kayitlari',43);
INSERT INTO sqlite_sequence VALUES('Kiralamalar',991);
INSERT INTO sqlite_sequence VALUES('Kiralama_Kontrol',77);
INSERT INTO sqlite_sequence VALUES('Odemeler',228);
INSERT INTO sqlite_sequence VALUES('Hasar_Kayitlari',20);
INSERT INTO sqlite_sequence VALUES('Hasar_Servis_Sureci',20);
INSERT INTO sqlite_sequence VALUES('Gecikme_Kayitlari',8);
INSERT INTO sqlite_sequence VALUES('Kiralama_Ek_Suruculer',10);

COMMIT;
PRAGMA foreign_keys = ON;
PRAGMA foreign_key_check;

-- Recreate triggers after snapshot load.
-- ============================================================
-- ARAÇ KİRALAMA VERİTABANI - TRİGGER'LAR
-- ============================================================

-- ============================================================
-- TRİGGER 1: Bakım kaydı eklenince araç durumu "Bakımda" olur
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_bakim_baslangic
AFTER INSERT ON Bakim_Kayitlari
BEGIN
    UPDATE Araclar
    SET durum = 'Bakimda', updated_at = datetime('now','localtime')
    WHERE arac_id = NEW.arac_id
      AND NEW.bakim_durumu IN ('Planlandi', 'Devam Ediyor');
END;

-- ============================================================
-- TRİGGER 2: Bakım tamamlanınca araç durumu "Kiralanabilir" olur
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_bakim_tamamlandi
AFTER UPDATE ON Bakim_Kayitlari
WHEN NEW.bakim_durumu = 'Tamamlandi' AND OLD.bakim_durumu != 'Tamamlandi'
BEGIN
    UPDATE Araclar
    SET durum = 'Kiralanabilir', updated_at = datetime('now','localtime')
    WHERE arac_id = NEW.arac_id;
END;

-- ============================================================
-- TRİGGER 3: Bakımdaki araç kiralanamaz
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_kiralama_bakimda_engel
BEFORE INSERT ON Kiralamalar
BEGIN
    SELECT CASE
        WHEN (SELECT durum FROM Araclar WHERE arac_id = NEW.arac_id) = 'Bakimda'
        THEN RAISE(ABORT, 'HATA: Bu araç bakımda olduğu için kiralanamaz.')
    END;
END;

-- ============================================================
-- TRİGGER 4: Kiradaki araç tekrar kiralanamaz
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_kiralama_kirada_engel
BEFORE INSERT ON Kiralamalar
BEGIN
    SELECT CASE
        WHEN (SELECT durum FROM Araclar WHERE arac_id = NEW.arac_id) = 'Kirada'
        THEN RAISE(ABORT, 'HATA: Bu araç zaten kirada olduğu için kiralanamaz.')
    END;
END;

-- ============================================================
-- TRİGGER 5: Aynı araç, aynı tarihlerde çakışan kiralama engeli
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_kiralama_tarih_cakisma
BEFORE INSERT ON Kiralamalar
BEGIN
    SELECT CASE
        WHEN EXISTS (
            SELECT 1 FROM Kiralamalar
            WHERE arac_id = NEW.arac_id
              AND kiralama_durumu = 'Basladi'
              AND cikis_tarihi < NEW.planlanan_teslim_tarihi
              AND planlanan_teslim_tarihi > NEW.cikis_tarihi
        )
        THEN RAISE(ABORT, 'HATA: Bu araç belirtilen tarihler arasında zaten kiralanmış.')
    END;
END;

-- ============================================================
-- TRİGGER 6: Kiralama oluşturulunca araç durumu "Kirada" olur
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_kiralama_basladi_arac
AFTER INSERT ON Kiralamalar
WHEN NEW.kiralama_durumu = 'Basladi'
BEGIN
    UPDATE Araclar
    SET durum = 'Kirada', updated_at = datetime('now','localtime')
    WHERE arac_id = NEW.arac_id;
END;

-- ============================================================
-- TRİGGER 7: Kiralama aktifleştirilince araç durumu "Kirada" olur
-- (İptalden geri alınma veya rezervasyon aktifleşme senaryosu)
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_kiralama_aktif_arac
AFTER UPDATE ON Kiralamalar
WHEN NEW.kiralama_durumu = 'Basladi' AND OLD.kiralama_durumu != 'Basladi'
BEGIN
    UPDATE Araclar
    SET durum = 'Kirada', updated_at = datetime('now','localtime')
    WHERE arac_id = NEW.arac_id;
END;

-- ============================================================
-- TRİGGER 8: Kiralama bitince araç durumu "Kiralanabilir" olur
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_kiralama_bitti_arac
AFTER UPDATE ON Kiralamalar
WHEN NEW.kiralama_durumu = 'Bitti' AND OLD.kiralama_durumu != 'Bitti'
BEGIN
    UPDATE Araclar
    SET durum = 'Kiralanabilir', updated_at = datetime('now','localtime')
    WHERE arac_id = NEW.arac_id;
END;

-- ============================================================
-- TRİGGER 9: Kara listedeki müşteri kiralama yapamaz
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_kara_liste_engel
BEFORE INSERT ON Kiralamalar
BEGIN
    SELECT CASE
        WHEN (SELECT kara_listede_mi FROM Musteriler WHERE musteri_id = NEW.musteri_id) = 1
        THEN RAISE(ABORT, 'HATA: Bu müşteri kara listede olduğu için kiralama yapılamaz.')
    END;
END;

-- ============================================================
-- TRİGGER 10: Pasif müşteri kiralama yapamaz
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_pasif_musteri_engel
BEFORE INSERT ON Kiralamalar
BEGIN
    SELECT CASE
        WHEN (SELECT aktif_mi FROM Musteriler WHERE musteri_id = NEW.musteri_id) = 0
        THEN RAISE(ABORT, 'HATA: Pasif müşteri kiralama yapamaz.')
    END;
END;

-- ============================================================
-- TRİGGER 11: Süresi dolmuş ehliyet ile kiralama yapılamaz
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_suresi_dolmus_ehliyet
BEFORE INSERT ON Kiralamalar
BEGIN
    SELECT CASE
        WHEN NOT EXISTS (
            SELECT 1 FROM Musteri_Ehliyetleri
            WHERE musteri_id = NEW.musteri_id
              AND ehliyet_durumu = 'Gecerli'
              AND gecerlilik_bitis_tarihi >= date('now')
        )
        THEN RAISE(ABORT, 'HATA: Müşterinin geçerli bir ehliyeti bulunmamaktadır.')
    END;
END;

-- ============================================================
-- TRİGGER 12: Ehliyet sınıfı araca uygun değilse kiralama engeli
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_ehliyet_sinifi_kontrol
BEFORE INSERT ON Kiralamalar
BEGIN
    SELECT CASE
        WHEN NOT EXISTS (
            SELECT 1
            FROM Musteri_Ehliyetleri me
            JOIN Arac_Modelleri am ON am.model_id = (
                SELECT model_id FROM Araclar WHERE arac_id = NEW.arac_id
            )
            WHERE me.musteri_id = NEW.musteri_id
              AND me.ehliyet_sinifi_id = am.gereken_ehliyet_sinifi_id
              AND me.ehliyet_durumu = 'Gecerli'
              AND me.gecerlilik_bitis_tarihi >= date('now')
        )
        THEN RAISE(ABORT, 'HATA: Müşterinin ehliyeti bu araç için gerekli sınıfta değil.')
    END;
END;

-- ============================================================
-- TRİGGER 13: Ehliyet yaşı 2 yıldan az olan (acemi) sürücü engeli
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_acemi_surucu_engel
BEFORE INSERT ON Kiralamalar
BEGIN
    SELECT CASE
        WHEN EXISTS (
            SELECT 1 FROM Musteri_Ehliyetleri
            WHERE musteri_id = NEW.musteri_id
              AND ehliyet_durumu = 'Gecerli'
              -- Veriliş tarihi 2 yıldan daha az önceyse acemi sürücü
              AND (julianday('now') - julianday(verilis_tarihi)) < 730
        )
        THEN RAISE(ABORT, 'HATA: Ehliyet yaşı 2 yıldan az olan acemi sürücü kiralama yapamaz.')
    END;
END;

-- ============================================================
-- TRİGGER 14: Geçersiz ehliyetli kişi ek sürücü olamaz
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_ek_surucu_ehliyet_gecersiz
BEFORE INSERT ON Kiralama_Ek_Suruculer
BEGIN
    SELECT CASE
        WHEN (
            SELECT ehliyet_durumu FROM Musteri_Ehliyetleri
            WHERE ehliyet_id = NEW.ehliyet_id
        ) != 'Gecerli'
        THEN RAISE(ABORT, 'HATA: Geçersiz veya süresi dolmuş ehliyet ile ek sürücü eklenemez.')
    END;
END;

-- ============================================================
-- TRİGGER 15: Ek sürücünün ehliyet sınıfı araca uygun değilse engel
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_ek_surucu_ehliyet_sinifi
BEFORE INSERT ON Kiralama_Ek_Suruculer
BEGIN
    SELECT CASE
        WHEN NOT EXISTS (
            SELECT 1
            FROM Musteri_Ehliyetleri me
            JOIN Kiralamalar k ON k.kiralama_id = NEW.kiralama_id
            JOIN Araclar a ON a.arac_id = k.arac_id
            JOIN Arac_Modelleri am ON am.model_id = a.model_id
            WHERE me.ehliyet_id = NEW.ehliyet_id
              AND me.ehliyet_sinifi_id = am.gereken_ehliyet_sinifi_id
        )
        THEN RAISE(ABORT, 'HATA: Ek sürücünün ehliyeti bu araç için uygun sınıfta değil.')
    END;
END;

-- ============================================================
-- TRİGGER 16: Aynı kişi aynı kiralamaya iki kez ek sürücü olamaz
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_ek_surucu_tekrar_engel
BEFORE INSERT ON Kiralama_Ek_Suruculer
BEGIN
    SELECT CASE
        WHEN EXISTS (
            SELECT 1 FROM Kiralama_Ek_Suruculer
            WHERE kiralama_id = NEW.kiralama_id
              AND musteri_id = NEW.musteri_id
        )
        THEN RAISE(ABORT, 'HATA: Bu kişi bu kiralamaya zaten ek sürücü olarak eklenmiş.')
    END;
END;

-- ============================================================
-- TRİGGER 17: Ana müşteri kendi kiralamasına ek sürücü eklenemez
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_ek_surucu_ana_musteri_engel
BEFORE INSERT ON Kiralama_Ek_Suruculer
BEGIN
    SELECT CASE
        WHEN (
            SELECT musteri_id FROM Kiralamalar WHERE kiralama_id = NEW.kiralama_id
        ) = NEW.musteri_id
        THEN RAISE(ABORT, 'HATA: Ana kiracı kendi kiralamasına ek sürücü olarak eklenemez.')
    END;
END;

-- ============================================================
-- TRİGGER 18: Teslim km girilince aracın mevcut km'si güncellenir
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_teslim_km_guncelle
AFTER UPDATE ON Kiralama_Kontrol
WHEN NEW.teslim_km IS NOT NULL AND OLD.teslim_km IS NULL
BEGIN
    UPDATE Araclar
    SET mevcut_km = NEW.teslim_km,
        updated_at = datetime('now','localtime')
    WHERE arac_id = (
        SELECT a.arac_id FROM Kiralamalar k
        JOIN Araclar a ON a.arac_id = k.arac_id
        WHERE k.kiralama_id = NEW.kiralama_id
    );
END;

-- ============================================================
-- TRİGGER 19: Araç geç teslim edilirse otomatik gecikme kaydı oluştur
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_gecikme_olustur
AFTER UPDATE ON Kiralamalar
WHEN NEW.kiralama_durumu = 'Bitti'
  AND NEW.gercek_teslim_tarihi > NEW.planlanan_teslim_tarihi
  AND NOT EXISTS (SELECT 1 FROM Gecikme_Kayitlari WHERE kiralama_id = NEW.kiralama_id)
BEGIN
    INSERT INTO Gecikme_Kayitlari (
        kiralama_id,
        geciken_gun_sayisi,
        gunluk_gecikme_ucreti,
        toplam_gecikme_tutari,
        odendi_mi,
        aciklama
    ) VALUES (
        NEW.kiralama_id,
        -- Geciken gün sayısı: gerçek teslim - planlanan teslim
        CAST(julianday(NEW.gercek_teslim_tarihi) - julianday(NEW.planlanan_teslim_tarihi) AS INTEGER),
        -- Günlük gecikme ücreti: günlük ücretin 1.5 katı (ceza)
        NEW.gunluk_ucret * 1.5,
        CAST(julianday(NEW.gercek_teslim_tarihi) - julianday(NEW.planlanan_teslim_tarihi) AS INTEGER)
            * (NEW.gunluk_ucret * 1.5),
        0,
        'Otomatik oluşturuldu: Araç geç teslim edildi.'
    );
END;

-- ============================================================
-- TRİGGER 20: Aynı kiralama için birden fazla gecikme kaydı engeli
-- (Gecikme_Kayitlari tablosundaki UNIQUE zaten bunu sağlar,
--  ancak daha açıklayıcı hata mesajı için trigger ekliyoruz)
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_gecikme_tekrar_engel
BEFORE INSERT ON Gecikme_Kayitlari
BEGIN
    SELECT CASE
        WHEN EXISTS (
            SELECT 1 FROM Gecikme_Kayitlari WHERE kiralama_id = NEW.kiralama_id
        )
        THEN RAISE(ABORT, 'HATA: Bu kiralama için zaten bir gecikme kaydı mevcut.')
    END;
END;

-- ============================================================
-- TRİGGER 21: Hasar kaydı açılınca araç durumu "Pasif" olur
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_hasar_acildi_pasif
AFTER INSERT ON Hasar_Kayitlari
WHEN NEW.hasar_durumu = 'Yeni'
BEGIN
    UPDATE Araclar
    SET durum = 'Pasif', updated_at = datetime('now','localtime')
    WHERE arac_id = NEW.arac_id;
END;

-- ============================================================
-- TRİGGER 22: Hasar servise alındığında araç durumu "Bakımda" olur
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_hasar_servise_alindi
AFTER INSERT ON Hasar_Servis_Sureci
BEGIN
    -- Hasar kaydını "Serviste" yap
    UPDATE Hasar_Kayitlari
    SET hasar_durumu = 'Serviste', updated_at = datetime('now','localtime')
    WHERE hasar_id = NEW.hasar_id;
    -- Aracı "Bakımda" yap
    UPDATE Araclar
    SET durum = 'Bakimda', updated_at = datetime('now','localtime')
    WHERE arac_id = (SELECT arac_id FROM Hasar_Kayitlari WHERE hasar_id = NEW.hasar_id);
END;

-- ============================================================
-- TRİGGER 23: Hasar servis süreci tamamlanınca araç "Kiralanabilir" olur
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_hasar_servis_tamamlandi
AFTER UPDATE ON Hasar_Servis_Sureci
WHEN NEW.surec_durumu = 'Bitti' AND OLD.surec_durumu != 'Bitti'
BEGIN
    -- Hasar kaydını "Onarildi" yap
    UPDATE Hasar_Kayitlari
    SET hasar_durumu = 'Onarildi', updated_at = datetime('now','localtime')
    WHERE hasar_id = NEW.hasar_id;
    -- Aracı "Kiralanabilir" yap
    UPDATE Araclar
    SET durum = 'Kiralanabilir', updated_at = datetime('now','localtime')
    WHERE arac_id = (SELECT arac_id FROM Hasar_Kayitlari WHERE hasar_id = NEW.hasar_id);
END;

-- ============================================================
-- TRİGGER 24: İade işleminde islem_yonu mutlaka "Iade Edildi" olmalı
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_iade_islem_yonu
BEFORE INSERT ON Odemeler
WHEN NEW.odeme_turu = 'Depozito' AND NEW.islem_yonu = 'Odeme Alindi'
BEGIN
    -- Bu kural: Eğer depozito iadesi yapılacaksa islem_yonu Iade Edildi olmalı.
    -- Burada depozito alındığında normal, iade edildiğinde kontrol yapıyoruz.
    -- Aşağıdaki kural: Herhangi bir iade işleminde islem_yonu Iade Edildi zorunlu
    SELECT 1; -- Depozito alınması normaldir, sadece iade senaryosunu kontrol et
END;

-- Gerçek kontrol: islem_yonu = Iade Edildi ise tutar negatif olamaz (zaten CHECK var)
-- Ek olarak: Iade işlemlerinde kiralama bitmiş olmalı (Trigger 25)
CREATE TRIGGER IF NOT EXISTS trg_depozito_iade_kontrol
BEFORE INSERT ON Odemeler
WHEN NEW.odeme_turu = 'Depozito' AND NEW.islem_yonu = 'Iade Edildi'
BEGIN
    SELECT CASE
        WHEN (SELECT kiralama_durumu FROM Kiralamalar WHERE kiralama_id = NEW.kiralama_id) != 'Bitti'
        THEN RAISE(ABORT, 'HATA: Kiralama tamamlanmadan depozito iadesi yapılamaz.')
    END;
END;

-- ============================================================
-- TRİGGER 26: Araç belgesi süresi dolmuşsa araç durumu "Pasif" olur
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_belge_suresi_doldu_pasif
AFTER UPDATE ON Arac_Belgeleri
WHEN NEW.durum = 'Gecersiz' AND OLD.durum != 'Gecersiz'
BEGIN
    UPDATE Araclar
    SET durum = 'Pasif', updated_at = datetime('now','localtime')
    WHERE arac_id = NEW.arac_id;
END;

-- ============================================================
-- TRİGGER 27: Süresi dolmuş belgeli araç kiralanamaz
-- ============================================================
CREATE TRIGGER IF NOT EXISTS trg_gecersiz_belge_kiralama_engel
BEFORE INSERT ON Kiralamalar
BEGIN
    SELECT CASE
        WHEN EXISTS (
            SELECT 1 FROM Arac_Belgeleri
            WHERE arac_id = NEW.arac_id
              AND durum = 'Gecersiz'
        )
        THEN RAISE(ABORT, 'HATA: Bu araçta geçersiz belge bulunduğu için kiralama yapılamaz.')
    END;
END;
