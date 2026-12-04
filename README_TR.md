🌐 [Deutsch](README.md) | [English](README_EN.md) | **Türkçe**

# Köln'deki Parkların Toplu Taşıma (ÖPNV) Erişilebilirlik Analizi (500 m)

Almanya'nın Köln kentindeki kamusal yeşil alanların (parkların), KVB tramvay ve hafif raylı sistem (Stadtbahn) duraklarına 500 metre yürüme mesafesi içindeki erişilebilirliğini inceleyen mekansal analiz projesi.

![Köln Park Erişilebilirlik Haritası](images/koeln_park_erreichbarkeit.png)

## 🎯 Proje Amacı
Bu projede **PostgreSQL/PostGIS** ve **QGIS** kullanılarak Köln'deki parkların raylı toplu taşıma ağına ne ölçüde entegre olduğu analiz edilmiştir. Hassas metrik mesafe ve alan hesaplamaları için Kuzey Ren-Vestfalya (NRW) eyaletinin resmi koordinat sistemi olan **ETRS89 / UTM Zone 32N (`EPSG:25832`)** kullanılmıştır.

## 🛠️ Kullanılan Teknolojiler ve Veriler
* **Veritabanı & Mekansal Analiz:** PostgreSQL, PostGIS (`ST_DWithin`, `ST_Buffer`, `ST_Area`), DBeaver
* **GIS & Kartografya:** QGIS (Yazdırma Düzeni, gri tonlamalı altlık harita, tematik semboloji)
* **Veri Kaynağı:** Overpass Turbo üzerinden OpenStreetMap verileri (`leisure=park` & `railway=tram_stop`, © OpenStreetMap katkıda bulunanlar, ODbL)
* **Koordinat Sistemi (CRS):** `EPSG:25832` (ETRS89 / UTM Zone 32N)

## 📊 Temel Bulgular

| Durum | Park Sayısı | Sayı Oranı | Toplam Alan (ha) | Alan Oranı |
| :--- | :---: | :---: | :---: | :---: |
| **Erişilebilir (≤ 500 m)** | 340 | %21,4 | 2.362,47 ha | **%48,3** |
| **Erişilemez (> 500 m)** | 1.252 | %78,6 | 2.531,41 ha | %51,7 |
| **Toplam** | **1.592** | **%100,0** | **4.893,88 ha** | **%100,0** |

### Analiz Yorumu
Sayısal olarak parkların yalnızca **%21,4'ü** bir tramvay/Stadtbahn durağına 500 m mesafede yer almasına rağmen, bu parklar toplam yeşil alanın neredeyse **yarısını (%48,3)** oluşturmaktadır. Bu durum, Köln'ün büyük ve merkezi parklarının (özellikle *Grüngürtel* hattı) toplu taşımaya çok iyi bağlandığını, 500 m yarıçapı dışında kalanların ise ağırlıklı olarak çevre bölgelerdeki daha küçük mahalle parkları olduğunu göstermektedir.

## ⚙️ Metodoloji ve İş Akışı
1. **Veri Temini:** Köln bölgesi için park poligonları (`leisure=park`) ve tramvay durak noktaları (`railway=tram_stop`) GeoJSON formatında indirildi.
2. **İçe Aktarım & Dönüşüm:** Veriler `koeln` şemasına (`koeln.gruenflaechen` ve `koeln.haltestellen`) aktarılırken `EPSG:4326` sisteminden `EPSG:25832` sistemine dönüştürüldü ve mekansal indeksler (`GiST`) oluşturuldu.
3. **PostGIS Analizi:**
   * `ST_DWithin(geom, 500)` kullanılarak parklar dinamik bir SQL görünümünde (`koeln.park_erreichbarkeit`) sınıflandırıldı.
   * Park alanları hektar cinsinden (`ST_Area`) hesaplandı.
   * Duraklar etrafında 500 m tampon bölgeler (`koeln.haltestellen_puffer_500m` — `ST_Buffer`) üretildi.
4. **Görselleştirme:** PostGIS görünümleri doğrudan QGIS'e bağlanarak 300 dpi çözünürlükte harita kompozisyonu oluşturuldu.

## 📁 Proje Yapısı
```text
koeln-park-erreichbarkeit-postgis/
├── README.md                              # Almanca dokümantasyon (Ana sayfa)
├── README_EN.md                           # İngilizce dokümantasyon
├── README_TR.md                           # Türkçe dokümantasyon
├── sql/
│   └── analysis.sql                       # PostGIS sorguları ve görünümleri
└── images/
    └── koeln_park_erreichbarkeit.png      # Sonuç haritası (300 dpi)
```

---

## 👤 Hazırlayan

**Ibrahim Halil Sertkaya**  
Jeoloji Mühendisliği (B.Sc., ZAB Denklikli) | GIS & Geomatik  

🔗 [GitHub](https://github.com/halilsertkaya) | [LinkedIn](https://www.linkedin.com/in/halilsertkaya)
