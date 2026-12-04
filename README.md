🌐 **Deutsch** | [English](README_EN.md) | [Türkçe](README_TR.md)

# ÖPNV-Erreichbarkeit von Grünflächen in Köln (500 m)

Eine räumliche Analyse zur Bewertung der fußläufigen Erreichbarkeit öffentlicher Grünflächen (Parks) in Köln ausgehend von Straßenbahn- und Stadtbahnhaltestellen (KVB) innerhalb eines 500-Meter-Einzugsbereichs.

![ÖPNV-Erreichbarkeit von Grünflächen in Köln](images/koeln_park_erreichbarkeit.png)

## 🎯 Projektziel
Ziel dieses Projekts ist es, mithilfe von **PostgreSQL/PostGIS** und **QGIS** zu ermitteln, wie gut die Kölner Grünflächen an den schienengebundenen ÖPNV angebunden sind. Die Analyse verwendet das amtliche Koordinatenbezugssystem für Nordrhein-Westfalen (**ETRS89 / UTM Zone 32N – EPSG:25832**), um präzise metrische Distanz- und Flächenberechnungen durchzuführen.

## 🛠️ Verwendete Technologien & Daten
* **Datenbank & Räumliche Analyse:** PostgreSQL, PostGIS (`ST_DWithin`, `ST_Buffer`, `ST_Area`), DBeaver
* **GIS & Kartographie:** QGIS (Drucklayout, Graustufen-Hintergrundkarte, thematische Symbolisierung)
* **Datenquelle:** OpenStreetMap-Daten via Overpass Turbo (`leisure=park` & `railway=tram_stop`, © OpenStreetMap-Mitwirkende, ODbL)
* **Koordinatenbezugssystem (KBS):** `EPSG:25832` (ETRS89 / UTM Zone 32N)

## 📊 Zentrale Ergebnisse

| Status | Anzahl Parks | Anteil (Anzahl) | Gesamtfläche (ha) | Anteil (Fläche) |
| :--- | :---: | :---: | :---: | :---: |
| **Erreichbar (≤ 500 m)** | 340 | 21,4 % | 2.362,47 ha | **48,3 %** |
| **Nicht erreichbar (> 500 m)** | 1.252 | 78,6 % | 2.531,41 ha | 51,7 % |
| **Gesamt** | **1.592** | **100,0 %** | **4.893,88 ha** | **100,0 %** |

### Erkenntnisse
Obwohl zahlenmäßig nur **21,4 %** der erfassten Parks innerhalb von 500 Metern zu einer Straßenbahn-/Stadtbahnhaltestelle liegen, machen diese **48,3 % der gesamten Grünfläche** aus. Dies zeigt, dass die großen, zentralen Parkanlagen Kölns (insbesondere entlang des Grüngürtels) sehr gut an den ÖPNV angebunden sind, während die nicht im 500-m-Radius liegenden Flächen überwiegend kleinere, dezentrale Quartiersparks in den Randbereichen darstellen.

## ⚙️ Methodik & Workflow
1. **Datenbeschaffung:** Extraktion der Parkpolygone (`leisure=park`) und Haltestellenpunkte (`railway=tram_stop`) für den Raum Köln im GeoJSON-Format.
2. **Datenimport & Transformation:** Import in das dedizierte PostgreSQL-Schema `koeln` (`koeln.gruenflaechen` und `koeln.haltestellen`) mit automatischer Transformation von `EPSG:4326` nach `EPSG:25832` sowie Erstellung räumlicher Indizes (`GiST`).
3. **PostGIS-Analyse:**
   * Klassifizierung der Parks mittels `ST_DWithin(geom, 500)` in einem dynamischen SQL-View (`koeln.park_erreichbarkeit`).
   * Berechnung der Parkflächen in Hektar (`ST_Area`).
   * Generierung der 500-m-Pufferzonen um die Haltestellen (`koeln.haltestellen_puffer_500m` via `ST_Buffer`).
4. **Visualisierung:** Einbindung der PostGIS-Views in QGIS und Erstellung einer publikationsreifen Karte im Drucklayout (300 dpi).

## 📁 Projektstruktur
```text
koeln-park-erreichbarkeit-postgis/
├── README.md                              # Deutsche Dokumentation (Hauptseite)
├── README_EN.md                           # Englische Dokumentation
├── README_TR.md                           # Türkische Dokumentation
├── sql/
│   └── analysis.sql                       # PostGIS-Abfragen & Views
└── images/
    └── koeln_park_erreichbarkeit.png      # Ergebniskarte (300 dpi)
```
---

## 👤 Autor

**Ibrahim Halil Sertkaya**  
B.Sc. Ingenieurgeologie (ZAB-bewertet) | GIS & Geomatik  

🔗 [GitHub](https://github.com/halilsertkaya) | [LinkedIn](https://www.linkedin.com/in/halilsertkaya)
