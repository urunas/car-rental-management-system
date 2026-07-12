-- ============================================================
-- ARAÇ KİRALAMA VERİTABANI - VIEW'LAR (GÖRÜNÜMLER)
-- ============================================================

-- ============================================================
-- VIEW 1: Yaklaşan bakım/muayene/sigorta tarihleri (10 gün içinde)
-- ============================================================
CREATE VIEW IF NOT EXISTS v_yaklasan_bakim_muayene AS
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

ORDER BY kalan_gun ASC;

-- ============================================================
-- VIEW 2: Şu anda kirada olan araçlar
-- ============================================================
CREATE VIEW IF NOT EXISTS v_kiradaki_araclar AS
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
ORDER BY k.planlanan_teslim_tarihi ASC;

-- ============================================================
-- VIEW 3: Kiralanabilir araçlar
-- ============================================================
CREATE VIEW IF NOT EXISTS v_kiralanabilir_araclar AS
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
ORDER BY a.segment, am.marka;

-- ============================================================
-- VIEW 4: Bakımda olan araçlar
-- ============================================================
CREATE VIEW IF NOT EXISTS v_bakimdaki_araclar AS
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
ORDER BY bk.bakim_baslangic_tarihi;

-- ============================================================
-- VIEW 5: Gecikmeli teslim edilen kiralamalar
-- ============================================================
CREATE VIEW IF NOT EXISTS v_gecikmeli_teslimler AS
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
ORDER BY geciken_gun DESC;

-- ============================================================
-- VIEW 6: Ödeme özeti (kiralama bazlı)
-- ============================================================
CREATE VIEW IF NOT EXISTS v_odeme_ozeti AS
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
GROUP BY k.kiralama_id;

-- ============================================================
-- VIEW 7: Müşteri kiralama geçmişi
-- ============================================================
CREATE VIEW IF NOT EXISTS v_musteri_kiralama_gecmisi AS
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
ORDER BY m.musteri_id, k.cikis_tarihi DESC;

-- ============================================================
-- VIEW 8: Araç kiralama geçmişi
-- ============================================================
CREATE VIEW IF NOT EXISTS v_arac_kiralama_gecmisi AS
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
ORDER BY a.arac_id, k.cikis_tarihi DESC;

-- ============================================================
-- VIEW 9: Araç hasar geçmişi
-- ============================================================
CREATE VIEW IF NOT EXISTS v_arac_hasar_gecmisi AS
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
ORDER BY a.arac_id, hk.hasar_tarihi DESC;

-- ============================================================
-- VIEW 10: Hasar maliyet raporu (araç bazlı)
-- ============================================================
CREATE VIEW IF NOT EXISTS v_hasar_maliyet_raporu AS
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
ORDER BY toplam_servis_masrafi DESC;

-- ============================================================
-- VIEW 11: Ehliyeti yaklaşan müşteriler (30 gün içinde)
-- ============================================================
CREATE VIEW IF NOT EXISTS v_ehliyet_yaklasan AS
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
ORDER BY me.gecerlilik_bitis_tarihi ASC;

-- ============================================================
-- VIEW 12: Ehliyeti geçersiz veya süresi dolmuş müşteriler
-- ============================================================
CREATE VIEW IF NOT EXISTS v_ehliyet_gecersiz AS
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
ORDER BY m.soyad;

-- ============================================================
-- VIEW 13: Kara listedeki müşteriler
-- ============================================================
CREATE VIEW IF NOT EXISTS v_kara_liste AS
SELECT
    m.musteri_id,
    m.ad || ' ' || m.soyad AS musteri_adi,
    m.telefon,
    m.email,
    m.kara_liste_nedeni,
    m.updated_at AS kara_listeye_alinma_tarihi
FROM Musteriler m
WHERE m.kara_listede_mi = 1
ORDER BY m.soyad;

-- ============================================================
-- VIEW 14: Ek sürücülü kiralamalar
-- ============================================================
CREATE VIEW IF NOT EXISTS v_ek_surucu_kiralamalar AS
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
ORDER BY k.kiralama_id;

-- ============================================================
-- VIEW 15: Personel işlem özeti
-- ============================================================
CREATE VIEW IF NOT EXISTS v_personel_islem_ozeti AS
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
ORDER BY toplam_tahsilat DESC;

-- ============================================================
-- VIEW 16: En çok kiralanan araçlar
-- ============================================================
CREATE VIEW IF NOT EXISTS v_en_cok_kiralanan_araclar AS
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
ORDER BY kiralama_sayisi DESC;

-- ============================================================
-- VIEW 17: En çok kiralama yapan müşteriler
-- ============================================================
CREATE VIEW IF NOT EXISTS v_en_cok_kiralayan_musteriler AS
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
ORDER BY toplam_kiralama DESC;

-- ============================================================
-- VIEW 18: Araç belge durumu
-- ============================================================
CREATE VIEW IF NOT EXISTS v_arac_belge_durumu AS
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
ORDER BY a.arac_id, ab.belge_turu;

-- ============================================================
-- VIEW 19: Pasif veya kiralanamayan araçlar
-- ============================================================
CREATE VIEW IF NOT EXISTS v_pasif_araclar AS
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
ORDER BY a.durum, a.plaka;

-- ============================================================
-- VIEW 20: Gecikme ücretleri detayı
-- ============================================================
CREATE VIEW IF NOT EXISTS v_gecikme_ucretleri AS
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
ORDER BY gk.odendi_mi ASC, gk.toplam_gecikme_tutari DESC;
