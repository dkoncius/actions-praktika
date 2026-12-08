#!/usr/bin/env bash

# Parodyk pakeitimus; jei komanda nepavyksta, sustok.
git status || exit 1

# Paprašyk commit žinutės.
read -r -p "Įrašyk commit žinutę: " commit_message

# Pridėk, išsaugok ir išsiųsk pakeitimus.
git add . && git commit -m "$commit_message" && git push
