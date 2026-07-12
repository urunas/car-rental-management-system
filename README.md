# Car Rental SQLite Database

A structured SQLite database project for a car rental operation. The project models vehicles, customers, licenses, rentals, payments, maintenance, damage records, delays, pricing rules, triggers, and reporting views.

## Project Overview

This repository contains a complete SQLite database for managing a car rental workflow. It includes the original database file, normalized table definitions, business rules through triggers, reusable views, sample data, and example reporting queries.

The main database file is:

```text
arac_kiralama.db
```

## Features

- Vehicle, model, document, maintenance, and damage tracking
- Customer and driver license management
- Rental contracts with pickup and return details
- Payment, deposit, delay fee, and refund tracking
- Trigger-based business rules for rental eligibility and vehicle status updates
- Pricing calculation by segment, rental duration, transmission type, and protocol discount
- Reporting views for availability, active rentals, payment summaries, late returns, maintenance, and damage costs

## Database Structure

The database contains:

| Object type | Count |
| --- | ---: |
| Tables | 19 |
| Views | 20 |
| Triggers | 26 |

Primary exported SQL files:

| File | Purpose |
| --- | --- |
| `sql/schema.sql` | Full database schema generated from the SQLite database |
| `sql/sample-data.sql` | Sample data snapshot generated from the current database |
| `sql/queries.sql` | Practical SELECT, JOIN, VIEW, filtering, and reporting queries |

## Tables and Relationships

Core tables:

| Table | Description |
| --- | --- |
| `Ulkeler` | Country reference data |
| `Musteriler` | Customer identity and contact records |
| `Ehliyet_Siniflari` | Driver license class reference data |
| `Musteri_Ehliyetleri` | Customer license records |
| `Arac_Modelleri` | Vehicle model specifications |
| `Araclar` | Individual fleet vehicles |
| `Arac_Belgeleri` | Vehicle registration, insurance, casco, and inspection documents |
| `Personeller` | Staff records |
| `Kiralamalar` | Rental contracts |
| `Kiralama_Ek_Suruculer` | Additional drivers for rentals |
| `Kiralama_Kontrol` | Pickup and return inspection data |
| `Odemeler` | Rental payments, deposits, penalties, and refunds |
| `Bakim_Kayitlari` | Vehicle maintenance records |
| `Hasar_Kayitlari` | Vehicle damage records |
| `Hasar_Servis_Sureci` | Damage repair workflow |
| `Gecikme_Kayitlari` | Late return fee records |
| `Segment_Fiyatlari` | Base pricing by vehicle segment |
| `Protokol_Indirimleri` | Discount rules for special customer groups |
| `Fiyat_Hesap_Giris` | Input table for price calculation |

Main relationships:

- `Araclar.model_id` references `Arac_Modelleri.model_id`
- `Arac_Modelleri.gereken_ehliyet_sinifi_id` references `Ehliyet_Siniflari.ehliyet_sinifi_id`
- `Musteri_Ehliyetleri.musteri_id` references `Musteriler.musteri_id`
- `Musteri_Ehliyetleri.ehliyet_sinifi_id` references `Ehliyet_Siniflari.ehliyet_sinifi_id`
- `Kiralamalar.arac_id` references `Araclar.arac_id`
- `Kiralamalar.musteri_id` references `Musteriler.musteri_id`
- `Kiralamalar` references `Personeller` for pickup and return staff
- `Odemeler.kiralama_id` references `Kiralamalar.kiralama_id`
- `Kiralama_Kontrol.kiralama_id` references `Kiralamalar.kiralama_id`
- `Hasar_Kayitlari.arac_id` references `Araclar.arac_id`
- `Hasar_Servis_Sureci.hasar_id` references `Hasar_Kayitlari.hasar_id`

## Technologies

- SQLite 3
- SQL tables, constraints, foreign keys, triggers, and views
- DB Browser / SQLite project file support through `arac_kiralama.sqbpro`

## Project Structure

```text
.
├── arac_kiralama.db
├── arac_kiralama.sqbpro
├── 01_tables.sql
├── 02_triggers.sql
├── 03_views.sql
├── 04_pricing.sql
├── 05_seed_base.sql
├── 06_seed_araclar.sql
├── 07_seed_musteriler.sql
├── 08_seed_operations_duzeltilmis.sql
├── sql
│   ├── schema.sql
│   ├── sample-data.sql
│   └── queries.sql
├── .gitignore
└── README.md
```

## How to Run

Open the existing database:

```bash
sqlite3 arac_kiralama.db
```

Run the example queries:

```bash
sqlite3 arac_kiralama.db < sql/queries.sql
```

Create a fresh database from the exported schema and sample data:

```bash
sqlite3 rental_demo.db < sql/schema.sql
sqlite3 rental_demo.db < sql/sample-data.sql
```

Check foreign key consistency:

```bash
sqlite3 rental_demo.db "PRAGMA foreign_key_check;"
```

## Example Queries

List available vehicles:

```sql
SELECT *
FROM v_kiralanabilir_araclar
ORDER BY segment, marka;
```

Show active rentals:

```sql
SELECT *
FROM v_kiradaki_araclar
ORDER BY planlanan_teslim_tarihi;
```

Review payment summaries:

```sql
SELECT *
FROM v_odeme_ozeti
ORDER BY kiralama_id;
```

Calculate a rental price:

```sql
INSERT OR REPLACE INTO Fiyat_Hesap_Giris
    (id, arac_id, gun_sayisi, kurum_adi, unvan, musteri_adi)
VALUES
    (1, 5, 30, 'Sample Organization', 'Sample Role', 'Preferred Sample');

SELECT *
FROM v_fiyat_hesaplama;
```

## Data Notice

The database and SQL seed files use fully synthetic sample values. Personal-data-shaped fields such as names, phone numbers, email addresses, national ID numbers, passport numbers, IBAN-like values, license numbers, plates, chassis numbers, and motor numbers have been replaced with fictional placeholders for safe public sharing.
