
PRAGMA foreign_keys=ON;
CREATE TABLE magasins(magasin_id INTEGER PRIMARY KEY,nom TEXT NOT NULL UNIQUE,commune TEXT NOT NULL);
CREATE TABLE fournisseurs(fournisseur_id INTEGER PRIMARY KEY,nom TEXT NOT NULL UNIQUE,delai_cible_jours INTEGER NOT NULL CHECK(delai_cible_jours > 0));
CREATE TABLE produits(produit_id INTEGER PRIMARY KEY,sku TEXT NOT NULL UNIQUE,libelle TEXT NOT NULL,categorie TEXT NOT NULL,fournisseur_id INTEGER NOT NULL,prix_achat_cent INTEGER NOT NULL CHECK(prix_achat_cent>0),prix_vente_cent INTEGER NOT NULL CHECK(prix_vente_cent>=prix_achat_cent),seuil_alerte INTEGER NOT NULL CHECK(seuil_alerte>=0),FOREIGN KEY(fournisseur_id) REFERENCES fournisseurs(fournisseur_id));
CREATE TABLE stock_initial(magasin_id INTEGER NOT NULL,produit_id INTEGER NOT NULL,quantite INTEGER NOT NULL CHECK(quantite>=0),PRIMARY KEY(magasin_id,produit_id),FOREIGN KEY(magasin_id) REFERENCES magasins(magasin_id),FOREIGN KEY(produit_id) REFERENCES produits(produit_id));
CREATE TABLE commandes_achats(commande_id INTEGER PRIMARY KEY,magasin_id INTEGER NOT NULL,fournisseur_id INTEGER NOT NULL,date_commande TEXT NOT NULL,date_reception TEXT NOT NULL,FOREIGN KEY(magasin_id) REFERENCES magasins(magasin_id),FOREIGN KEY(fournisseur_id) REFERENCES fournisseurs(fournisseur_id));
CREATE TABLE lignes_achats(commande_id INTEGER NOT NULL,produit_id INTEGER NOT NULL,quantite INTEGER NOT NULL CHECK(quantite>0),prix_achat_cent INTEGER NOT NULL CHECK(prix_achat_cent>0),PRIMARY KEY(commande_id,produit_id),FOREIGN KEY(commande_id) REFERENCES commandes_achats(commande_id),FOREIGN KEY(produit_id) REFERENCES produits(produit_id));
CREATE TABLE ventes(vente_id INTEGER PRIMARY KEY,magasin_id INTEGER NOT NULL,date_vente TEXT NOT NULL,canal TEXT NOT NULL CHECK(canal IN ('Boutique','Livraison','En ligne')),FOREIGN KEY(magasin_id) REFERENCES magasins(magasin_id));
CREATE TABLE lignes_ventes(vente_id INTEGER NOT NULL,produit_id INTEGER NOT NULL,quantite INTEGER NOT NULL CHECK(quantite>0),prix_vente_cent INTEGER NOT NULL CHECK(prix_vente_cent>0),prix_achat_cent INTEGER NOT NULL CHECK(prix_achat_cent>0),PRIMARY KEY(vente_id,produit_id),FOREIGN KEY(vente_id) REFERENCES ventes(vente_id),FOREIGN KEY(produit_id) REFERENCES produits(produit_id));
CREATE TABLE ajustements(ajustement_id INTEGER PRIMARY KEY,magasin_id INTEGER NOT NULL,produit_id INTEGER NOT NULL,date_ajustement TEXT NOT NULL,quantite_ecart INTEGER NOT NULL CHECK(quantite_ecart<>0),motif TEXT NOT NULL,FOREIGN KEY(magasin_id) REFERENCES magasins(magasin_id),FOREIGN KEY(produit_id) REFERENCES produits(produit_id));
CREATE INDEX idx_ventes_date ON ventes(date_vente);
CREATE INDEX idx_achats_reception ON commandes_achats(date_reception);
CREATE INDEX idx_lignes_ventes_produit ON lignes_ventes(produit_id);
