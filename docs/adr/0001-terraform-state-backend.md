# ADR-0001 — Backend du state Terraform

- Statut : Accepté
- Date : 2026-12-07
- Décideur : Yassine KHALID

## Contexte
Les projets 01 à 04 sont déployés par Terraform depuis un poste local et depuis
GitHub Actions. Le state contient des données sensibles : il doit être partagé,
verrouillé et récupérable.

## Options étudiées
1. Azure Blob Storage, verrouillage natif, authentification Entra ID
2. HCP Terraform (Terraform Cloud)
3. State local commité ou partagé à la main

## Décision
Option 1. Un Storage Account dédié, avec :
- accès Entra ID uniquement (clés partagées désactivées) ;
- versioning et corbeille sur 30 jours ;
- verrou CanNotDelete ;
- un fichier de state par projet (clé `<dossier>.tfstate`).
En CI, GitHub Actions s'authentifie en OIDC (workload identity federation), sans
aucun secret, avec le rôle Storage Blob Data Contributor limité au conteneur.

## Conséquences
+ Natif Azure, coût négligeable, aucun secret à faire tourner.
+ Un state corrompu se récupère grâce au versioning.
- Le bootstrap est fait en CLI, hors Terraform (documenté dans /bootstrap).
- En entreprise : ajouter un Private Endpoint et séparer les states par
  landing zone et par équipe (rayon d'impact, moindre privilège).

## Alternatives écartées
- HCP Terraform : dépendance SaaS supplémentaire ; à reconsidérer si on a besoin
  de policy-as-code intégrée.
- State local : pas de verrouillage, pas de partage, risque de perte.