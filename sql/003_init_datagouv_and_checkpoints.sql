-- À exécuter avec oracle-free-staging (tablespace USERS).
-- Table de staging pour data.gouv.fr et table checkpoints (colonne connector alignée Séance 2).

CREATE TABLE datagouv_raw (
    id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source VARCHAR2(100) NOT NULL,
    endpoint VARCHAR2(1000) NOT NULL,
    external_id VARCHAR2(200) NOT NULL,
    ingested_at TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    run_id VARCHAR2(100) NOT NULL,
    payload JSON NOT NULL,
    payload_hash VARCHAR2(64) NOT NULL,
    CONSTRAINT uq_datagouv_raw UNIQUE (source, external_id, payload_hash)
) TABLESPACE USERS;

CREATE TABLE checkpoints (
    connector VARCHAR2(100) PRIMARY KEY,
    cursor_value VARCHAR2(2000),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL
) TABLESPACE USERS;

COMMENT ON TABLE checkpoints IS 'Dernier curseur / URL ou watermark validé par connecteur';
COMMENT ON COLUMN checkpoints.connector IS 'Nom unique du connecteur (ex: datagouv, pg_commandes)';
COMMENT ON COLUMN checkpoints.cursor_value IS 'URL de pagination suivante ou timestamp watermark ISO-8601';
COMMENT ON COLUMN checkpoints.updated_at IS 'Date de dernière mise à jour du checkpoint';
