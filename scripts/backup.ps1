# Script de sauvegarde automatique (PowerShell)
# À configurer via le Planificateur de tâches Windows

$BACKUP_DIR = "C:\backups\mon-app"
$DATE = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$APP_DIR = Get-Location

# Créer le dossier de backup s'il n'existe pas
if (!(Test-Path $BACKUP_DIR)) {
    New-Item -ItemType Directory -Path $BACKUP_DIR
}

Write-Host "Début de la sauvegarde : $DATE" -ForegroundColor Cyan

$ARCHIVE_NAME = "$BACKUP_DIR\backup_$DATE.zip"

# Archiver les fichiers (exclure node_modules)
Compress-Archive -Path "$APP_DIR\*" -DestinationPath $ARCHIVE_NAME -Force

Write-Host "Sauvegarde terminée : $ARCHIVE_NAME" -ForegroundColor Green

# Optionnel : Rotation des sauvegardes (garder les 7 dernières)
Get-ChildItem $BACKUP_DIR -Filter "*.zip" | Where-Object { $_.CreationTime -lt (Get-Date).AddDays(-7) } | Remove-Item
