# TP 1, TP 2 & TP 3 — Migrations SQL Oracle (`m1-db`)

Ce dépôt contient tous les scripts SQL (DDL, droits inter-schémas et requêtes de vérification) pour les schémas `staging`, `integration` et `mart`. Toutes les tables utilisant le type natif `JSON` sont créées dans le tablespace `USERS`.

## Ordre d’exécution des migrations

| Fichier | Connexion SQL Developer | Contenu |
|---|---|---|
| `sql/000_oracle-free-admin.sql` | `oracle-free-admin` | Création des utilisateurs `staging`, `integration`, `mart` et privilèges |
| `sql/001_init_staging.sql` | `oracle-free-staging` | TP 1 : table `openmeteo_raw` |
| `sql/002_verifications.sql` | `oracle-free-staging` | TP 1 : contrôles `openmeteo_raw` |
| `sql/003_init_datagouv_and_checkpoints.sql` | `oracle-free-staging` | TP 2 (Partie 1) : tables `datagouv_raw` et `checkpoints (connector, cursor_value, updated_at)` |
| `sql/004_verifications_datagouv.sql` | `oracle-free-staging` | TP 2 (Partie 1) : contrôles `datagouv_raw` et `checkpoints` |
| `sql/005_staging_commandes_raw.sql` | `oracle-free-staging` | TP 2 (Partie 2) : table `commandes_raw` |
| `sql/006_staging_rejets.sql` | `oracle-free-staging` | TP 3 (Tâche 1) : table `commandes_rejets` |
| `sql/007_integration_commandes.sql` | `oracle-free-staging` puis `oracle-free-integration` | TP 3 (Tâche 2) : `GRANT SELECT` + table typée `integration.commandes` (`UNIQUE (commande_id)`) |
| `sql/008_mart_ventes_jour.sql` | `oracle-free-integration` puis `oracle-free-mart` | TP 3 (Tâche 3) : `GRANT SELECT` + table `mart.ventes_jour` |
