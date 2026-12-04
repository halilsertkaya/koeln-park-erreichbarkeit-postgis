-- ============================================================================
-- Projekt: ÖPNV-Erreichbarkeit von Grünflächen in Köln (500 m)
-- Koordinatenbezugssystem (KBS): EPSG:25832 (ETRS89 / UTM Zone 32N)
-- Autor: Ibrahim Halil Sertkaya
-- ============================================================================

-- 1. Dediziertes Schema erstellen
CREATE SCHEMA IF NOT EXISTS koeln;

-- 2. Datensatzanzahl und SRID nach dem GeoJSON-Import (via QGIS) prüfen
SELECT 'gruenflaechen' AS tabelle, COUNT(*) AS anzahl_datensaetze, ST_SRID(geom) AS srid
FROM koeln.gruenflaechen
GROUP BY ST_SRID(geom)
UNION ALL
SELECT 'haltestellen' AS tabelle, COUNT(*) AS anzahl_datensaetze, ST_SRID(geom) AS srid
FROM koeln.haltestellen
GROUP BY ST_SRID(geom);

-- 3. View zur Klassifizierung der Erreichbarkeit erstellen (500 m Schwellenwert)
CREATE OR REPLACE VIEW koeln.park_erreichbarkeit AS
SELECT
    g.id AS fid,
    COALESCE(g.name, 'Unbenannter Park') AS park_name,
    ROUND((ST_Area(g.geom) / 10000)::numeric, 2) AS flaeche_ha,
    CASE
        WHEN EXISTS (
            SELECT 1
            FROM koeln.haltestellen h
            WHERE ST_DWithin(g.geom, h.geom, 500)
        ) THEN 'Erreichbar (<= 500m)'
        ELSE 'Nicht erreichbar (> 500m)'
    END AS status,
    g.geom
FROM koeln.gruenflaechen g;

-- 4. 500-m-Pufferzonen um die Haltestellen zur Visualisierung erstellen
CREATE OR REPLACE VIEW koeln.haltestellen_puffer_500m AS
SELECT
    id AS fid,
    COALESCE(name, 'Haltestelle') AS haltestelle,
    ST_Buffer(geom, 500) AS geom
FROM koeln.haltestellen;

-- 5. Zusammenfassende Statistik (Anzahl Parks, Gesamtfläche in ha, prozentualer Anteil)
SELECT
    status,
    COUNT(*) AS anzahl_parks,
    ROUND(SUM(flaeche_ha), 2) AS gesamtflaeche_ha,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS anteil_prozent
FROM koeln.park_erreichbarkeit
GROUP BY status;
