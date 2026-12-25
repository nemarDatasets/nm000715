#!/usr/bin/env bash
set -euo pipefail
: "${SOURCE_DIR:?set SOURCE_DIR to a folder holding the files downloaded from the upstream record}"
: "${INPUTS_DIR:?set INPUTS_DIR to a folder holding census_row.json and plan_row.json}"
ROOT=$(cd "$1" && pwd)
PY=${PYTHON:-python}
OUT=$("$PY" -c 'import os,sys;print(os.path.abspath(sys.argv[1]))' "$2")
WORK=$("$PY" -c 'import os,sys;print(os.path.abspath(sys.argv[1]))' "${3:-$(mktemp -d)}")
HERE=$ROOT/code/conversion
cd "$HERE/scripts"
"$PY" "$HERE/reproduce.py" --id figshare_collection_6429713 --source "$SOURCE_DIR" --inputs "$INPUTS_DIR" \
  --out "$OUT" --work "$WORK" --config "fnirs_bids/configs/figshare_collection_6429713.json" --commit 2f8dfbcdfb
