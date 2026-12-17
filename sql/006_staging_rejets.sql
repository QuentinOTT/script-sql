-- Migration 006 (TP 3 Tâche 1) : table de rejets staging.commandes_rejets
-- À exécuter avec oracle-free-staging.

CREATE TABLE commandes_rejets (
    id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    source VARCHAR2(100) NOT NULL,
    external_id VARCHAR2(100) NOT NULL,
    run_id VARCHAR2(100) NOT NULL,
    rejected_at TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    reason VARCHAR2(1000) NOT NULL,
    payload JSON NOT NULL
) TABLESPACE USERS;

COMMENT ON TABLE commandes_rejets IS 'Lignes rejetées avant entrée en staging avec la raison du rejet';
COMMENT ON COLUMN commandes_rejets.reason IS 'Liste des règles de validation violées';
