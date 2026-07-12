-- Car Rental Database - Example Queries
-- These queries cover common SELECT, JOIN, VIEW, filtering, and reporting scenarios.

PRAGMA foreign_keys = ON;

-- 1. Available vehicles with model and license class details.
SELECT
    arac_id,
    plaka,
    marka,
    model_adi,
    model_yili,
    segment,
    sanziman_tipi,
    yakit_tipi,
    gereken_ehliyet
FROM v_kiralanabilir_araclar
ORDER BY segment, marka, model_adi;

-- 2. Active rentals with customer and vehicle details.
SELECT
    k.kiralama_id,
    a.plaka,
    am.marka || ' ' || am.model_adi AS vehicle,
    m.ad || ' ' || m.soyad AS customer,
    m.telefon AS customer_phone,
    k.cikis_tarihi,
    k.planlanan_teslim_tarihi,
    k.gunluk_ucret
FROM Kiralamalar k
JOIN Araclar a ON a.arac_id = k.arac_id
JOIN Arac_Modelleri am ON am.model_id = a.model_id
JOIN Musteriler m ON m.musteri_id = k.musteri_id
WHERE k.kiralama_durumu = 'Basladi'
ORDER BY k.planlanan_teslim_tarihi;

-- 3. Rental payment summary by contract.
SELECT
    kiralama_id,
    plaka,
    musteri_adi,
    kiralama_durumu,
    toplam_tahsilat,
    toplam_iade,
    depozito,
    gecikme_tutari,
    net_bakiye
FROM v_odeme_ozeti
ORDER BY kiralama_id;

-- 4. Customer rental history.
SELECT
    musteri_id,
    musteri_adi,
    telefon,
    kiralama_id,
    plaka,
    arac_adi,
    cikis_tarihi,
    gercek_teslim_tarihi,
    kiralama_durumu
FROM v_musteri_kiralama_gecmisi
WHERE musteri_id = 1
ORDER BY cikis_tarihi DESC;

-- 5. Late return report.
SELECT
    kiralama_id,
    plaka,
    arac_adi,
    musteri_adi,
    planlanan_teslim_tarihi,
    gercek_teslim_tarihi,
    geciken_gun,
    toplam_gecikme_tutari,
    odendi_mi
FROM v_gecikmeli_teslimler
ORDER BY geciken_gun DESC;

-- 6. Upcoming document and maintenance dates.
SELECT
    arac_id,
    plaka,
    arac_adi,
    konu,
    son_gecerlilik,
    kalan_gun,
    durum
FROM v_yaklasan_bakim_muayene
ORDER BY kalan_gun ASC;

-- 7. Vehicle damage cost report.
SELECT
    arac_id,
    plaka,
    arac_adi,
    toplam_hasar_sayisi,
    toplam_servis_masrafi,
    kasko_karsilayan,
    cep_masrafi
FROM v_hasar_maliyet_raporu
ORDER BY toplam_servis_masrafi DESC;

-- 8. Top rented vehicles.
SELECT
    arac_id,
    plaka,
    arac_adi,
    kasa_tipi,
    segment,
    kiralama_sayisi,
    toplam_kiralama_gunu
FROM v_en_cok_kiralanan_araclar
ORDER BY kiralama_sayisi DESC, toplam_kiralama_gunu DESC;

-- 9. Top customers by rental activity.
SELECT
    musteri_id,
    musteri_adi,
    sehir,
    toplam_kiralama,
    tamamlanan_kiralama,
    toplam_harcama
FROM v_en_cok_kiralayan_musteriler
ORDER BY toplam_kiralama DESC, toplam_harcama DESC;

-- 10. Price calculation example.
INSERT OR REPLACE INTO Fiyat_Hesap_Giris
    (id, arac_id, gun_sayisi, kurum_adi, unvan, musteri_adi)
VALUES
    (1, 5, 30, 'Sample Organization', 'Sample Role', 'Preferred Sample');

SELECT
    arac_id,
    plaka,
    arac_adi,
    segment,
    gun_sayisi,
    uygulanan_tarife,
    ham_toplam_fiyat,
    indirim_aciklamasi,
    net_odeme_tutari
FROM v_fiyat_hesaplama;
