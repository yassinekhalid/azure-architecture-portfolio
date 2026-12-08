#!/usr/bin/env bash
set -euo pipefail

LOCATION="francecentral"
RG="rg-tfstate-prd-frc-001"
SA="sttfstate$(openssl rand -hex 3)"   # 3 à 24 caractères, minuscules et chiffres
CONTAINER="tfstate"
ME=$(az ad signed-in-user show --query id -o tsv)

az group create -n "$RG" -l "$LOCATION" \
  --tags owner=yassine.khalid project=portfolio env=prd managedBy=cli

az storage account create -n "$SA" -g "$RG" -l "$LOCATION" \
  --sku Standard_LRS --kind StorageV2 \
  --min-tls-version TLS1_2 \
  --allow-blob-public-access false \
  --allow-shared-key-access false \
  --https-only true

# Versioning + corbeille : pour récupérer un state corrompu ou supprimé
az storage account blob-service-properties update -n "$SA" -g "$RG" \
  --enable-versioning true \
  --enable-delete-retention true --delete-retention-days 30 \
  --enable-container-delete-retention true --container-delete-retention-days 30

SA_ID=$(az storage account show -n "$SA" -g "$RG" --query id -o tsv)

# Droit temporaire sur le compte pour pouvoir créer le conteneur
az role assignment create --assignee "$ME" \
  --role "Storage Blob Data Contributor" --scope "$SA_ID"
sleep 45   # propagation RBAC
az storage container create -n "$CONTAINER" --account-name "$SA" --auth-mode login

# Verrou anti-suppression sur le groupe de ressources
az lock create -n lock-tfstate -g "$RG" --lock-type CanNotDelete

echo "Backend prêt : storage_account_name=$SA container_name=$CONTAINER"
echo "Scope du conteneur pour la CI : $SA_ID/blobServices/default/containers/$CONTAINER"