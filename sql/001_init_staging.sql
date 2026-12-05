-- À exécuter une seule fois dans SQL Developer avec oracle-free-staging.
-- La table utilise le tablespace USERS, car JSON natif ne fonctionne pas dans SYSTEM.
CREATE TABLE openmeteo_raw (
    id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source VARCHAR2(100) NOT NULL,
    endpoint VARCHAR2(500) NOT NULL,
    external_id VARCHAR2(100) NOT NULL,
    ingested_at TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    run_id VARCHAR2(100) NOT NULL,
    payload JSON NOT NULL,
    payload_hash VARCHAR2(64) NOT NULL,
    CONSTRAINT uq_openmeteo_raw UNIQUE (source, external_id, payload_hash)
) TABLESPACE USERS;

COMMENT ON COLUMN openmeteo_raw.id IS 'Identifiant technique de la ligne';
COMMENT ON COLUMN openmeteo_raw.source IS 'Nom de la source API';
COMMENT ON COLUMN openmeteo_raw.endpoint IS 'URL de l’API appelée';
COMMENT ON COLUMN openmeteo_raw.external_id IS 'Heure de prévision fournie par l’API';
COMMENT ON COLUMN openmeteo_raw.ingested_at IS 'Date d’insertion en base';
COMMENT ON COLUMN openmeteo_raw.run_id IS 'Identifiant unique de cette exécution';
COMMENT ON COLUMN openmeteo_raw.payload IS 'Observation météo JSON brute';
COMMENT ON COLUMN openmeteo_raw.payload_hash IS 'Empreinte SHA-256 de l’observation';
