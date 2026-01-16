#!/bin/bash
# Script professionnel pour déployer platform-crud sur GitHub

# ==========================
# CONFIGURATION
# ==========================
GITHUB_USER="khalidPro2025"      # Remplace par ton nom d'utilisateur GitHub
REPO_NAME="platform-crud"               # Nom du repo GitHub
BRANCH="main"                           # Branche par défaut
COMMIT_MESSAGE="Initial commit - platform-crud"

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
check_command curl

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
# CRÉATION DU REPO GITHUB
# ==========================
echo "Création du dépôt GitHub via API..."
REPO_EXISTS=$(curl -s -o /dev/null -w "%{http_code}" \
    -u "$GITHUB_USER" \
    https://api.github.com/repos/$GITHUB_USER/$REPO_NAME)

if [ "$REPO_EXISTS" -eq 404 ]; then
    curl -s -u "$GITHUB_USER" https://api.github.com/user/repos -d "{\"name\":\"$REPO_NAME\"}" \
    && echo "Dépôt GitHub créé avec succès."
else
    echo "Le dépôt GitHub existe déjà."
fi

# ==========================
# PUSH VERS GITHUB
# ==========================
echo "Ajout du remote et push..."
git remote add origin https://github.com/$GITHUB_USER/$REPO_NAME.git 2>/dev/null
git branch -M $BRANCH
git push -u origin $BRANCH

echo "Déploiement terminé avec succès !"
