#!/usr/bin/env bash

KODAS=0
PAVYKO=0
NEPAVYKO=0

# Testuojam ar randa failus per projekto-tikrinimas skripta
./projekto-tikrinimas.sh projektas README.md config.txt >/dev/null || KODAS=$?
if [[ "$KODAS" -eq 0 ]]; then
  echo "✅ Abu failai projekte yra"
  PAVYKO=$((PAVYKO + 1))
else
  echo "❌ Projekto patikra nepavyko: kodas $KODAS"
  NEPAVYKO=$((NEPAVYKO + 1))
  exit 1
fi

# Testuojam ar tikrina kai aplankalo nėra
./projekto-tikrinimas.sh projektas-neegzistuoja README.md config.txt >/dev/null || KODAS=$?
if [[ "$KODAS" -eq 1 ]]; then
  echo "✅ Neegistuojančio projekto patikra pavyko"
  PAVYKO=$((PAVYKO + 1))
else
  echo "❌ Neegzistuojančio projekto patikra nepavyko: kodas $KODAS"
  NEPAVYKO=$((NEPAVYKO + 1))
  exit 1
fi

echo "Pavyko atlikti: $PAVYKO iš $((PAVYKO + NEPAVYKO))"
