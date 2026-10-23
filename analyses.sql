-- 8 analyses reproductibles dans SQLite. Exécuter schema.sql + import ou utiliser la base .sqlite fournie.
-- Données 100% synthétiques. Prix stockés en CENTIMES USD pour limiter les arrondis.

-- 01 · Stock disponible par magasin et article
SELECT m.nom AS magasin,p.sku,p.libelle,st.stock_unites,p.seuil_alerte,
 CASE WHEN st.stock_unites <= p.seuil_alerte THEN 'À réapprovisionner' ELSE 'OK' END AS statut
 FROM v_stock_actuel st JOIN produits p USING(produit_id) JOIN magasins m USING(magasin_id)
 ORDER BY st.stock_unites ASC, m.magasin_id,p.sku LIMIT 25;

-- 02 · Réapprovisionnement prioritaire
SELECT m.nom AS magasin,p.sku,st.stock_unites,p.seuil_alerte,
 MAX(0, 2*p.seuil_alerte - st.stock_unites) AS quantite_suggeree
 FROM v_stock_actuel st JOIN produits p USING(produit_id) JOIN magasins m USING(magasin_id)
 WHERE st.stock_unites <= p.seuil_alerte ORDER BY quantite_suggeree DESC, magasin,p.sku LIMIT 20;

-- 03 · Chiffre d’affaires et marge brute mensuels
SELECT strftime('%Y-%m',v.date_vente) AS mois,
 ROUND(SUM(lv.quantite*lv.prix_vente_cent)/100.0,2) AS ca_usd,
 ROUND(SUM(lv.quantite*(lv.prix_vente_cent-lv.prix_achat_cent))/100.0,2) AS marge_brute_usd,
 ROUND(100.0*SUM(lv.quantite*(lv.prix_vente_cent-lv.prix_achat_cent))/NULLIF(SUM(lv.quantite*lv.prix_vente_cent),0),2) AS taux_marge_pct
 FROM ventes v JOIN lignes_ventes lv USING(vente_id)
 GROUP BY mois ORDER BY mois;

-- 04 · Produits ABC selon contribution au chiffre d’affaires
WITH revenu AS (
 SELECT p.sku,p.libelle,SUM(lv.quantite*lv.prix_vente_cent)/100.0 AS ca_usd
 FROM produits p JOIN lignes_ventes lv USING(produit_id) GROUP BY p.produit_id
), classement AS (
 SELECT *,SUM(ca_usd) OVER (ORDER BY ca_usd DESC, sku ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumule,
 SUM(ca_usd) OVER () AS total FROM revenu
)
SELECT sku, libelle,ROUND(ca_usd,2) AS ca_usd,ROUND(100.0*cumule/NULLIF(total,0),2) AS part_cumule_pct,
 CASE WHEN (cumule-ca_usd)/NULLIF(total,0) < 0.8 THEN 'A' WHEN (cumule-ca_usd)/NULLIF(total,0) < 0.95 THEN 'B' ELSE 'C' END AS classe
 FROM classement ORDER BY ca_usd DESC,sku LIMIT 25;

-- 05 · Analyse des écarts de stock
SELECT m.nom AS magasin, a.motif,COUNT(*) AS operations,
 SUM(a.quantite_ecart) AS unites_net,ROUND(SUM(a.quantite_ecart*p.prix_achat_cent)/100.0,2) AS valeur_cout_usd
 FROM ajustements a JOIN magasins m USING(magasin_id) JOIN produits p USING(produit_id)
 GROUP BY m.nom,a.motif ORDER BY m.nom;

-- 06 · Chiffre d’affaires et marge par canal
SELECT v.canal,COUNT(DISTINCT v.vente_id) AS tickets,
 ROUND(SUM(lv.quantite*lv.prix_vente_cent)/100.0,2) AS ca_usd,
 ROUND(SUM(lv.quantite*(lv.prix_vente_cent-lv.prix_achat_cent))/100.0,2) AS marge_brute_usd
 FROM ventes v JOIN lignes_ventes lv USING(vente_id)
 GROUP BY v.canal ORDER BY ca_usd DESC;

-- 07 · Délais fournisseurs : commande vers réception
SELECT f.nom AS fournisseur,COUNT(*) AS commandes,
 ROUND(AVG(julianday(ca.date_reception)-julianday(ca.date_commande)),1) AS delai_moyen_jours,
 f.delai_cible_jours AS delai_cible_jours
 FROM commandes_achats ca JOIN fournisseurs f USING(fournisseur_id)
 GROUP BY f.fournisseur_id ORDER BY delai_moyen_jours DESC;

-- 08 · Couverture de stock estimée sur ventes 90 derniers jours
WITH ventes_90 AS (
 SELECT v.magasin_id,lv.produit_id,SUM(lv.quantite) AS sorties_90
 FROM ventes v JOIN lignes_ventes lv USING(vente_id)
 WHERE v.date_vente >= '2026-07-03' AND v.date_vente <= '2026-09-30'
 GROUP BY v.magasin_id,lv.produit_id
)
SELECT m.nom AS magasin,p.sku,st.stock_unites,COALESCE(v90.sorties_90,0) AS ventes_90j,
 CASE WHEN v90.sorties_90 > 0 THEN ROUND(st.stock_unites*90.0/v90.sorties_90,1) ELSE NULL END AS jours_couverture
 FROM v_stock_actuel st JOIN magasins m USING(magasin_id) JOIN produits p USING(produit_id)
 LEFT JOIN ventes_90 v90 USING(magasin_id,produit_id)
 WHERE v90.sorties_90 > 0 ORDER BY jours_couverture,magasin,p.sku LIMIT 25;
