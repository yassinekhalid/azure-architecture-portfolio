# ADR-0002 — Hiérarchie de management groups et placement des charges de travail

- Statut : Accepté
- Date : 2026-12-08
- Décideur : Yassine KHALID
- Schéma : [docs/diagrams/alz-target-architecture.drawio.svg](../diagrams/alz-target-architecture.drawio.svg)

## Contexte
Miyco dispose d'un seul tenant Microsoft Entra
et d'une région principale, France Central. Elle doit héberger trois charges de travail
(projets 02, 03 et 04) sur un socle commun gouverné (projet 01).

## Décision
1. **Hiérarchie de référence ALZ** : Tenant root group > Intermediate root `miyco` >
   Platform (Management, Connectivity, Identity, Security), Workload landing zones
   (Internal « Corp », Online, Local), Sandbox, Decommissioned.
2. **Une platform landing zone**, avec un abonnement par fonction centrale.
3. **Une workload landing zone par charge de travail.** Les environnements (dev, prod) sont
   des abonnements distincts dans le même management group, pas des management groups.
4. **Placement des charges de travail** :

   | Charge | Management group | Justification |
   |---|---|---|
   | 02 – Application cloud-native | Internal (« Corp ») | Utilisateurs internes, accès aux données via Private Endpoints et au réseau via le hub |
   | 03 – Plateforme RAG | Internal (« Corp ») | Données internes sensibles, aucun accès public |
   | 04 – Système multi-agents | Internal (« Corp ») | Agents qui appellent des systèmes internes (outils MCP) |

5. **Identity reste vide** pour l'instant : aucun AD DS n'est nécessaire, toutes les
   charges utilisent Microsoft Entra ID et des identités managées.
6. **Online et Local** sont créés mais vides, pour accueillir plus tard une charge exposée
   à Internet ou des clusters Azure Local sur site.

## Conséquences
+ Les policies Corp (accès public PaaS interdit, pas d'IP publique, Private Endpoints liés
  aux zones DNS du hub) imposent le réseau privé à toutes les charges IA.
+ Les environnements séparés par abonnement isolent les coûts et le rayon d'impact.
- Si l'application 02 devait un jour servir des clients externes, il faudra soit l'exposer
  via un point d'entrée contrôlé depuis Corp, soit la déplacer sous Online (et réévaluer
  les policies héritées).

## Compromis assumé pour le lab
Pour des raisons de coût, le portfolio est déployé dans **un seul abonnement** (Sandbox).
Les abonnements du schéma y sont simulés par des **resource groups** (`rg-connectivity`,
`rg-rag-prd`…). Le schéma décrit l'architecture cible ; le code Terraform est écrit pour
pouvoir passer à de vrais abonnements en changeant uniquement les providers.

## Sources
- [Qu'est-ce qu'une zone d'atterrissage Azure ? (CAF)](https://learn.microsoft.com/fr-fr/azure/cloud-adoption-framework/ready/landing-zone/)
- [Management groups des landing zones (CAF)](https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/ready/landing-zone/design-area/resource-org-management-groups)
- [Policies attribuées par défaut (ALZ)](https://azure.github.io/Azure-Landing-Zones/policy/policyassignments/)
