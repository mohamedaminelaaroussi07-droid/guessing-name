#!/usr/bin/env bash
# guessinggame.sh : devinez le nombre de fichiers dans le répertoire actuel

# Fonction qui compte les fichiers du répertoire actuel
function count_files {
  ls -1 | wc -l | tr -d ' '
}

# Fonction qui vérifie que la saisie est un entier positif
function is_number {
  [[ $1 =~ ^[0-9]+$ ]]
}

correct=$(count_files)
guess=-1

echo "Bienvenue dans le jeu de devinettes !"

while [[ $guess -ne $correct ]]
do
  echo "Combien de fichiers se trouvent dans le répertoire actuel ?"
  read -p "Votre réponse : " guess

  if ! is_number "$guess"
  then
    echo "Veuillez entrer un nombre entier positif."
    guess=-1
  elif [[ $guess -lt $correct ]]
  then
    echo "Trop bas ! Essayez encore."
  elif [[ $guess -gt $correct ]]
  then
    echo "Trop haut ! Essayez encore."
  fi
done

echo "Félicitations ! Il y a bien $correct fichier(s) dans ce répertoire."
