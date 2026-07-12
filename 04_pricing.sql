-- ============================================================
-- ARAÇ KİRALAMA VERİTABANI - FİYATLANDIRMA ALGORİTMASI
-- SQLite'da stored procedure olmadığından bu işlevi
-- bir VIEW + parametre tablosu kombinasyonu ile sağlıyoruz.
-- Kullanım: önce Fiyat_Hesap_Giris tablosuna veri gir,
-- sonra v_fiyat_hesaplama view'ından sonucu oku.
-- ============================================================

-- ============================================================
-- YARDIMCI TABLO: Segment Fiyat Çarpanları
-- Her segmentin günlük baz fiyatını ve çarpanını tutar
-- ============================================================
CREATE TABLE IF NOT EXISTS Segment_Fiyatlari (
    segment          TEXT PRIMARY KEY,
    baz_gunluk_fiyat REAL NOT NULL,  -- Temel günlük fiyat (TL)
    haftalik_carpan  REAL NOT NULL DEFAULT 0.85,  -- Haftalık indirim çarpanı
    aylik_carpan     REAL NOT NULL DEFAULT 0.70,  -- Aylık indirim çarpanı
    otomatik_carpan  REAL NOT NULL DEFAULT 1.10   -- Otomatik vites ek ücreti çarpanı
);

INSERT OR IGNORE INTO Segment_Fiyatlari VALUES
-- Segment        Günlük      Haftalık  Aylık   Otomatik
('Ekonomi',       500.00,     0.85,     0.70,   1.10),
('Orta',          800.00,     0.85,     0.70,   1.10),
('Ust',           1200.00,    0.85,     0.70,   1.12),
('Luks',          2500.00,    0.82,     0.68,   1.00),  -- Lüks zaten otomatik
('SUV',           1500.00,    0.83,     0.69,   1.08),
('Minivan',       1100.00,    0.84,     0.70,   1.10),
('Ticari',        700.00,     0.86,     0.72,   1.05);

-- ============================================================
-- YARDIMCI TABLO: Protokol İndirimleri (Kurum-Unvan bazlı)
-- ============================================================
CREATE TABLE IF NOT EXISTS Protokol_Indirimleri (
    protokol_id   INTEGER PRIMARY KEY AUTOINCREMENT,
    kurum_adi     TEXT    NOT NULL,
    unvan         TEXT    NOT NULL,
    ozel_ad       TEXT,                    -- Belirli bir kişi için (NULL=herkese)
    indirim_orani REAL    NOT NULL,        -- 0.10 = %10 indirim
    aciklama      TEXT
);

INSERT OR IGNORE INTO Protokol_Indirimleri (kurum_adi, unvan, ozel_ad, indirim_orani, aciklama) VALUES
-- Synthetic organization discount
('Sample Organization', 'Sample Role', NULL,               0.10, 'Synthetic protocol discount'),
-- Synthetic preferred-customer discount
('Sample Organization', 'Sample Role', 'Preferred Sample', 0.50, 'Synthetic protocol discount');

-- ============================================================
-- GİRİŞ PARAMETRESİ TABLOSU
-- Fiyat hesaplamak için buraya kayıt gir,
-- sonra v_fiyat_hesaplama view'ından oku
-- ============================================================
CREATE TABLE IF NOT EXISTS Fiyat_Hesap_Giris (
    id             INTEGER PRIMARY KEY CHECK (id = 1),  -- Tek satır
    arac_id        INTEGER NOT NULL,
    gun_sayisi     INTEGER NOT NULL CHECK (gun_sayisi > 0),
    kurum_adi      TEXT    DEFAULT NULL,   -- Protokol kontrolü için
    unvan          TEXT    DEFAULT NULL,
    musteri_adi    TEXT    DEFAULT NULL    -- Özel kişi kontrolü için
);

-- ============================================================
-- FİYATLANDIRMA VIEW'I
-- Fiyat_Hesap_Giris tablosundaki parametrelere göre
-- otomatik fiyat hesaplar
-- ============================================================
CREATE VIEW IF NOT EXISTS v_fiyat_hesaplama AS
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
FROM protokol pr;

-- ============================================================
-- KULLANIM ÖRNEKLERİ (Yorumda bırakıyoruz, gerekince çalıştırın)
-- ============================================================

-- Örnek 1: Araç ID=1, 5 günlük kiralama, sıradan müşteri
-- INSERT OR REPLACE INTO Fiyat_Hesap_Giris VALUES (1, 1, 5, NULL, NULL, NULL);
-- SELECT * FROM v_fiyat_hesaplama;

-- Örnek 2: Araç ID=3, 10 günlük kiralama, sentetik kurum indirimi
-- INSERT OR REPLACE INTO Fiyat_Hesap_Giris VALUES (1, 3, 10, 'Sample Organization', 'Sample Role', 'Sample Customer');
-- SELECT * FROM v_fiyat_hesaplama;

-- Örnek 3: sentetik tercihli müşteri senaryosu
-- INSERT OR REPLACE INTO Fiyat_Hesap_Giris VALUES (1, 5, 30, 'Sample Organization', 'Sample Role', 'Preferred Sample');
-- SELECT * FROM v_fiyat_hesaplama;
