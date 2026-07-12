-- Car Rental SQLite Database Schema
-- Generated from sanitized arac_kiralama.db

PRAGMA foreign_keys = ON;

CREATE TABLE Ulkeler (
    ulke_id          INTEGER PRIMARY KEY AUTOINCREMENT,
    ulke_adi         TEXT    NOT NULL,
    ulke_kodu        TEXT    NOT NULL UNIQUE,  -- ISO 3166-1 alpha-2 (TR, DE, US...)
    latin_alfabesi_mi INTEGER NOT NULL DEFAULT 1 CHECK (latin_alfabesi_mi IN (0,1))
);
CREATE TABLE Musteriler (
    musteri_id       INTEGER PRIMARY KEY AUTOINCREMENT,
    ad               TEXT    NOT NULL,
    soyad            TEXT    NOT NULL,
    dogum_tarihi     TEXT    NOT NULL,          -- ISO 8601: YYYY-MM-DD
    tc_no            TEXT    UNIQUE,             -- Türk vatandaşı için
    pasaport_no      TEXT    UNIQUE,             -- Yabancı uyruklu için
    telefon          TEXT    NOT NULL,
    email            TEXT    NOT NULL,
    adres            TEXT,
    sehir            TEXT,
    aktif_mi         INTEGER NOT NULL DEFAULT 1 CHECK (aktif_mi IN (0,1)),
    kara_listede_mi  INTEGER NOT NULL DEFAULT 0 CHECK (kara_listede_mi IN (0,1)),
    kara_liste_nedeni TEXT,
    created_at       TEXT    NOT NULL DEFAULT (datetime('now','localtime')),
    updated_at       TEXT    NOT NULL DEFAULT (datetime('now','localtime')),
    -- En az TC no veya pasaport no girilmeli
    CHECK (tc_no IS NOT NULL OR pasaport_no IS NOT NULL)
);
CREATE TABLE Ehliyet_Siniflari (
    ehliyet_sinifi_id INTEGER PRIMARY KEY AUTOINCREMENT,
    sinif_kodu        TEXT    NOT NULL UNIQUE,  -- Örn: B, A2, C, D
    aciklama          TEXT
);
CREATE TABLE Musteri_Ehliyetleri (
    ehliyet_id              INTEGER PRIMARY KEY AUTOINCREMENT,
    musteri_id              INTEGER NOT NULL REFERENCES Musteriler(musteri_id) ON DELETE CASCADE,
    ehliyet_sinifi_id       INTEGER NOT NULL REFERENCES Ehliyet_Siniflari(ehliyet_sinifi_id),
    ehliyet_no              TEXT    NOT NULL UNIQUE,
    verilis_tarihi          TEXT    NOT NULL,
    gecerlilik_bitis_tarihi TEXT    NOT NULL,
    verildigi_ulke_id       INTEGER NOT NULL REFERENCES Ulkeler(ulke_id),
    turk_vatandasi_mi       INTEGER NOT NULL DEFAULT 1 CHECK (turk_vatandasi_mi IN (0,1)),
    turkiyeye_giris_tarihi  TEXT,               -- Yabancı için giriş tarihi
    belge_dosyasi_yolu      TEXT,               -- Ehliyetin tarama dosyası yolu
    ehliyet_durumu          TEXT    NOT NULL DEFAULT 'Gecerli'
                                CHECK (ehliyet_durumu IN ('Gecerli','Iptal','Suresi_Doldu')),
    created_at              TEXT    NOT NULL DEFAULT (datetime('now','localtime')),
    -- Bitiş tarihi veriliş tarihinden sonra olmalı
    CHECK (gecerlilik_bitis_tarihi > verilis_tarihi)
);
CREATE TABLE Arac_Modelleri (
    model_id                  INTEGER PRIMARY KEY AUTOINCREMENT,
    gereken_ehliyet_sinifi_id INTEGER NOT NULL REFERENCES Ehliyet_Siniflari(ehliyet_sinifi_id),
    marka                     TEXT    NOT NULL,
    model_adi                 TEXT    NOT NULL,
    model_yili                INTEGER NOT NULL,
    kasa_tipi                 TEXT,              -- Sedan, SUV, Hatchback, Minivan...
    koltuk_sayisi             INTEGER,
    bagaj_hacmi               INTEGER,           -- Litre cinsinden
    motor_hacmi               REAL,              -- cc (örn: 1600)
    sanziman_tipi             TEXT    NOT NULL CHECK (sanziman_tipi IN ('Manuel','Otomatik','Yari_Otomatik')),
    yakit_tipi                TEXT    NOT NULL CHECK (yakit_tipi IN ('Benzin','Dizel','LPG','Hibrit','Elektrik')),
    yakit_tuketimi            REAL,              -- 100 km'de litre
    cekis_tipi                TEXT    CHECK (cekis_tipi IN ('OnCekis','ArkaCekis','DortCekis'))
);
CREATE TABLE Araclar (
    arac_id            INTEGER PRIMARY KEY AUTOINCREMENT,
    model_id           INTEGER NOT NULL REFERENCES Arac_Modelleri(model_id),
    plaka              TEXT    NOT NULL UNIQUE,
    sasi_no            TEXT    NOT NULL UNIQUE,
    motor_no           TEXT    NOT NULL UNIQUE,
    renk               TEXT,
    mevcut_km          INTEGER NOT NULL DEFAULT 0,
    durum              TEXT    NOT NULL DEFAULT 'Kiralanabilir'
                           CHECK (durum IN ('Kiralanabilir','Kirada','Bakimda','Pasif')),
    kasko_bilgisi      TEXT,
    stepne_var_mi      INTEGER NOT NULL DEFAULT 1 CHECK (stepne_var_mi IN (0,1)),
    kis_lastigi_takili_mi INTEGER NOT NULL DEFAULT 0 CHECK (kis_lastigi_takili_mi IN (0,1)),
    teyp_pin_kodu      TEXT,
    segment            TEXT    NOT NULL DEFAULT 'Ekonomi'
                           CHECK (segment IN ('Ekonomi','Orta','Ust','Luks','SUV','Minivan','Ticari')),
    created_at         TEXT    NOT NULL DEFAULT (datetime('now','localtime')),
    updated_at         TEXT    NOT NULL DEFAULT (datetime('now','localtime'))
);
CREATE TABLE Arac_Belgeleri (
    belge_id        INTEGER PRIMARY KEY AUTOINCREMENT,
    arac_id         INTEGER NOT NULL REFERENCES Araclar(arac_id) ON DELETE CASCADE,
    belge_turu      TEXT    NOT NULL
                        CHECK (belge_turu IN ('Ruhsat','Trafik Sigortasi','Kasko','Muayene')),
    belge_no        TEXT,
    baslangic_tarihi TEXT,
    bitis_tarihi    TEXT,
    aciklama        TEXT,
    durum           TEXT    NOT NULL DEFAULT 'Gecerli'
                        CHECK (durum IN ('Gecerli','Yaklasiyor','Gecersiz'))
);
CREATE TABLE Personeller (
    personel_id           INTEGER PRIMARY KEY AUTOINCREMENT,
    tc_no                 TEXT    NOT NULL UNIQUE,
    ad                    TEXT    NOT NULL,
    soyad                 TEXT    NOT NULL,
    cinsiyet              TEXT    CHECK (cinsiyet IN ('E','K')),
    dogum_tarihi          TEXT    NOT NULL,
    kan_grubu             TEXT,
    ise_giris_tarihi      TEXT    NOT NULL,
    maas                  REAL    NOT NULL,
    iban_no               TEXT    NOT NULL UNIQUE,
    acil_durum_yakin_no   TEXT,
    sistem_yetkisi_var_mi INTEGER NOT NULL DEFAULT 0 CHECK (sistem_yetkisi_var_mi IN (0,1)),
    personel_durumu       TEXT    NOT NULL DEFAULT 'Aktif'
                              CHECK (personel_durumu IN ('Aktif','Izinli','Ayrildi'))
);
CREATE TABLE Kiralamalar (
    kiralama_id                    INTEGER PRIMARY KEY AUTOINCREMENT,
    arac_id                        INTEGER NOT NULL REFERENCES Araclar(arac_id),
    musteri_id                     INTEGER NOT NULL REFERENCES Musteriler(musteri_id),
    cikis_islemini_yapan_personel_id INTEGER NOT NULL REFERENCES Personeller(personel_id),
    teslim_alan_personel_id        INTEGER REFERENCES Personeller(personel_id),
    cikis_tarihi                   TEXT    NOT NULL,
    planlanan_teslim_tarihi        TEXT    NOT NULL,
    gercek_teslim_tarihi           TEXT,
    gunluk_ucret                   REAL    NOT NULL,
    haftalik_ucret                 REAL,
    aylik_ucret                    REAL,
    ek_sigorta_var_mi              INTEGER NOT NULL DEFAULT 0 CHECK (ek_sigorta_var_mi IN (0,1)),
    depozito_tutari                REAL    NOT NULL DEFAULT 0,
    kiralama_durumu                TEXT    NOT NULL DEFAULT 'Basladi'
                                       CHECK (kiralama_durumu IN ('Basladi','Bitti','Iptal')),
    created_at                     TEXT    NOT NULL DEFAULT (datetime('now','localtime')),
    updated_at                     TEXT    NOT NULL DEFAULT (datetime('now','localtime')),
    -- Planlanan teslim tarihi çıkış tarihinden sonra olmalı
    CHECK (planlanan_teslim_tarihi > cikis_tarihi),
    -- Gerçek teslim tarihi girilmişse çıkış tarihinden önce olamaz
    CHECK (gercek_teslim_tarihi IS NULL OR gercek_teslim_tarihi >= cikis_tarihi)
);
CREATE TABLE Kiralama_Ek_Suruculer (
    ek_surucu_id INTEGER PRIMARY KEY AUTOINCREMENT,
    kiralama_id  INTEGER NOT NULL REFERENCES Kiralamalar(kiralama_id) ON DELETE CASCADE,
    musteri_id   INTEGER NOT NULL REFERENCES Musteriler(musteri_id),
    ehliyet_id   INTEGER NOT NULL REFERENCES Musteri_Ehliyetleri(ehliyet_id),
    aktif_mi     INTEGER NOT NULL DEFAULT 1 CHECK (aktif_mi IN (0,1)),
    created_at   TEXT    NOT NULL DEFAULT (datetime('now','localtime'))
);
CREATE TABLE Kiralama_Kontrol (
    kontrol_id         INTEGER PRIMARY KEY AUTOINCREMENT,
    kiralama_id        INTEGER NOT NULL UNIQUE REFERENCES Kiralamalar(kiralama_id) ON DELETE CASCADE,
    cikis_km           INTEGER NOT NULL,
    teslim_km          INTEGER,
    cikis_yakit        INTEGER CHECK (cikis_yakit BETWEEN 0 AND 100),  -- Yüzde doluluk
    teslim_yakit       INTEGER CHECK (teslim_yakit BETWEEN 0 AND 100),
    cikis_hasar_notu   TEXT,
    teslim_hasar_notu  TEXT,
    cikis_temizlik     TEXT,
    teslim_temizlik    TEXT,
    gecis_ucretleri    REAL    DEFAULT 0,  -- HGS/OGS borcu
    trafik_cezalari    REAL    DEFAULT 0,
    kontrol_notu       TEXT,
    -- Teslim km'si çıkış km'sinden küçük olamaz (NULL ise henüz teslim edilmedi)
    CHECK (teslim_km IS NULL OR teslim_km >= cikis_km)
);
CREATE TABLE Odemeler (
    odeme_id       INTEGER PRIMARY KEY AUTOINCREMENT,
    kiralama_id    INTEGER NOT NULL REFERENCES Kiralamalar(kiralama_id),
    personel_id    INTEGER NOT NULL REFERENCES Personeller(personel_id),
    odeme_tarihi   TEXT    NOT NULL,
    tutar          REAL    NOT NULL CHECK (tutar > 0),  -- Negatif veya sıfır olamaz
    odeme_yontemi  TEXT    NOT NULL CHECK (odeme_yontemi IN ('Nakit','Kredi Karti','EFT')),
    odeme_turu     TEXT    NOT NULL CHECK (odeme_turu IN ('Kira','Depozito','Ceza','Gecikme','Hasar Bedeli')),
    islem_yonu     TEXT    NOT NULL CHECK (islem_yonu IN ('Odeme Alindi','Iade Edildi')),
    aciklama       TEXT,
    created_at     TEXT    NOT NULL DEFAULT (datetime('now','localtime'))
);
CREATE TABLE Bakim_Kayitlari (
    bakim_id              INTEGER PRIMARY KEY AUTOINCREMENT,
    arac_id               INTEGER NOT NULL REFERENCES Araclar(arac_id),
    bakim_tipi            TEXT    NOT NULL
                              CHECK (bakim_tipi IN ('Periyodik','Ariza','Lastik Degisimi')),
    bakim_baslangic_tarihi TEXT   NOT NULL,
    bakim_bitis_tarihi    TEXT,
    aciklama              TEXT,
    maliyet               REAL    DEFAULT 0 CHECK (maliyet >= 0),  -- Negatif maliyet olamaz
    servis_adi            TEXT,
    sonraki_bakim_tarihi  TEXT,
    sonraki_bakim_km      INTEGER,
    bakim_durumu          TEXT    NOT NULL DEFAULT 'Planlandi'
                              CHECK (bakim_durumu IN ('Planlandi','Devam Ediyor','Tamamlandi')),
    created_at            TEXT    NOT NULL DEFAULT (datetime('now','localtime')),
    -- Bitiş tarihi girilmişse başlangıçtan sonra olmalı
    CHECK (bakim_bitis_tarihi IS NULL OR bakim_bitis_tarihi >= bakim_baslangic_tarihi)
);
CREATE TABLE Hasar_Kayitlari (
    hasar_id          INTEGER PRIMARY KEY AUTOINCREMENT,
    arac_id           INTEGER NOT NULL REFERENCES Araclar(arac_id),
    kiralama_id       INTEGER REFERENCES Kiralamalar(kiralama_id),  -- NULL: kiralama dışı hasar
    hasar_tarihi      TEXT    NOT NULL,
    hasar_aciklamasi  TEXT,
    hasar_boyutu      TEXT    NOT NULL CHECK (hasar_boyutu IN ('Hafif','Orta','Agir')),
    polis_tutanagi_var_mi INTEGER NOT NULL DEFAULT 0 CHECK (polis_tutanagi_var_mi IN (0,1)),
    alkol_raporu_var_mi   INTEGER NOT NULL DEFAULT 0 CHECK (alkol_raporu_var_mi IN (0,1)),
    hasar_durumu      TEXT    NOT NULL DEFAULT 'Yeni'
                          CHECK (hasar_durumu IN ('Yeni','Serviste','Onarildi')),
    created_at        TEXT    NOT NULL DEFAULT (datetime('now','localtime')),
    updated_at        TEXT    NOT NULL DEFAULT (datetime('now','localtime'))
);
CREATE TABLE Hasar_Servis_Sureci (
    servis_surec_id   INTEGER PRIMARY KEY AUTOINCREMENT,
    hasar_id          INTEGER NOT NULL REFERENCES Hasar_Kayitlari(hasar_id),
    servis_adi        TEXT    NOT NULL,
    masraf            REAL    DEFAULT 0 CHECK (masraf >= 0),    -- Negatif olamaz
    kusur_orani       REAL    DEFAULT 0 CHECK (kusur_orani BETWEEN 0 AND 100),
    kasko_karsiladi_mi INTEGER NOT NULL DEFAULT 0 CHECK (kasko_karsiladi_mi IN (0,1)),
    surec_durumu      TEXT    NOT NULL DEFAULT 'Bekliyor'
                          CHECK (surec_durumu IN ('Bekliyor','Onarimda','Bitti'))
);
CREATE TABLE Gecikme_Kayitlari (
    gecikme_id              INTEGER PRIMARY KEY AUTOINCREMENT,
    kiralama_id             INTEGER NOT NULL UNIQUE REFERENCES Kiralamalar(kiralama_id),
    geciken_gun_sayisi      INTEGER NOT NULL,
    gunluk_gecikme_ucreti   REAL    NOT NULL,
    toplam_gecikme_tutari   REAL    NOT NULL,
    odendi_mi               INTEGER NOT NULL DEFAULT 0 CHECK (odendi_mi IN (0,1)),
    aciklama                TEXT,
    created_at              TEXT    NOT NULL DEFAULT (datetime('now','localtime'))
);
CREATE TRIGGER trg_bakim_baslangic
AFTER INSERT ON Bakim_Kayitlari
BEGIN
    UPDATE Araclar
    SET durum = 'Bakimda', updated_at = datetime('now','localtime')
    WHERE arac_id = NEW.arac_id
      AND NEW.bakim_durumu IN ('Planlandi', 'Devam Ediyor');
