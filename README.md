# Documentation d'Installation - TP12 (Environnement Windows)

Ce projet est une application Node.js optimisée pour la production avec une interface de monitoring. Ce guide explique comment l'installer et le configurer sur Windows.

## 🚀 Étapes de Configuration sur Windows

### 1. Prérequis
- **Node.js** : Téléchargez et installez la version LTS depuis [nodejs.org](https://nodejs.org/).
- **Git** : Téléchargez et installez [Git for Windows](https://git-scm.com/).
- **PM2** : Pour la gestion des processus en arrière-plan.
  ```powershell
  npm install -g pm2
  ```

### 2. Configuration du Projet
1. Ouvrez un terminal (PowerShell ou Command Prompt) en tant qu'administrateur.
2. Clonez le projet ou décompressez l'archive dans votre dossier de travail (ex: `C:\apps\mon-app`).
3. Installez les dépendances :
   ```powershell
   npm install --production
   ```

### 3. Lancement avec PM2
Pour démarrer l'application et s'assurer qu'elle tourne en cluster :
```powershell
pm2 start ecosystem.config.js
```
Pour voir le statut :
```powershell
pm2 status
```

### 4. Sécurité (Pare-feu Windows)
Pour autoriser le trafic sur le port 3000 :
1. Recherchez "Pare-feu Windows avec fonctions avancées de sécurité".
2. Dans "Règles de trafic entrant", créez une "Nouvelle règle".
3. Choisissez "Port", entrez `3000`, et autorisez la connexion.

### 5. Reverse Proxy (Optionnel - IIS ou Nginx Windows)
- **IIS** : Utilisez le module "Application Request Routing (ARR)" et "URL Rewrite" pour rediriger le trafic du port 80 vers `http://localhost:3000`.
- **Nginx** : Téléchargez la version Windows de Nginx, et modifiez le `nginx.conf` pour inclure le `proxy_pass`.

## 🛠 Outils de Maintenance (Bash sur Windows)
Si vous avez installé **Git for Windows**, vous pouvez utiliser les scripts fournis via le terminal "Git Bash" :
- **Rollback** : `./rollback.sh` (nécessite Git Bash).
- **Sauvegarde** : `./scripts/backup.sh` (nécessite Git Bash).

## 💻 Interface de Monitoring
Une fois le serveur démarré, ouvrez votre navigateur sur `http://localhost:3000` pour voir le tableau de bord de production.

