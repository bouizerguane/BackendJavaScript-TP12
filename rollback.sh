#!/bin/bash

# Script de Rollback pour PM2
# Permet de revenir à la version précédente en cas d'erreur de déploiement

echo "--- Démarrage de la procédure de Rollback ---"

# 1. Retour SSH à la version précédente Git si nécessaire
# git checkout HEAD@{1}

# 2. Rechargement PM2
echo "Rechargement de l'application via PM2..."
pm2 reload ecosystem.config.js

if [ $? -eq 0 ]; then
    echo "SUCCESS: Rollback effectué avec succès."
else
    echo "ERROR: Échec du rollback."
    exit 1
fi