END;
CREATE TRIGGER trg_bakim_tamamlandi
AFTER UPDATE ON Bakim_Kayitlari
WHEN NEW.bakim_durumu = 'Tamamlandi' AND OLD.bakim_durumu != 'Tamamlandi'
BEGIN
    UPDATE Araclar
    SET durum = 'Kiralanabilir', updated_at = datetime('now','localtime')
    WHERE arac_id = NEW.arac_id;
END;
CREATE TRIGGER trg_kiralama_bakimda_engel
BEFORE INSERT ON Kiralamalar
BEGIN
    SELECT CASE
        WHEN (SELECT durum FROM Araclar WHERE arac_id = NEW.arac_id) = 'Bakimda'
        THEN RAISE(ABORT, 'HATA: Bu araç bakımda olduğu için kiralanamaz.')
    END;
END;
CREATE TRIGGER trg_kiralama_kirada_engel
BEFORE INSERT ON Kiralamalar
BEGIN
    SELECT CASE
        WHEN (SELECT durum FROM Araclar WHERE arac_id = NEW.arac_id) = 'Kirada'
        THEN RAISE(ABORT, 'HATA: Bu araç zaten kirada olduğu için kiralanamaz.')
    END;
END;
CREATE TRIGGER trg_kiralama_tarih_cakisma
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
CREATE TRIGGER trg_kiralama_basladi_arac
AFTER INSERT ON Kiralamalar
WHEN NEW.kiralama_durumu = 'Basladi'
BEGIN
    UPDATE Araclar
    SET durum = 'Kirada', updated_at = datetime('now','localtime')
    WHERE arac_id = NEW.arac_id;
