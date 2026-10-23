# Cas SQL 04 — Gestion des stocks d’une enseigne commerciale à Kinshasa

**Statut : projet de démonstration opérationnel avec données entièrement synthétiques.** Ce travail ne prétend pas analyser la comptabilité réelle de Market Group ou d’un commerçant.

## Question métier
Comment un réseau de cinq magasins peut-il piloter les ruptures, le réapprovisionnement, la rentabilité et les anomalies d’inventaire ?

## Modèle relationnel
9 tables : magasins, fournisseurs, produits, stock_initial, commandes_achats, lignes_achats, ventes, lignes_ventes, ajustements. Les prix sont enregistrés en **centimes USD**.

## Démarrer
Ouvrir `stock_commercial_demo.sqlite` avec DB Browser for SQLite, sqlite3 ou un outil compatible et exécuter les requêtes de `analyses.sql`.

Ou récréer la structure avec `schema.sql`, importer chaque CSV dans sa table homonyme, puis exécuter `vues.sql` et `analyses.sql`. Le plus simple reste la base `.sqlite` fournie.

## Livrables
- `schema.sql` — contraintes référentielles et index
- `vues.sql` — état des stocks calculé à partir des mouvements
- `analyses.sql` — huit analyses SQL documentées
- `data/` — données synthétiques CSV
- `stock_commercial_demo.sqlite` — base prête à explorer
- `resultats_valides.json`, `validation.json` — tests reproductibles

## Interprétation
L’analyse ABC repose sur le chiffre d’affaires simulé, pas sur la marge. Les seuils et jours de couverture sont des aides à la décision, pas des politiques d'approvisionnement universelles. Les mouvements sont générés dans l'ordre chronologique et l'inventaire final ne présente aucune quantité négative.
