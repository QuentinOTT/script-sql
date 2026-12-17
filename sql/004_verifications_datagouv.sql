-- Requêtes de vérification pour la Partie 1 (data.gouv.fr + checkpoints)
-- À exécuter avec oracle-free-staging.

SELECT table_name FROM user_tables WHERE table_name IN ('DATAGOUV_RAW', 'CHECKPOINTS');

SELECT COUNT(*) AS total_lignes FROM datagouv_raw;

SELECT run_id, COUNT(*) AS lignes, MIN(ingested_at) AS debut
FROM datagouv_raw
GROUP BY run_id
ORDER BY debut;

SELECT source, cursor_value, updated_at
FROM checkpoints;

SELECT external_id,
       JSON_VALUE(payload, '$.title') AS title,
       JSON_VALUE(payload, '$.organization.name') AS organization,
       ingested_at
FROM datagouv_raw
FETCH FIRST 10 ROWS ONLY;