END;
CREATE TRIGGER trg_kiralama_aktif_arac
AFTER UPDATE ON Kiralamalar
WHEN NEW.kiralama_durumu = 'Basladi' AND OLD.kiralama_durumu != 'Basladi'
BEGIN
    UPDATE Araclar
    SET durum = 'Kirada', updated_at = datetime('now','localtime')
    WHERE arac_id = NEW.arac_id;
END;
CREATE TRIGGER trg_kiralama_bitti_arac
AFTER UPDATE ON Kiralamalar
WHEN NEW.kiralama_durumu = 'Bitti' AND OLD.kiralama_durumu != 'Bitti'
BEGIN
    UPDATE Araclar
    SET durum = 'Kiralanabilir', updated_at = datetime('now','localtime')
    WHERE arac_id = NEW.arac_id;
END;
CREATE TRIGGER trg_kara_liste_engel
BEFORE INSERT ON Kiralamalar
BEGIN
    SELECT CASE
        WHEN (SELECT kara_listede_mi FROM Musteriler WHERE musteri_id = NEW.musteri_id) = 1
        THEN RAISE(ABORT, 'HATA: Bu müşteri kara listede olduğu için kiralama yapılamaz.')
    END;
END;
CREATE TRIGGER trg_pasif_musteri_engel
BEFORE INSERT ON Kiralamalar
BEGIN
    SELECT CASE
        WHEN (SELECT aktif_mi FROM Musteriler WHERE musteri_id = NEW.musteri_id) = 0
        THEN RAISE(ABORT, 'HATA: Pasif müşteri kiralama yapamaz.')
    END;
