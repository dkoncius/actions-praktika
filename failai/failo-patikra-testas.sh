#!/usr/bin/env bash

KODAS=0


# Testas patikrina ar failas yra
if ./failo-patikra.sh README.md >/dev/null; then
  echo "[V] Esamo failo patikra pavyko"
else
  echo "Esamo failo patikra nepavyko"
  KODAS=$((KODAS + 1))
fi

# Testas patikrina ar failo nėra
if ./failo-patikra.sh REDME.md >/dev/null; then
  echo "[V] Trūkstamo failo patikra pavyko"
else
  echo "[V] Trūkstamo failo patikra nepavyko"
  KODAS=$((KODAS + 1)) 
  exit 1
fi

# Išvestis
echo "Abi patikros pavyko"

