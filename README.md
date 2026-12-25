![Retail inventory & sales — Freddy Asiani](docs/banner.svg)

# Stocks, ventes & marge commerciale

**Comment prioriser le réapprovisionnement et piloter les marges d'un réseau de cinq magasins fictifs ?**

[Portfolio Studio 2027](https://frederic-asiani.github.io/index.html) · [Laboratoire SQL interactif](https://frederic-asiani.github.io/projets/04-stocks-commerce/) · [Code SQL](analyses.sql) · [Résultats](resultats_valides.json) · [Profil GitHub](https://github.com/Frederic-Asiani) · [Travaux sélectionnés](https://frederic-asiani.github.io/index.html#selection)

> Étude de démonstration : toutes les données et tous les résultats ci-dessous sont synthétiques, sans affiliation à une institution réelle.

| 5 | 9 | 28,01 % |
| :---: | :---: | :---: |
| magasins fictifs | tables relationnelles | marge brute janvier |

## Résultat et décision

En janvier 2026, le cas simulé produit 84 014,40 USD de chiffre d'affaires et 23 529,25 USD de marge brute (28,01 %). L'analyse distingue rentabilité, rupture et couverture de stock.

## Approche analytique

Vues SQL, jointures, CTE, fonctions fenêtre, classement ABC, dates et NULLIF.

- [Schéma relationnel](schema.sql) : grain et intégrité des tables.
- [Requêtes SQL](analyses.sql) : 8 analyses métier exécutées.
- [Résultats calculés](resultats_valides.json) : éléments contrôlables et reproductibles.
- [Données CSV](data/) et [base SQLite](stock_commercial_demo.sqlite) : réutilisation pédagogique.

## Reproduire

```bash
git clone https://github.com/Frederic-Asiani/commercial-inventory-sales-sql.git
cd commercial-inventory-sales-sql
sqlite3 stock_commercial_demo.sqlite < analyses.sql
```

## English summary

Stock availability, reorder priorities, sales margins and ABC analysis. This is a reproducible educational case built with synthetic data. Results are not claims about actual client performance. 8 queries, schema, CSV exports and computed results are included.

<details><summary>Documentation technique d'origine / Original technical notes</summary>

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


</details>

---
**Freddy Asiani** · Finance & politiques publiques · [LinkedIn](https://www.linkedin.com/in/freddy-asiani/) · [Portfolio](https://frederic-asiani.github.io/index.html)

## Contrôle qualité & périmètre / Quality review

Toutes les ventes sont appariées aux sorties fournies ; aucun stock sous seuil n’est observé dans le jeu, qui n’exerce donc pas le scénario d’alerte. Prix/coûts constants et inventaire physique absent.

[Contrôles réalisés, limites et améliorations](https://frederic-asiani.github.io/projets/04-stocks-commerce/#qualite).
