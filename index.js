/**
 * Point d'entrée principal de l'application
 * Configuration du serveur Express et des routes
 */

require('dotenv').config();
const express = require('express');
const path = require('path');
const app = express();

// Définition du port (par défaut 3000)
const PORT = process.env.PORT || 3000;

// Middleware pour parser le JSON
app.use(express.json());

// Service des fichiers statiques (Frontend)
app.use(express.static(path.join(__dirname, 'public')));

/**
 * Gestionnaire de la route principale
 * Retourne les informations de base de l'API
 */
const obtenirInfosAPI = (req, res) => {
  res.json({
    message: 'API en production - État Stable',
    environnement: process.env.NODE_ENV || 'développement',
    horodatage: new Date().toISOString()
  });
};

/**
 * Vérification de l'état de santé du serveur
 */
const verifierSante = (req, res) => {
  res.json({ statut: 'opérationnel', uptime: process.uptime() });
};

// Définition des routes
app.get('/api/info', obtenirInfosAPI);
app.get('/api/sante', verifierSante);

// Démarrage du serveur web
app.listen(PORT, () => {
  console.log(`[SERVEUR] Démarré sur le port ${PORT}`);
  console.log(`[MODE] ${process.env.NODE_ENV || 'développement'}`);
});

