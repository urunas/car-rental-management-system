-- ============================================================
-- ARAÇ KİRALAMA VERİTABANI - TABLO TANIMLARI
-- SQLite 3.x Uyumlu
-- ============================================================

PRAGMA foreign_keys = ON;  -- Foreign key kısıtlamalarını aktif et
PRAGMA journal_mode = WAL; -- Daha iyi eşzamanlılık için WAL modu

-- ============================================================
-- 1. ÜLKELER
-- Sistemin uluslararası çalışabilmesi için ülke tanımları
-- ============================================================
CREATE TABLE IF NOT EXISTS Ulkeler (
    ulke_id          INTEGER PRIMARY KEY AUTOINCREMENT,
    ulke_adi         TEXT    NOT NULL,
    ulke_kodu        TEXT    NOT NULL UNIQUE,  -- ISO 3166-1 alpha-2 (TR, DE, US...)
    latin_alfabesi_mi INTEGER NOT NULL DEFAULT 1 CHECK (latin_alfabesi_mi IN (0,1))
);

-- ============================================================
-- 2. MÜŞTERİLER
-- Müşterilerin temel kimlik ve iletişim bilgileri
-- ============================================================
CREATE TABLE IF NOT EXISTS Musteriler (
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

-- ============================================================
-- 3. EHLİYET SINIFLARI
-- A, B, C gibi ehliyet türlerinin tanımlandığı sözlük tablosu
-- ============================================================
CREATE TABLE IF NOT EXISTS Ehliyet_Siniflari (
    ehliyet_sinifi_id INTEGER PRIMARY KEY AUTOINCREMENT,
    sinif_kodu        TEXT    NOT NULL UNIQUE,  -- Örn: B, A2, C, D
    aciklama          TEXT
);

-- ============================================================
-- 4. MÜŞTERİ EHLİYETLERİ
-- Müşterilerin ehliyet detayları ve geçerlilik durumları
-- ============================================================
CREATE TABLE IF NOT EXISTS Musteri_Ehliyetleri (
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

-- ============================================================
-- 5. ARAÇ MODELLERİ
-- Şirketteki araçların genel marka ve donanım özellikleri
-- ============================================================
CREATE TABLE IF NOT EXISTS Arac_Modelleri (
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

-- ============================================================
-- 6. ARAÇLAR
-- Fiziksel olarak garajda duran spesifik araçların listesi
-- ============================================================
CREATE TABLE IF NOT EXISTS Araclar (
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

-- ============================================================
-- 7. ARAÇ BELGELERİ
-- Araçların yasal evraklarının ve bitiş tarihlerinin takibi
-- ============================================================
CREATE TABLE IF NOT EXISTS Arac_Belgeleri (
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

-- ============================================================
-- 8. PERSONELLER
-- Sistemi kullanan ve araç teslim eden çalışanlar
-- ============================================================
CREATE TABLE IF NOT EXISTS Personeller (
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

-- ============================================================
-- 9. KİRALAMALAR
-- Sistemin kalbi: sözleşmelerin ve kiralamanın ana tablosu
-- ============================================================
CREATE TABLE IF NOT EXISTS Kiralamalar (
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

-- ============================================================
-- 10. KİRALAMA EK SÜRÜCÜLER
-- Aracı kiralayan dışında kullanacak kişilerin listesi
-- ============================================================
CREATE TABLE IF NOT EXISTS Kiralama_Ek_Suruculer (
    ek_surucu_id INTEGER PRIMARY KEY AUTOINCREMENT,
    kiralama_id  INTEGER NOT NULL REFERENCES Kiralamalar(kiralama_id) ON DELETE CASCADE,
    musteri_id   INTEGER NOT NULL REFERENCES Musteriler(musteri_id),
    ehliyet_id   INTEGER NOT NULL REFERENCES Musteri_Ehliyetleri(ehliyet_id),
    aktif_mi     INTEGER NOT NULL DEFAULT 1 CHECK (aktif_mi IN (0,1)),
    created_at   TEXT    NOT NULL DEFAULT (datetime('now','localtime'))
);

-- ============================================================
-- 11. KİRALAMA KONTROL
-- Araç çıkarken ve gelirken yapılan fiziksel testler
-- ============================================================
CREATE TABLE IF NOT EXISTS Kiralama_Kontrol (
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

-- ============================================================
-- 12. ÖDEMELER
-- Muhasebe ve kasa defteri
-- ============================================================
CREATE TABLE IF NOT EXISTS Odemeler (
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

-- ============================================================
-- 13. BAKIM KAYITLARI
-- Araçların sanayi/servis geçmişi
-- ============================================================
CREATE TABLE IF NOT EXISTS Bakim_Kayitlari (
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

-- ============================================================
-- 14. HASAR KAYITLARI
-- Kaza veya çizik gibi hasar durumları
-- ============================================================
CREATE TABLE IF NOT EXISTS Hasar_Kayitlari (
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

-- ============================================================
-- 15. HASAR SERVİS SÜRECİ
-- Hasar gören aracın tamir aşamaları
-- ============================================================
CREATE TABLE IF NOT EXISTS Hasar_Servis_Sureci (
    servis_surec_id   INTEGER PRIMARY KEY AUTOINCREMENT,
    hasar_id          INTEGER NOT NULL REFERENCES Hasar_Kayitlari(hasar_id),
    servis_adi        TEXT    NOT NULL,
    masraf            REAL    DEFAULT 0 CHECK (masraf >= 0),    -- Negatif olamaz
    kusur_orani       REAL    DEFAULT 0 CHECK (kusur_orani BETWEEN 0 AND 100),
    kasko_karsiladi_mi INTEGER NOT NULL DEFAULT 0 CHECK (kasko_karsiladi_mi IN (0,1)),
    surec_durumu      TEXT    NOT NULL DEFAULT 'Bekliyor'
                          CHECK (surec_durumu IN ('Bekliyor','Onarimda','Bitti'))
);

-- ============================================================
-- 16. GECİKME KAYITLARI
-- Araç geç teslim edildiğinde uygulanan yaptırımlar
-- ============================================================
CREATE TABLE IF NOT EXISTS Gecikme_Kayitlari (
    gecikme_id              INTEGER PRIMARY KEY AUTOINCREMENT,
    kiralama_id             INTEGER NOT NULL UNIQUE REFERENCES Kiralamalar(kiralama_id),
    geciken_gun_sayisi      INTEGER NOT NULL,
    gunluk_gecikme_ucreti   REAL    NOT NULL,
    toplam_gecikme_tutari   REAL    NOT NULL,
    odendi_mi               INTEGER NOT NULL DEFAULT 0 CHECK (odendi_mi IN (0,1)),
    aciklama                TEXT,
    created_at              TEXT    NOT NULL DEFAULT (datetime('now','localtime'))
);