END;
CREATE TRIGGER trg_suresi_dolmus_ehliyet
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
CREATE TRIGGER trg_ehliyet_sinifi_kontrol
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
CREATE TRIGGER trg_acemi_surucu_engel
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
CREATE TRIGGER trg_ek_surucu_ehliyet_gecersiz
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
CREATE TRIGGER trg_ek_surucu_ehliyet_sinifi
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
CREATE TRIGGER trg_ek_surucu_tekrar_engel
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
CREATE TRIGGER trg_ek_surucu_ana_musteri_engel
BEFORE INSERT ON Kiralama_Ek_Suruculer
BEGIN
    SELECT CASE
        WHEN (
            SELECT musteri_id FROM Kiralamalar WHERE kiralama_id = NEW.kiralama_id
        ) = NEW.musteri_id
        THEN RAISE(ABORT, 'HATA: Ana kiracı kendi kiralamasına ek sürücü olarak eklenemez.')
    END;
END;
CREATE TRIGGER trg_teslim_km_guncelle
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
CREATE TRIGGER trg_gecikme_olustur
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
CREATE TRIGGER trg_gecikme_tekrar_engel
BEFORE INSERT ON Gecikme_Kayitlari
BEGIN
    SELECT CASE
        WHEN EXISTS (
            SELECT 1 FROM Gecikme_Kayitlari WHERE kiralama_id = NEW.kiralama_id
        )
        THEN RAISE(ABORT, 'HATA: Bu kiralama için zaten bir gecikme kaydı mevcut.')
    END;
END;
CREATE TRIGGER trg_hasar_acildi_pasif
AFTER INSERT ON Hasar_Kayitlari
WHEN NEW.hasar_durumu = 'Yeni'
BEGIN
    UPDATE Araclar
    SET durum = 'Pasif', updated_at = datetime('now','localtime')
    WHERE arac_id = NEW.arac_id;
END;
CREATE TRIGGER trg_hasar_servise_alindi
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
CREATE TRIGGER trg_hasar_servis_tamamlandi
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
CREATE TRIGGER trg_iade_islem_yonu
BEFORE INSERT ON Odemeler
WHEN NEW.odeme_turu = 'Depozito' AND NEW.islem_yonu = 'Odeme Alindi'
BEGIN
    -- Bu kural: Eğer depozito iadesi yapılacaksa islem_yonu Iade Edildi olmalı.
    -- Burada depozito alındığında normal, iade edildiğinde kontrol yapıyoruz.
    -- Aşağıdaki kural: Herhangi bir iade işleminde islem_yonu Iade Edildi zorunlu
    SELECT 1; -- Depozito alınması normaldir, sadece iade senaryosunu kontrol et
END;
CREATE TRIGGER trg_depozito_iade_kontrol
BEFORE INSERT ON Odemeler
WHEN NEW.odeme_turu = 'Depozito' AND NEW.islem_yonu = 'Iade Edildi'
BEGIN
    SELECT CASE
        WHEN (SELECT kiralama_durumu FROM Kiralamalar WHERE kiralama_id = NEW.kiralama_id) != 'Bitti'
        THEN RAISE(ABORT, 'HATA: Kiralama tamamlanmadan depozito iadesi yapılamaz.')
    END;
END;
CREATE TRIGGER trg_belge_suresi_doldu_pasif
AFTER UPDATE ON Arac_Belgeleri
WHEN NEW.durum = 'Gecersiz' AND OLD.durum != 'Gecersiz'
BEGIN
    UPDATE Araclar
    SET durum = 'Pasif', updated_at = datetime('now','localtime')
    WHERE arac_id = NEW.arac_id;
END;
CREATE TRIGGER trg_gecersiz_belge_kiralama_engel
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
CREATE VIEW v_yaklasan_bakim_muayene AS
SELECT
    a.arac_id,
    a.plaka,
    am.marka || ' ' || am.model_adi AS arac_adi,
    ab.belge_turu AS konu,
    ab.bitis_tarihi AS son_gecerlilik,
    CAST(julianday(ab.bitis_tarihi) - julianday('now') AS INTEGER) AS kalan_gun,
    ab.durum
FROM Arac_Belgeleri ab
JOIN Araclar a ON a.arac_id = ab.arac_id
JOIN Arac_Modelleri am ON am.model_id = a.model_id
WHERE ab.bitis_tarihi BETWEEN date('now') AND date('now', '+10 days')
  AND ab.durum != 'Gecersiz'

UNION ALL

-- Bakım tarihleri de dahil et
SELECT
    a.arac_id,
    a.plaka,
    am.marka || ' ' || am.model_adi AS arac_adi,
    'Periyodik Bakim' AS konu,
    bk.sonraki_bakim_tarihi AS son_gecerlilik,
    CAST(julianday(bk.sonraki_bakim_tarihi) - julianday('now') AS INTEGER) AS kalan_gun,
    'Yaklasiyor' AS durum
FROM Bakim_Kayitlari bk
JOIN Araclar a ON a.arac_id = bk.arac_id
JOIN Arac_Modelleri am ON am.model_id = a.model_id
WHERE bk.sonraki_bakim_tarihi BETWEEN date('now') AND date('now', '+10 days')
  AND bk.bakim_durumu = 'Tamamlandi'

ORDER BY kalan_gun ASC
/* v_yaklasan_bakim_muayene(arac_id,plaka,arac_adi,konu,son_gecerlilik,kalan_gun,durum) */;
CREATE VIEW v_kiradaki_araclar AS
SELECT
    a.arac_id,
    a.plaka,
    am.marka,
    am.model_adi,
    m.ad || ' ' || m.soyad AS musteri_adi,
    m.telefon AS musteri_telefon,
    k.cikis_tarihi,
    k.planlanan_teslim_tarihi,
    CAST(julianday(k.planlanan_teslim_tarihi) - julianday('now') AS INTEGER) AS kalan_gun,
    k.gunluk_ucret,
    k.kiralama_id
