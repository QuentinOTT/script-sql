# TP1 — SQL de staging Open-Meteo

Ce dépôt contient le DDL de `STAGING.OPENMETEO_RAW` et les requêtes de vérification. Le script de création est à exécuter une seule fois dans SQL Developer avec `oracle-free-staging`. La table existante a été créée dans `USERS` car le type JSON natif ne peut pas être utilisé dans le tablespace `SYSTEM`.

- `sql/001_init_staging.sql` : création de la table et commentaires de colonnes.
- `sql/002_verifications.sql` : contrôles de présence, volume, exécutions et lecture JSON.

Pour reproduire les frontières, exécuter `SELECT COUNT(*) FROM staging.openmeteo_raw;` avec `oracle-free-admin` puis `oracle-free-integration`. L’administrateur voit les lignes; integration reçoit `ORA-00942`, comme observé.

Le fichier `.env` est conservé dans ce dépôt comme fichier général prévu par les consignes du TP.
