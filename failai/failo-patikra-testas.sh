#!/usr/bin/env bash

KODAS=0


# Testas patikrina ar failas yra
if ./failo-patikra.sh REDME.md >/dev/null; then
  echo "[V] Esamo failo patikra pavyko"
else
  echo "Esamo failo patikra nepavyko"
  KODAS=$((KODAS + 1))
fi

# Testas tikrina ar pavyko testas, net neradus failo
if [[ "$KODAS" -eq 1 ]]; then
  echo "[V] Trūkstamo failo patikra pavyko"
else
  echo "Trūkstamo failo patikra nepavyko: $KODAS"
  exit 1
fi

# Išvestis
echo "Abi patikros pavyko"

