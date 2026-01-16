#!/bin/bash
# Script professionnel pour déployer platform-crud sur GitHub via SSH

# ==========================
# CONFIGURATION
# ==========================
GITHUB_USER="khalidPro2025"      # Ton nom d'utilisateur GitHub
REPO_NAME="platform-crud"        # Nom du repo GitHub
BRANCH="main"                    # Branche par défaut
COMMIT_MESSAGE="Initial commit - platform-crud"

# URL SSH pour GitHub
SSH_URL="git@github.com:$GITHUB_USER/$REPO_NAME.git"

# ==========================
# FONCTIONS
# ==========================
function check_command {
    command -v $1 >/dev/null 2>&1 || { echo >&2 "Erreur : $1 n'est pas installé."; exit 1; }
}

# ==========================
# VÉRIFICATION DES COMMANDES
# ==========================
check_command git
check_command ssh

# Vérifie si la clé SSH fonctionne
ssh -T git@github.com 2>/dev/null | grep -q "successfully authenticated" || echo "Attention : vérifie ta clé SSH GitHub !"

# ==========================
# INITIALISATION DU DÉPÔT LOCAL
# ==========================
if [ ! -d ".git" ]; then
    echo "Initialisation du dépôt Git local..."
    git init
else
    echo "Dépôt Git déjà initialisé."
fi

git checkout -B $BRANCH

# ==========================
# AJOUT DES FICHIERS
# ==========================
echo "Ajout des fichiers..."
git add .

# ==========================
# COMMIT INITIAL
# ==========================
echo "Création du commit..."
git commit -m "$COMMIT_MESSAGE"

# ==========================
# AJOUT DU REMOTE ET PUSH
# ==========================
if git remote | grep -q origin; then
    echo "Remote origin déjà configuré."
else
    echo "Ajout du remote SSH..."
    git remote add origin $SSH_URL
fi

echo "Push vers GitHub..."
git push -u origin $BRANCH

echo "Déploiement terminé avec succès !"
