#!/usr/bin/env bash

KODAS=0


# Testas patikrina ar failas yra
if ./failo-patikra.sh REDME.md >/dev/null; then
  echo "Esamo failo patikra pavvyko"
else
  echo "Esamo failo patikra nepavyko"
  KODAS=$((KODAS + 1))
  exit 1
fi

# Testas patikrina ar failo nėra


# Išvestis
echo "Klaidos kodas: $KODAS"

