#!/usr/bin/env bash
# Re-run the BIDS conversion of figshare_collection_6429713 from sourcedata/figshare_6429713/ (converter commit f39c2bb7ec).
# usage: bash code/conversion/run.sh <deposit root (this dataset)> <new output dir> [work dir]
# Needs python 3.12 with code/conversion/requirements.txt. The converter reads the census record of the release
# (code/conversion/inputs/); reproduce.py points it at sourcedata/figshare_6429713/ instead of the campaign path
# (/voyager/ceph/groups/sdp190/bpinto/fnirs500-20261103/data/figshare_collection/6429713). Archives are staged (extracted) into the work dir. Output is a new BIDS tree; compare with this one.
set -euo pipefail
ROOT=$(cd "$1" && pwd); OUT=$2; WORK=${3:-$(mktemp -d)}
HERE=$ROOT/code/conversion
cd "$HERE/scripts"
python "$HERE/reproduce.py" --id figshare_collection_6429713 --source "$ROOT/sourcedata/figshare_6429713" --inputs "$HERE/inputs" \
  --out "$OUT" --work "$WORK" --config "fnirs_bids/configs/figshare_collection_6429713.json" --commit f39c2bb7ec
