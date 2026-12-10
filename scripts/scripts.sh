#!/bin/bash

jq -r '
  (.[0] | keys) as $keys |
  $keys,
  (.[] | [.[]])
  | @csv
' data/raw/gabungan.json > data/clean/gabungan.csv

echo "Konversi JSON ke CSV berhasil!"