FROM Kiralamalar k
JOIN Araclar a ON a.arac_id = k.arac_id
JOIN Arac_Modelleri am ON am.model_id = a.model_id
JOIN Musteriler m ON m.musteri_id = k.musteri_id
WHERE k.kiralama_durumu = 'Basladi'
ORDER BY k.planlanan_teslim_tarihi ASC
/* v_kiradaki_araclar(arac_id,plaka,marka,model_adi,musteri_adi,musteri_telefon,cikis_tarihi,planlanan_teslim_tarihi,kalan_gun,gunluk_ucret,kiralama_id) */;
CREATE VIEW v_kiralanabilir_araclar AS
SELECT
    a.arac_id,
    a.plaka,
    am.marka,
    am.model_adi,
    am.model_yili,
    am.kasa_tipi,
    am.sanziman_tipi,
    am.yakit_tipi,
    a.renk,
    a.mevcut_km,
    a.segment,
    es.sinif_kodu AS gereken_ehliyet
FROM Araclar a
JOIN Arac_Modelleri am ON am.model_id = a.model_id
JOIN Ehliyet_Siniflari es ON es.ehliyet_sinifi_id = am.gereken_ehliyet_sinifi_id
WHERE a.durum = 'Kiralanabilir'
ORDER BY a.segment, am.marka
/* v_kiralanabilir_araclar(arac_id,plaka,marka,model_adi,model_yili,kasa_tipi,sanziman_tipi,yakit_tipi,renk,mevcut_km,segment,gereken_ehliyet) */;
CREATE VIEW v_bakimdaki_araclar AS
SELECT
    a.arac_id,
    a.plaka,
    am.marka || ' ' || am.model_adi AS arac_adi,
    bk.bakim_tipi,
    bk.servis_adi,
    bk.bakim_baslangic_tarihi,
    bk.bakim_bitis_tarihi AS tahmini_bitis,
    bk.aciklama,
    bk.maliyet,
    bk.bakim_durumu
FROM Bakim_Kayitlari bk
JOIN Araclar a ON a.arac_id = bk.arac_id
JOIN Arac_Modelleri am ON am.model_id = a.model_id
WHERE bk.bakim_durumu IN ('Planlandi', 'Devam Ediyor')
ORDER BY bk.bakim_baslangic_tarihi
/* v_bakimdaki_araclar(arac_id,plaka,arac_adi,bakim_tipi,servis_adi,bakim_baslangic_tarihi,tahmini_bitis,aciklama,maliyet,bakim_durumu) */;
CREATE VIEW v_gecikmeli_teslimler AS
SELECT
    k.kiralama_id,
    a.plaka,
    am.marka || ' ' || am.model_adi AS arac_adi,
    m.ad || ' ' || m.soyad AS musteri_adi,
    k.planlanan_teslim_tarihi,
    k.gercek_teslim_tarihi,
    CAST(julianday(k.gercek_teslim_tarihi) - julianday(k.planlanan_teslim_tarihi) AS INTEGER) AS geciken_gun,
    gk.toplam_gecikme_tutari,
    gk.odendi_mi
FROM Kiralamalar k
JOIN Araclar a ON a.arac_id = k.arac_id
JOIN Arac_Modelleri am ON am.model_id = a.model_id
JOIN Musteriler m ON m.musteri_id = k.musteri_id
LEFT JOIN Gecikme_Kayitlari gk ON gk.kiralama_id = k.kiralama_id
WHERE k.gercek_teslim_tarihi > k.planlanan_teslim_tarihi
ORDER BY geciken_gun DESC
/* v_gecikmeli_teslimler(kiralama_id,plaka,arac_adi,musteri_adi,planlanan_teslim_tarihi,gercek_teslim_tarihi,geciken_gun,toplam_gecikme_tutari,odendi_mi) */;
CREATE VIEW v_odeme_ozeti AS
SELECT
    k.kiralama_id,
    a.plaka,
    m.ad || ' ' || m.soyad AS musteri_adi,
    k.cikis_tarihi,
    k.gercek_teslim_tarihi,
    k.kiralama_durumu,
    -- Toplam tahsilat (ödeme alınan)
    COALESCE(SUM(CASE WHEN o.islem_yonu = 'Odeme Alindi' THEN o.tutar ELSE 0 END), 0) AS toplam_tahsilat,
    -- Toplam iade
    COALESCE(SUM(CASE WHEN o.islem_yonu = 'Iade Edildi' THEN o.tutar ELSE 0 END), 0) AS toplam_iade,
    -- Depozito
    COALESCE(SUM(CASE WHEN o.odeme_turu = 'Depozito' AND o.islem_yonu = 'Odeme Alindi' THEN o.tutar ELSE 0 END), 0) AS depozito,
    -- Gecikme ödemeleri
    COALESCE(SUM(CASE WHEN o.odeme_turu = 'Gecikme' THEN o.tutar ELSE 0 END), 0) AS gecikme_tutari,
    -- Net bakiye
    COALESCE(SUM(CASE WHEN o.islem_yonu = 'Odeme Alindi' THEN o.tutar ELSE -o.tutar END), 0) AS net_bakiye
FROM Kiralamalar k
JOIN Araclar a ON a.arac_id = k.arac_id
JOIN Musteriler m ON m.musteri_id = k.musteri_id
LEFT JOIN Odemeler o ON o.kiralama_id = k.kiralama_id
GROUP BY k.kiralama_id
/* v_odeme_ozeti(kiralama_id,plaka,musteri_adi,cikis_tarihi,gercek_teslim_tarihi,kiralama_durumu,toplam_tahsilat,toplam_iade,depozito,gecikme_tutari,net_bakiye) */;
CREATE VIEW v_musteri_kiralama_gecmisi AS
SELECT
    m.musteri_id,
    m.ad || ' ' || m.soyad AS musteri_adi,
    m.telefon,
    k.kiralama_id,
    a.plaka,
    am.marka || ' ' || am.model_adi AS arac_adi,
    k.cikis_tarihi,
    k.gercek_teslim_tarihi,
    k.kiralama_durumu,
    k.gunluk_ucret,
    k.depozito_tutari
FROM Musteriler m
JOIN Kiralamalar k ON k.musteri_id = m.musteri_id
JOIN Araclar a ON a.arac_id = k.arac_id
JOIN Arac_Modelleri am ON am.model_id = a.model_id
ORDER BY m.musteri_id, k.cikis_tarihi DESC
/* v_musteri_kiralama_gecmisi(musteri_id,musteri_adi,telefon,kiralama_id,plaka,arac_adi,cikis_tarihi,gercek_teslim_tarihi,kiralama_durumu,gunluk_ucret,depozito_tutari) */;
CREATE VIEW v_arac_kiralama_gecmisi AS
SELECT
    a.arac_id,
    a.plaka,
    am.marka || ' ' || am.model_adi AS arac_adi,
    k.kiralama_id,
    m.ad || ' ' || m.soyad AS musteri_adi,
    k.cikis_tarihi,
    k.planlanan_teslim_tarihi,
    k.gercek_teslim_tarihi,
    k.kiralama_durumu,
    k.gunluk_ucret
