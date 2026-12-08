#!/usr/bin/env bash

# Parodyti pakeitimus
git status

# Patikrinti ar yra pakeitimų
if [[ -z "$(git status --porcelain)" ]]; then
  echo "Nėra pakeitimų."
  exit 0
fi

# Ar norime tęsti?
read -r -p "Ar tęsti? (taip/ne): " atsakymas

# Jei atsakymas ne "taip", sustok
if [[ "$atsakymas" != "taip" ]]; then
  echo "Sustabdyta"
  exit 0
fi

# Paprašyti įrašyti žinutę
commit_message=$1
if [[ -z "$commit_message" ]]; then
  read -r -p "Įrašyk commit žinutę: " commit_message
fi

# Pridėk atnaujinimus ir išsiųsk pakeitimus
git add . && git commit -m "$commit_message" && git push
