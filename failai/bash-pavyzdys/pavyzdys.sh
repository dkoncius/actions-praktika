#!/usr/bin/env bash

if [[ -f "$1" ]]; then
  echo "Aplankalas yra"
  exit 0
else
  echo "Aplanko nėra"
  exit 1
fi
