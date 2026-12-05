-- Exécuter avec oracle-free-staging. Chaque instruction se termine par un point-virgule.
SELECT table_name FROM user_tables WHERE table_name = 'OPENMETEO_RAW';
SELECT COUNT(*) AS total_lignes FROM openmeteo_raw;
SELECT run_id, COUNT(*) AS lignes, MIN(ingested_at) AS debut
FROM openmeteo_raw GROUP BY run_id ORDER BY debut;
SELECT external_id,
       JSON_VALUE(payload, '$.temperature_2m') AS temperature_2m,
       JSON_VALUE(payload, '$.wind_speed_10m') AS wind_speed_10m,
       ingested_at
FROM openmeteo_raw FETCH FIRST 10 ROWS ONLY;
