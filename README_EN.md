🌐 [Deutsch](README.md) | **English** | [Türkçe](README_TR.md)

# Public Transit Accessibility of Urban Parks in Cologne (500 m)

A spatial analysis evaluating the walking accessibility of public green spaces (parks) in Cologne, Germany, from light rail and tram stops (KVB) within a 500-meter catchment area.

![Public Transit Accessibility of Urban Parks in Cologne](images/koeln_park_erreichbarkeit.png)

## 🎯 Project Objective
This project uses **PostgreSQL/PostGIS** and **QGIS** to assess how well Cologne's urban parks are connected to rail-based public transit. The analysis uses the official projected coordinate reference system for North Rhine-Westphalia (**ETRS89 / UTM Zone 32N – EPSG:25832**) to ensure accurate metric distance and area calculations.

## 🛠️ Tech Stack & Data
* **Database & Spatial Analysis:** PostgreSQL, PostGIS (`ST_DWithin`, `ST_Buffer`, `ST_Area`), DBeaver
* **GIS & Cartography:** QGIS (Print Layout, grayscale basemap styling, thematic symbology)
* **Data Source:** OpenStreetMap via Overpass Turbo (`leisure=park` & `railway=tram_stop`, © OpenStreetMap contributors, ODbL)
* **Coordinate Reference System (CRS):** `EPSG:25832` (ETRS89 / UTM Zone 32N)

## 📊 Key Findings

| Status | Park Count | Share (Count) | Total Area (ha) | Share (Area) |
| :--- | :---: | :---: | :---: | :---: |
| **Accessible (≤ 500 m)** | 340 | 21.4% | 2,362.47 ha | **48.3%** |
| **Not Accessible (> 500 m)** | 1,252 | 78.6% | 2,531.41 ha | 51.7% |
| **Total** | **1,592** | **100.0%** | **4,893.88 ha** | **100.0%** |

### Insights
Although only **21.4%** of parks by count fall within 500 meters of a tram/Stadtbahn stop, they account for **48.3% of the total park area**. This indicates that Cologne's major central parks (particularly along the *Grüngürtel*) are well served by rail transit, whereas parks outside the 500 m radius are predominantly smaller neighborhood parks in outer districts.

## ⚙️ Methodology & Workflow
1. **Data Acquisition:** Extracted park polygons (`leisure=park`) and tram stop points (`railway=tram_stop`) for Cologne as GeoJSON.
2. **Import & Reprojection:** Loaded datasets into the dedicated PostgreSQL schema `koeln` (`koeln.gruenflaechen` and `koeln.haltestellen`), reprojecting from `EPSG:4326` to `EPSG:25832` and creating spatial indexes (`GiST`).
3. **PostGIS Analysis:**
   * Classified parks using `ST_DWithin(geom, 500)` inside a dynamic SQL view (`koeln.park_erreichbarkeit`).
   * Calculated park areas in hectares (`ST_Area`).
   * Generated 500 m catchment buffers around transit stops (`koeln.haltestellen_puffer_500m` via `ST_Buffer`).
4. **Visualization:** Connected PostGIS views directly to QGIS and exported a publication-ready map layout (300 dpi).

## 📁 Repository Structure
```text
koeln-park-erreichbarkeit-postgis/
├── README.md                              # German documentation (Main)
├── README_EN.md                           # English documentation
├── README_TR.md                           # Turkish documentation
├── sql/
│   └── analysis.sql                       # PostGIS queries & views
└── images/
    └── koeln_park_erreichbarkeit.png      # Final map (300 dpi)

```
---

## 👤 Autor

**Ibrahim Halil Sertkaya**  
B.Sc. Geological Engineering (ZAB-evaluated) | GIS & Geomatics 

🔗 [GitHub](https://github.com/halilsertkaya) | [LinkedIn](https://www.linkedin.com/in/halilsertkaya)
