#!/usr/bin/env bash
# File: guessinggame.sh

# Critère 1: Une fonction
function ask_user_guess {
    echo "À votre avis, combien de fichiers y a-t-il dans le répertoire actuel ?"
    echo "Entrez votre estimation :"
    read guess
}

# Calculer le vrai nombre de fichiers (en excluant les dossiers cachés si nécessaire)
# On utilise 'ls -1' pour lister un fichier par ligne et 'wc -l' pour compter.
correct_count=$(ls -1 | wc -l)

# Message de bienvenue
echo "Bienvenue dans le jeu de devinettes !"
echo "-----------------------------------"

# Appeler la fonction une première fois
ask_user_guess

# Critère 2: Une boucle (while)
# Tant que la réponse de l'utilisateur n'est pas égale au bon nombre
while [[ $guess -ne $correct_count ]]
do
    # Critère 3: Une instruction if
    if [[ $guess -lt $correct_count ]]
    then
        echo "Votre estimation est trop basse... Essayez encore."
        echo "" # Ligne vide pour la lisibilité
    elif [[ $guess -gt $correct_count ]]
    then
        echo "Votre estimation est trop haute... Essayez encore."
        echo ""
    else
        # Ce cas ne devrait pas arriver dans la boucle, mais c'est une sécurité
        echo "Erreur de saisie."
    fi
    
    # Redemander à l'utilisateur s'il s'est trompé
    ask_user_guess
done

# Si la boucle se termine, c'est que l'utilisateur a trouvé
echo "Félicitations ! Vous avez trouvé le bon nombre de fichiers : $correct_count"
echo "Fin du programme."
