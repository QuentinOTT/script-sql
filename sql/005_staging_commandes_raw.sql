-- Migration 005 (TP 2 Partie 2) : table staging.commandes_raw
-- À exécuter avec oracle-free-staging.
-- Une ligne par version d'une commande (idempotence par source, external_id, payload_hash).

CREATE TABLE commandes_raw (
    id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source VARCHAR2(100) NOT NULL,
    endpoint VARCHAR2(500) NOT NULL,
    external_id VARCHAR2(100) NOT NULL,
    ingested_at TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    run_id VARCHAR2(100) NOT NULL,
    payload JSON NOT NULL,
    payload_hash VARCHAR2(64) NOT NULL,
    CONSTRAINT uq_commandes_raw UNIQUE (source, external_id, payload_hash)
) TABLESPACE USERS;

COMMENT ON TABLE commandes_raw IS 'Copie brute incrémentale des versions de commandes PostgreSQL (shop.commandes)';
COMMENT ON COLUMN commandes_raw.external_id IS 'Identifiant de la commande dans PostgreSQL (commandes.id)';
COMMENT ON COLUMN commandes_raw.payload IS 'Version JSON complète de la commande';
COMMENT ON COLUMN commandes_raw.payload_hash IS 'Empreinte SHA-256 permettant de conserver chaque version distincte sans doublon';