FROM Araclar a
JOIN Arac_Modelleri am ON am.model_id = a.model_id
JOIN Kiralamalar k ON k.arac_id = a.arac_id
JOIN Musteriler m ON m.musteri_id = k.musteri_id
ORDER BY a.arac_id, k.cikis_tarihi DESC
/* v_arac_kiralama_gecmisi(arac_id,plaka,arac_adi,kiralama_id,musteri_adi,cikis_tarihi,planlanan_teslim_tarihi,gercek_teslim_tarihi,kiralama_durumu,gunluk_ucret) */;
CREATE VIEW v_arac_hasar_gecmisi AS
SELECT
    a.arac_id,
    a.plaka,
    am.marka || ' ' || am.model_adi AS arac_adi,
    hk.hasar_id,
    hk.hasar_tarihi,
    hk.hasar_aciklamasi,
    hk.hasar_boyutu,
    hk.hasar_durumu,
    hk.polis_tutanagi_var_mi,
    hss.servis_adi,
    hss.masraf AS servis_masrafi,
    hss.surec_durumu
FROM Hasar_Kayitlari hk
JOIN Araclar a ON a.arac_id = hk.arac_id
JOIN Arac_Modelleri am ON am.model_id = a.model_id
LEFT JOIN Hasar_Servis_Sureci hss ON hss.hasar_id = hk.hasar_id
ORDER BY a.arac_id, hk.hasar_tarihi DESC
/* v_arac_hasar_gecmisi(arac_id,plaka,arac_adi,hasar_id,hasar_tarihi,hasar_aciklamasi,hasar_boyutu,hasar_durumu,polis_tutanagi_var_mi,servis_adi,servis_masrafi,surec_durumu) */;
CREATE VIEW v_hasar_maliyet_raporu AS
SELECT
    a.arac_id,
    a.plaka,
    am.marka || ' ' || am.model_adi AS arac_adi,
    COUNT(DISTINCT hk.hasar_id) AS toplam_hasar_sayisi,
    COALESCE(SUM(hss.masraf), 0) AS toplam_servis_masrafi,
    COALESCE(SUM(CASE WHEN hss.kasko_karsiladi_mi = 1 THEN hss.masraf ELSE 0 END), 0) AS kasko_karsilayan,
    COALESCE(SUM(CASE WHEN hss.kasko_karsiladi_mi = 0 THEN hss.masraf ELSE 0 END), 0) AS cep_masrafi
FROM Araclar a
JOIN Arac_Modelleri am ON am.model_id = a.model_id
LEFT JOIN Hasar_Kayitlari hk ON hk.arac_id = a.arac_id
LEFT JOIN Hasar_Servis_Sureci hss ON hss.hasar_id = hk.hasar_id
GROUP BY a.arac_id
ORDER BY toplam_servis_masrafi DESC
/* v_hasar_maliyet_raporu(arac_id,plaka,arac_adi,toplam_hasar_sayisi,toplam_servis_masrafi,kasko_karsilayan,cep_masrafi) */;
CREATE VIEW v_ehliyet_yaklasan AS
SELECT
    m.musteri_id,
    m.ad || ' ' || m.soyad AS musteri_adi,
    m.telefon,
    m.email,
    me.ehliyet_no,
    me.gecerlilik_bitis_tarihi,
    CAST(julianday(me.gecerlilik_bitis_tarihi) - julianday('now') AS INTEGER) AS kalan_gun,
    es.sinif_kodu AS ehliyet_sinifi
FROM Musteri_Ehliyetleri me
JOIN Musteriler m ON m.musteri_id = me.musteri_id
JOIN Ehliyet_Siniflari es ON es.ehliyet_sinifi_id = me.ehliyet_sinifi_id
WHERE me.gecerlilik_bitis_tarihi BETWEEN date('now') AND date('now', '+30 days')
  AND me.ehliyet_durumu = 'Gecerli'
ORDER BY me.gecerlilik_bitis_tarihi ASC
/* v_ehliyet_yaklasan(musteri_id,musteri_adi,telefon,email,ehliyet_no,gecerlilik_bitis_tarihi,kalan_gun,ehliyet_sinifi) */;
CREATE VIEW v_ehliyet_gecersiz AS
SELECT
    m.musteri_id,
    m.ad || ' ' || m.soyad AS musteri_adi,
    m.telefon,
    me.ehliyet_no,
    me.gecerlilik_bitis_tarihi,
    me.ehliyet_durumu,
    es.sinif_kodu AS ehliyet_sinifi
FROM Musteri_Ehliyetleri me
JOIN Musteriler m ON m.musteri_id = me.musteri_id
JOIN Ehliyet_Siniflari es ON es.ehliyet_sinifi_id = me.ehliyet_sinifi_id
WHERE me.ehliyet_durumu != 'Gecerli'
   OR me.gecerlilik_bitis_tarihi < date('now')
ORDER BY m.soyad
/* v_ehliyet_gecersiz(musteri_id,musteri_adi,telefon,ehliyet_no,gecerlilik_bitis_tarihi,ehliyet_durumu,ehliyet_sinifi) */;
CREATE VIEW v_kara_liste AS
SELECT
    m.musteri_id,
    m.ad || ' ' || m.soyad AS musteri_adi,
    m.telefon,
    m.email,
    m.kara_liste_nedeni,
    m.updated_at AS kara_listeye_alinma_tarihi
FROM Musteriler m
WHERE m.kara_listede_mi = 1
ORDER BY m.soyad
/* v_kara_liste(musteri_id,musteri_adi,telefon,email,kara_liste_nedeni,kara_listeye_alinma_tarihi) */;
CREATE VIEW v_ek_surucu_kiralamalar AS
SELECT
    k.kiralama_id,
    a.plaka,
    am.marka || ' ' || am.model_adi AS arac_adi,
    -- Ana müşteri
    m_ana.ad || ' ' || m_ana.soyad AS ana_musteri,
    -- Ek sürücü
    m_ek.ad || ' ' || m_ek.soyad AS ek_surucu,
    es_sinif.sinif_kodu AS ek_surucu_ehliyet_sinifi,
    kes.aktif_mi AS ek_surucu_aktif,
    k.cikis_tarihi,
    k.planlanan_teslim_tarihi
