#!/usr/bin/env bash

KODAS=0


# Testas patikrina ar failas yra
./failo-patikra.sh README.md >/dev/null || KODAS=$?
if [[ "$KODAS" -eq 0 ]] ; then
  echo "[V] Esamo failo patikra pavyko"
else
  echo "Esamo failo patikra nepavyko"
  exit 1
fi

# Testas patikrina ar failo nėra
./failo-patikra.sh REDME.md >/dev/null || KODAS=$?
echo $KODAS
if [[ "$KODAS" -eq 1 ]] ; then
  echo "[V] Trūkstamo failo patikra pavyko"
else
  echo "[V] Trūkstamo failo patikra nepavyko"
  exit 1
fi

# Išvestis
echo "Abi patikros pavyko"

