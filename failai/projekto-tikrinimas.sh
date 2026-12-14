#!/usr/bin/env bash


if [[ "$#" -ne 3 ]]; then
  echo "Naudojimas: $0 <aplankalas> <failas1> <failas2>"
  exit 1
fi



if [[ -d "$1" && -f "$1/$2" && -f "$1/$3" ]]; then
  echo "Projektas paruoštas"
  exit 0
else
  echo "Trūksta projekto aplankalo arba failų"
  exit 1
fi