FROM Kiralama_Ek_Suruculer kes
JOIN Kiralamalar k ON k.kiralama_id = kes.kiralama_id
JOIN Araclar a ON a.arac_id = k.arac_id
JOIN Arac_Modelleri am ON am.model_id = a.model_id
JOIN Musteriler m_ana ON m_ana.musteri_id = k.musteri_id
JOIN Musteriler m_ek ON m_ek.musteri_id = kes.musteri_id
JOIN Musteri_Ehliyetleri me ON me.ehliyet_id = kes.ehliyet_id
JOIN Ehliyet_Siniflari es_sinif ON es_sinif.ehliyet_sinifi_id = me.ehliyet_sinifi_id
ORDER BY k.kiralama_id
/* v_ek_surucu_kiralamalar(kiralama_id,plaka,arac_adi,ana_musteri,ek_surucu,ek_surucu_ehliyet_sinifi,ek_surucu_aktif,cikis_tarihi,planlanan_teslim_tarihi) */;
CREATE VIEW v_personel_islem_ozeti AS
SELECT
    p.personel_id,
    p.ad || ' ' || p.soyad AS personel_adi,
    p.personel_durumu,
    COUNT(DISTINCT k_cikis.kiralama_id) AS teslim_ettigi_arac_sayisi,
    COUNT(DISTINCT k_teslim.kiralama_id) AS teslim_aldigi_arac_sayisi,
    COUNT(DISTINCT o.odeme_id) AS aldigi_odeme_sayisi,
    COALESCE(SUM(CASE WHEN o.islem_yonu = 'Odeme Alindi' THEN o.tutar ELSE 0 END), 0) AS toplam_tahsilat
FROM Personeller p
LEFT JOIN Kiralamalar k_cikis ON k_cikis.cikis_islemini_yapan_personel_id = p.personel_id
LEFT JOIN Kiralamalar k_teslim ON k_teslim.teslim_alan_personel_id = p.personel_id
LEFT JOIN Odemeler o ON o.personel_id = p.personel_id
GROUP BY p.personel_id
ORDER BY toplam_tahsilat DESC
/* v_personel_islem_ozeti(personel_id,personel_adi,personel_durumu,teslim_ettigi_arac_sayisi,teslim_aldigi_arac_sayisi,aldigi_odeme_sayisi,toplam_tahsilat) */;
CREATE VIEW v_en_cok_kiralanan_araclar AS
SELECT
    a.arac_id,
    a.plaka,
    am.marka || ' ' || am.model_adi AS arac_adi,
    am.kasa_tipi,
    a.segment,
    COUNT(k.kiralama_id) AS kiralama_sayisi,
    COALESCE(SUM(
        CASE WHEN k.gercek_teslim_tarihi IS NOT NULL
        THEN CAST(julianday(k.gercek_teslim_tarihi) - julianday(k.cikis_tarihi) AS INTEGER)
        ELSE CAST(julianday(k.planlanan_teslim_tarihi) - julianday(k.cikis_tarihi) AS INTEGER)
        END
    ), 0) AS toplam_kiralama_gunu
FROM Araclar a
JOIN Arac_Modelleri am ON am.model_id = a.model_id
LEFT JOIN Kiralamalar k ON k.arac_id = a.arac_id
GROUP BY a.arac_id
ORDER BY kiralama_sayisi DESC
/* v_en_cok_kiralanan_araclar(arac_id,plaka,arac_adi,kasa_tipi,segment,kiralama_sayisi,toplam_kiralama_gunu) */;
CREATE VIEW v_en_cok_kiralayan_musteriler AS
SELECT
    m.musteri_id,
    m.ad || ' ' || m.soyad AS musteri_adi,
    m.telefon,
    m.sehir,
    COUNT(k.kiralama_id) AS toplam_kiralama,
    COUNT(CASE WHEN k.kiralama_durumu = 'Bitti' THEN 1 END) AS tamamlanan_kiralama,
    COALESCE(SUM(o.tutar), 0) AS toplam_harcama
FROM Musteriler m
LEFT JOIN Kiralamalar k ON k.musteri_id = m.musteri_id
LEFT JOIN Odemeler o ON o.kiralama_id = k.kiralama_id AND o.islem_yonu = 'Odeme Alindi'
GROUP BY m.musteri_id
ORDER BY toplam_kiralama DESC
/* v_en_cok_kiralayan_musteriler(musteri_id,musteri_adi,telefon,sehir,toplam_kiralama,tamamlanan_kiralama,toplam_harcama) */;
CREATE VIEW v_arac_belge_durumu AS
SELECT
    a.arac_id,
    a.plaka,
    am.marka || ' ' || am.model_adi AS arac_adi,
    ab.belge_turu,
    ab.belge_no,
    ab.baslangic_tarihi,
    ab.bitis_tarihi,
    ab.durum,
    CAST(julianday(ab.bitis_tarihi) - julianday('now') AS INTEGER) AS kalan_gun
FROM Arac_Belgeleri ab
JOIN Araclar a ON a.arac_id = ab.arac_id
JOIN Arac_Modelleri am ON am.model_id = a.model_id
ORDER BY a.arac_id, ab.belge_turu
/* v_arac_belge_durumu(arac_id,plaka,arac_adi,belge_turu,belge_no,baslangic_tarihi,bitis_tarihi,durum,kalan_gun) */;
CREATE VIEW v_pasif_araclar AS
SELECT
    a.arac_id,
    a.plaka,
    am.marka || ' ' || am.model_adi AS arac_adi,
    a.durum,
    a.segment,
    a.updated_at AS son_guncelleme
FROM Araclar a
JOIN Arac_Modelleri am ON am.model_id = a.model_id
WHERE a.durum IN ('Pasif', 'Bakimda', 'Kirada')
ORDER BY a.durum, a.plaka
/* v_pasif_araclar(arac_id,plaka,arac_adi,durum,segment,son_guncelleme) */;
CREATE VIEW v_gecikme_ucretleri AS
SELECT
    gk.gecikme_id,
    k.kiralama_id,
    a.plaka,
    am.marka || ' ' || am.model_adi AS arac_adi,
    m.ad || ' ' || m.soyad AS musteri_adi,
    m.telefon,
    k.planlanan_teslim_tarihi,
    k.gercek_teslim_tarihi,
    gk.geciken_gun_sayisi,
    gk.gunluk_gecikme_ucreti,
    gk.toplam_gecikme_tutari,
    gk.odendi_mi,
    gk.aciklama
