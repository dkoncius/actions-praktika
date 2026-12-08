#!/usr/bin/env bash

# Parodyti pakeitimus
git status

# Paprašyti įrašyti žinutę
read -r -p "Įrašyk commit žinutę: " commit_message

# Pridėk atnaujinimus ir išsiųsk pakeitimus
git add . && git commit -m "$commit_message" && git push
