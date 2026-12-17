-- Migration 007 (TP 3 Tâche 2) : droit de lecture staging -> integration + table integration.commandes
-- Partie 1 : à exécuter avec oracle-free-staging
GRANT SELECT ON staging.commandes_raw TO integration;

-- Partie 2 : à exécuter avec oracle-free-integration
CREATE TABLE commandes (
    id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    commande_id NUMBER(10) NOT NULL,
    client_id NUMBER(10) NOT NULL,
    statut VARCHAR2(30) NOT NULL,
    montant NUMBER(10, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL,
    source_payload_hash VARCHAR2(64) NOT NULL,
    loaded_at TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL,
    CONSTRAINT uq_integration_commandes UNIQUE (commande_id)
) TABLESPACE USERS;

COMMENT ON TABLE commandes IS 'Dernière version propre et typée de chaque commande (clé métier : commande_id)';