FROM Gecikme_Kayitlari gk
JOIN Kiralamalar k ON k.kiralama_id = gk.kiralama_id
JOIN Araclar a ON a.arac_id = k.arac_id
JOIN Arac_Modelleri am ON am.model_id = a.model_id
JOIN Musteriler m ON m.musteri_id = k.musteri_id
ORDER BY gk.odendi_mi ASC, gk.toplam_gecikme_tutari DESC
/* v_gecikme_ucretleri(gecikme_id,kiralama_id,plaka,arac_adi,musteri_adi,telefon,planlanan_teslim_tarihi,gercek_teslim_tarihi,geciken_gun_sayisi,gunluk_gecikme_ucreti,toplam_gecikme_tutari,odendi_mi,aciklama) */;
CREATE TABLE Segment_Fiyatlari (
    segment          TEXT PRIMARY KEY,
    baz_gunluk_fiyat REAL NOT NULL,  -- Temel günlük fiyat (TL)
    haftalik_carpan  REAL NOT NULL DEFAULT 0.85,  -- Haftalık indirim çarpanı
    aylik_carpan     REAL NOT NULL DEFAULT 0.70,  -- Aylık indirim çarpanı
    otomatik_carpan  REAL NOT NULL DEFAULT 1.10   -- Otomatik vites ek ücreti çarpanı
);
CREATE TABLE Protokol_Indirimleri (
    protokol_id   INTEGER PRIMARY KEY AUTOINCREMENT,
    kurum_adi     TEXT    NOT NULL,
    unvan         TEXT    NOT NULL,
    ozel_ad       TEXT,                    -- Belirli bir kişi için (NULL=herkese)
    indirim_orani REAL    NOT NULL,        -- 0.10 = %10 indirim
    aciklama      TEXT
);
CREATE TABLE Fiyat_Hesap_Giris (
    id             INTEGER PRIMARY KEY CHECK (id = 1),  -- Tek satır
    arac_id        INTEGER NOT NULL,
    gun_sayisi     INTEGER NOT NULL CHECK (gun_sayisi > 0),
    kurum_adi      TEXT    DEFAULT NULL,   -- Protokol kontrolü için
    unvan          TEXT    DEFAULT NULL,
    musteri_adi    TEXT    DEFAULT NULL    -- Özel kişi kontrolü için
);
CREATE VIEW v_fiyat_hesaplama AS
WITH
-- Giriş parametreleri
params AS (
    SELECT * FROM Fiyat_Hesap_Giris WHERE id = 1
),
-- Araç ve segment bilgileri
arac_bilgi AS (
    SELECT
        a.arac_id,
        a.plaka,
        am.marka || ' ' || am.model_adi AS arac_adi,
        am.sanziman_tipi,
        a.segment,
        sf.baz_gunluk_fiyat,
        sf.haftalik_carpan,
        sf.aylik_carpan,
        sf.otomatik_carpan
    FROM Araclar a
    JOIN Arac_Modelleri am ON am.model_id = a.model_id
    JOIN Segment_Fiyatlari sf ON sf.segment = a.segment
    JOIN params p ON p.arac_id = a.arac_id
),
-- Tarife seçimi: Aylık / Haftalık / Günlük
tarife AS (
    SELECT
        ab.*,
        p.gun_sayisi,
        -- Aylık tarife: 28+ gün
        CASE WHEN p.gun_sayisi >= 28 THEN 'Aylik'
             WHEN p.gun_sayisi >= 7  THEN 'Haftalik'
             ELSE 'Gunluk'
        END AS secilen_tarife,
        -- Sanzıman çarpanı: sadece Otomatik ise ekstra
        CASE WHEN ab.sanziman_tipi = 'Otomatik' THEN ab.otomatik_carpan ELSE 1.0 END AS sanziman_multiplier
    FROM arac_bilgi ab
    CROSS JOIN params p
),
-- Ham fiyat hesaplama
ham_fiyat AS (
    SELECT
        t.*,
        -- Gerçek günlük fiyat = baz * tarife çarpanı * sanzıman çarpanı
        CASE
            WHEN t.secilen_tarife = 'Aylik'   THEN t.baz_gunluk_fiyat * t.aylik_carpan   * t.sanziman_multiplier
            WHEN t.secilen_tarife = 'Haftalik' THEN t.baz_gunluk_fiyat * t.haftalik_carpan * t.sanziman_multiplier
            ELSE                                    t.baz_gunluk_fiyat * t.sanziman_multiplier
        END AS efektif_gunluk_fiyat
    FROM tarife t
),
-- Toplam ham fiyat
toplam AS (
    SELECT
        hf.*,
        ROUND(hf.efektif_gunluk_fiyat * hf.gun_sayisi, 2) AS ham_toplam
    FROM ham_fiyat hf
),
-- Protokol indirim kontrolü
protokol AS (
    SELECT
        t.*,
        p.kurum_adi,
        p.unvan,
        p.musteri_adi,
        -- En yüksek indirimi uygula (sentetik tercihli müşteri senaryosu)
        COALESCE(
            (SELECT MAX(pi.indirim_orani)
             FROM Protokol_Indirimleri pi
             WHERE pi.kurum_adi = p.kurum_adi
               AND pi.unvan = p.unvan
               AND (pi.ozel_ad IS NULL OR pi.ozel_ad = p.musteri_adi)
            ), 0
        ) AS indirim_orani
    FROM toplam t
    CROSS JOIN params p
)
-- SONUÇ: Tüm hesaplama adımlarını göster
SELECT
    pr.arac_id,
    pr.plaka,
    pr.arac_adi,
    pr.segment,
    pr.sanziman_tipi,
    pr.gun_sayisi,
    pr.secilen_tarife AS uygulanan_tarife,
    ROUND(pr.baz_gunluk_fiyat, 2) AS baz_gunluk_fiyat,
    ROUND(pr.efektif_gunluk_fiyat, 2) AS efektif_gunluk_fiyat,
    ROUND(pr.ham_toplam, 2) AS ham_toplam_fiyat,
    -- İndirim bilgileri
    pr.kurum_adi,
    pr.unvan,
    pr.musteri_adi,
    CASE
        WHEN pr.indirim_orani > 0
        THEN '% ' || CAST(ROUND(pr.indirim_orani * 100, 0) AS INTEGER) || ' Protokol İndirimi'
        ELSE 'İndirim Yok'
    END AS indirim_aciklamasi,
    ROUND(pr.indirim_orani * 100, 0) AS indirim_yuzdesi,
    ROUND(pr.ham_toplam * pr.indirim_orani, 2) AS indirim_tutari,
    -- NET ÖDENECEK TUTAR
    ROUND(pr.ham_toplam * (1 - pr.indirim_orani), 2) AS net_odeme_tutari
FROM protokol pr
/* v_fiyat_hesaplama(arac_id,plaka,arac_adi,segment,sanziman_tipi,gun_sayisi,uygulanan_tarife,baz_gunluk_fiyat,efektif_gunluk_fiyat,ham_toplam_fiyat,kurum_adi,unvan,musteri_adi,indirim_aciklamasi,indirim_yuzdesi,indirim_tutari,net_odeme_tutari) */;
