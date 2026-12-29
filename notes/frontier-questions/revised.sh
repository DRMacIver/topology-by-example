#!/usr/bin/env bash
# From the repository root. The first directory holds the original five
# searches through the graph stage of search.sh. Use a fresh second directory.
#   revised.sh BASE OUT expand-mine expand-rank target-mine target-rank sweep short-mine
set -euo pipefail
base=${1:?expected the five original searches}
out=${2:?expected a working directory for the revised searches}
shift 2
(( $# )) || { echo 'Choose one or more stages.' >&2; exit 2; }
here=notes/frontier-questions
source "$here/additional-anchors.sh"
bin=rust/target/release/tbe-frontier
pool=(--pool "$base/pool.bin")
inputs=("${pool[@]}" --kb "$base/kb.json")
earlier="$base/combined.bin,$base/wide.bin,$base/plus.bin,$base/balance.bin,$base/prospect.bin"
export RAYON_NUM_THREADS=${RAYON_NUM_THREADS:-2}
mkdir -p "$out"

mine() {
    local batch=$1 k=$2 flag
    case $k in
        4) flag=--anchors ;;
        5) flag=--anchor-pairs ;;
        6) flag=--anchor-triples ;;
        *) echo "Invalid arity $k" >&2; exit 2 ;;
    esac
    "$bin" mine "${pool[@]}" --no-any-1miss --zero-compat-cov 340 --exclude-lits "$3" \
        --min-arity "$k" --max-arity "$k" "$flag" "$4" --out "$out/$batch-$k.bin"
}

# Each input is smaller than the per-file limit. Use the full set union.
rank() {
    local batch=$1 mined=$2 previous=$3 model=$4 limit=$5 props=$6 pairs=$7
    "$bin" sample-mined --mined "$mined" --per-file 10000000 --seed 1773 \
        --out "$out/$batch-all.bin"
    "$bin" rank-units "${pool[@]}" --mined "$out/$batch-all.bin" --exclude-mined "$previous" \
        --holdout "$base/extended-exclusions.json" --model-json "$here/$model.json" \
        --limit "$limit" --property-cap "$props" --pair-cap "$pairs" --out "$out/$batch.bin"
}

for stage in "$@"; do
    echo "Starting $stage"
    case $stage in
        short-mine)
            .venv/bin/python "$here/short.py" "$base" "$out/short" --binary "$bin"
            ;;
        expand-mine)
            mine expand 6 "$EXPAND_OMIT" "$EXPAND_6"
            mine expand 5 "$EXPAND_OMIT" "$EXPAND_5"
            mine expand 4 "$EXPAND_OMIT" "$EXPAND_4"
            ;;
        expand-rank)
            rank expand "$out/expand-6.bin,$out/expand-5.bin,$out/expand-4.bin" \
                "$earlier" first-update 350000 37000 4900
            ;;
        target-mine)
            mine target 6 "$TARGET_OMIT" "$TARGET_6"
            mine target 5 "$TARGET_OMIT" "$TARGET_5"
            ;;
        target-rank)
            rank target "$out/target-6.bin,$out/target-5.bin" \
                "$earlier,$out/expand.bin" second-update 320000 34000 4000
            ;;
        sweep|sweep-stream)
            mode=()
            if [[ $stage == sweep-stream ]]; then
                mode+=(--stream)
            fi
            "$bin" sweep-mined "${inputs[@]}" "${mode[@]}" --mined "$out/expand.bin,$out/target.bin" \
                --out-dir "$out/unhit"
            ;;
        *)
            echo "Unknown stage $stage" >&2
            exit 2
            ;;
    esac
done

# Written by Codex (OpenAI's AI model) under the direction of David R. MacIver.
