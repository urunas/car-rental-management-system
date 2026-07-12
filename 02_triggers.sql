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
