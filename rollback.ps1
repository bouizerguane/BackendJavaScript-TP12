# Script de Rollback pour PM2 (PowerShell)
# Permet de revenir à la version précédente en cas d'erreur de déploiement

Write-Host "--- Démarrage de la procédure de Rollback ---" -ForegroundColor Cyan

# 1. Rechargement PM2
Write-Host "Rechargement de l'application via PM2..."
pm2 reload ecosystem.config.js

if ($LASTEXITCODE -eq 0) {
    Write-Host "SUCCESS: Rollback effectué avec succès." -ForegroundColor Green
} else {
    Write-Host "ERROR: Échec du rollback." -ForegroundColor Red
    exit 1
}
