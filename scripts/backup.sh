#!/bin/bash

# Script de sauvegarde automatique
# À configurer via une tâche Cron (crontab -e)

BACKUP_DIR="/var/backups/mon-app"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
APP_DIR="/var/www/mon-app"

# Créer le dossier de backup s'il n'existe pas
mkdir -p $BACKUP_DIR

echo "Début de la sauvegarde : $DATE"

# Archiver les fichiers importants (.env, sources)
tar -czf $BACKUP_DIR/backup_$DATE.tar.gz -C $APP_DIR . --exclude="node_modules"

# Optionnel : Rotation des sauvegardes (garder les 7 dernières)
find $BACKUP_DIR -type f -mtime +7 -name "*.tar.gz" -delete

echo "Sauvegarde terminée."
