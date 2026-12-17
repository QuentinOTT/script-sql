-- Migration 008 (TP 3 Tâche 3) : droit de lecture integration -> mart + table mart.ventes_jour
-- Partie 1 : à exécuter avec oracle-free-integration
GRANT SELECT ON integration.commandes TO mart;

-- Partie 2 : à exécuter avec oracle-free-mart
CREATE TABLE ventes_jour (
    jour DATE PRIMARY KEY,
    nb_commandes NUMBER(10) NOT NULL,
    ca_total NUMBER(12, 2) NOT NULL,
    panier_moyen NUMBER(10, 2) NOT NULL,
    nb_lignes_source NUMBER(10) NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT SYSTIMESTAMP NOT NULL
) TABLESPACE USERS;

COMMENT ON TABLE ventes_jour IS 'Indicateurs journaliers de ventes (hors commandes annulées), calculés depuis integration.commandes';
COMMENT ON COLUMN ventes_jour.nb_lignes_source IS 'Nombre de lignes d''integration.commandes utilisées pour calculer cette ligne';
