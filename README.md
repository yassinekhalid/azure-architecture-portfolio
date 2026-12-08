# Azure Architecture Portfolio — Yassine KHALID
Parcours Architecte Solutions Azure + IA · AZ-104, AZ-305 · DevOps (AKS, Terraform, CI/CD)

## Architecture cible
Landing zone de l'entreprise fictive **Miyco** : une platform landing zone et trois workload landing zones, conformes au Cloud Adoption Framework.

![Landing zone cible Miyco](docs/diagrams/alz-target-architecture.drawio.svg)

## Projets
| Projet | Sujet | Statut |
|---|---|---|
| [01-platform-foundation](01-platform-foundation) | Gouvernance, identité, hub-and-spoke, DNS privé | En cours |
| 02-cloud-native-app | Container Apps, données, API Management, Private Endpoints | À venir |
| 03-secure-rag-platform | RAG sécurisé avec Foundry et Azure AI Search | À venir |
| 04-multi-agent-system | Agents, MCP, prêt pour la production | À venir |

Chaque projet contient le code Terraform, un HLD, des ADR et un guide de dépannage.

## Décisions d'architecture
| ADR | Décision |
|---|---|
| [0001](docs/adr/0001-terraform-state-backend.md) | Backend du state Terraform : Azure Storage, Entra ID uniquement, OIDC en CI |
| [0002](docs/adr/0002-management-group-hierarchy.md) | Hiérarchie de management groups et placement des charges de travail |

## Garde-fous
- **FinOps** : budget mensuel de 5 € avec alertes à 50 %, 80 %, 100 % et sur la prévision ([00-finops](00-finops)).
- **Sécurité** : aucun secret dans le dépôt, state Terraform accessible uniquement via Entra ID.