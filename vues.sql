
CREATE VIEW IF NOT EXISTS v_stock_actuel AS
WITH mouvements AS (
 SELECT magasin_id, produit_id, quantite AS variation FROM stock_initial
 UNION ALL SELECT ca.magasin_id, la.produit_id, la.quantite FROM commandes_achats ca JOIN lignes_achats la USING (commande_id)
 UNION ALL SELECT v.magasin_id, lv.produit_id, -lv.quantite FROM ventes v JOIN lignes_ventes lv USING (vente_id)
 UNION ALL SELECT magasin_id, produit_id, quantite_ecart FROM ajustements
)
SELECT magasin_id,produit_id,SUM(variation) AS stock_unites FROM mouvements GROUP BY magasin_id, produit_id;
