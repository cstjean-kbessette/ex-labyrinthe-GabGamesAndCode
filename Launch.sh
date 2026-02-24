#!/bin/bash

# Ma config pour ASP.net Linux...

clear

echo "Launching..."

# Je détermine le dossier où se trouve le script Launch.sh
SCRIPT_DIR=$(dirname "$(readlink -f "$0")")

# Je déplace à la racine du projet (là où est le script)
cd "$SCRIPT_DIR"

# Ça détecte automatiquement le premier dossier contenant un .csproj
PROJECT_DIR=$(find . -maxdepth 2 -name "*.csproj" -exec dirname {} \;)

if [ -z "$PROJECT_DIR" ]; then
    echo "Erreur : Aucun projet C# trouvé !"
    exit 1
fi

# On entre dans le dossier du projet et je lance le projet
cd "$PROJECT_DIR"
/usr/bin/dotnet run