#!/usr/bin/env bash

function count_files {
    ls -1 | wc -l
}

target=$(count_files)
guess=-1

echo "Combien de fichiers se trouvent dans le repertoire actuel ?"

while [[ "$guess" -ne "$target" ]]; do
    read -r -p "Votre estimation : " guess

    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Veuillez entrer un nombre entier valide."
    elif [[ "$guess" -lt "$target" ]]; then
        echo "Trop bas ! Essayez encore."
    elif [[ "$guess" -gt "$target" ]]; then
        echo "Trop haut ! Essayez encore."
    else
        echo "Felicitations ! Vous avez trouve le bon nombre de fichiers."
    fi
done