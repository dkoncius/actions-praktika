#!/usr/bin/env bash

# Jei ne git repozitorija, sustok.
git status || exit 1

# Jei nėra pakeitimų, sustok ir neprašyk žinutės.
if [[ -z "$(git status --porcelain)" ]]; then
  echo "Nėra pakeitimų."
  exit 0
fi

# Paprašyk žinutės ir išsiųsk pakeitimus.
read -r -p "Įrašyk commit žinutę: " commit_message
git add . && git commit -m "$commit_message" && git push
