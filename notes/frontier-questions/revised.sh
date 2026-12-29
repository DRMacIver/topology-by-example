#!/usr/bin/env bash
# From the repository root. The first directory holds the original five
# searches through the graph stage of search.sh. Use a fresh second directory.
#   revised.sh BASE OUT expand-mine expand-rank target-mine target-rank sweep
#   revised.sh BASE OUT expanded-shortlist expanded-screen
#   revised.sh BASE OUT focus-mine focus-rank short-mine short-rank sweep-more
#   revised.sh BASE OUT further-shortlist further-screen
#   revised.sh BASE OUT merge dag policy select verify export crosscheck images
set -euo pipefail
base=${1:?expected the five original searches}
out=${2:?expected a working directory for the revised searches}
shift 2
(( $# )) || { echo 'Choose one or more stages.' >&2; exit 2; }
here=notes/frontier-questions
source "$here/additional-anchors.sh"
source "$here/completion-anchors.sh"
python=.venv/bin/python
bin=rust/target/release/tbe-frontier
pool=(--pool "$base/pool.bin")
inputs=("${pool[@]}" --kb "$base/kb.json")
earlier="$base/combined.bin,$base/wide.bin,$base/plus.bin,$base/balance.bin,$base/prospect.bin"
first="$out/expand.bin,$out/target.bin"
second="$out/focus.bin,$out/short.bin"
graph=("${pool[@]}" --reserve "$out/reserve.bin" --dag "$out/dag.bin")
selection_holdout=(--holdout "$out/policy.json")
model=(--model-json "$here/revised-model.json")
root=tbe-eval-frontier-questions-v1.0.0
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

shortlist() {
    local batch=$1 mined=$2 fit=$3 limit=$4 props=$5 pairs=$6
    "$bin" sample-mined --mined "$mined" --per-file 10000000 --seed 1773 \
        --out "$out/$batch-unhit.bin"
    "$bin" filter-mined "${pool[@]}" --mined "$out/$batch-unhit.bin" \
        --holdout "$base/extended-exclusions.json" --model-json "$here/$fit.json" \
        --dedup-closures --limit "$limit" --property-cap "$props" --pair-cap "$pairs" \
        --out "$out/$batch-short.bin"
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
        focus-mine)
            mine focus 5 "$FOCUS_OMIT" "$FOCUS_5"
            for i in "${!FOCUS_6[@]}"; do
                mine "block-$i" 6 "$FOCUS_OMIT" "${FOCUS_6[i]}"
            done
            ;;
        focus-rank)
            files="$out/focus-5.bin"
            for i in "${!FOCUS_6[@]}"; do
                files+=",$out/block-$i-6.bin"
            done
            rank focus "$files" "$earlier,$first" third-update 340000 36000 4700
            ;;
        short-rank)
            "$bin" rank-units "${pool[@]}" --mined "$out/short/all.bin" \
                --exclude-mined "$earlier,$first" --holdout "$base/extended-exclusions.json" \
                --model-json "$here/third-update.json" --limit 310000 --property-cap 34000 \
                --pair-cap 4200 --out "$out/short.bin"
            ;;
        sweep|sweep-stream|sweep-more|sweep-more-stream|sweep-all|sweep-all-stream)
            mode=()
            if [[ $stage == *-stream ]]; then mode+=(--stream); fi
            case $stage in
                sweep-more*) files=$second ;;
                sweep-all*) files="$first,$second" ;;
                *) files=$first ;;
            esac
            "$bin" sweep-mined "${inputs[@]}" "${mode[@]}" --mined "$files" --out-dir "$out/unhit"
            ;;
        expanded-shortlist)
            shortlist expanded "$out/unhit/expand.bin,$out/unhit/target.bin" third-update 18000 2000 250
            ;;
        further-shortlist)
            shortlist further "$out/unhit/focus.bin,$out/unhit/short.bin" fourth-update 18000 2000 250
            ;;
        expanded-screen|further-screen)
            batch=${stage%-screen}
            (cd "$out" && sha256sum --check -) < "$here/$batch-shortlist.sha256"
            "$bin" screen "${inputs[@]}" --mined "$out/$batch-short.bin" --skip-op-sweep \
                --deep-query --query-timeout-ms 0 --out "$out/$batch-reserve.bin" \
                --summary-out "$out/$batch-screen.json"
            ;;
        merge)
            "$bin" merge-reserves \
                --reserves "$base/combined-reserves.bin,$out/expanded-reserve.bin,$out/further-reserve.bin" \
                --out "$out/reserve.bin" --summary-out "$out/reserve.json"
            ;;
        dag)
            "$bin" dag "${inputs[@]}" --reserve "$out/reserve.bin" --out "$out/dag.bin"
            ;;
        policy)
            "$python" "$here/prepare.py" "$base" --revision "$out" --binary "$bin"
            ;;
        select)
            "$bin" select "${graph[@]}" "${model[@]}" "${selection_holdout[@]}" --target 1000 \
                --mode greedy --distinct-property-sets --max-near-jaccard-pct 90 \
                --max-1miss 0 --max-compat-cov 339 --min-arity 3 --max-arity 6 \
                --bucket-cap 13 --property-cap 90 --pair-cap 12 \
                --triple-cap 4 --face-cap 2 --max-witness-groups 100 \
                --seed 1773 --out "$out/portfolio.json"
            ;;
        verify)
            "$bin" deep-verify "${graph[@]}" "${selection_holdout[@]}" --kb "$base/kb.json" \
                --portfolio "$out/portfolio.json" --timeout-ms 0 --out "$out/final.json"
            "$bin" verify-portfolio "${graph[@]}" "${selection_holdout[@]}" --portfolio "$out/final.json"
            ;;
        export)
            archive="$out/$root.tar.gz"
            if [[ -e "$archive" || -L "$archive" ]]; then
                echo "Refusing to overwrite $archive" >&2
                exit 1
            fi
            revision=$(git rev-parse HEAD)
            mathlib=$("$python" -c 'import json
print(next(p["rev"] for p in json.load(open("lean/lake-manifest.json"))["packages"]
           if p["name"] == "mathlib"))')
            "$bin" export "${graph[@]}" "${selection_holdout[@]}" --portfolio "$out/final.json" \
                --prop-meta "$base/property_metadata.json" --out-dir "$out/bundle" \
                --git-commit "$revision" --mathlib-rev "$mathlib"
            "$bin" verify --dir "$out/bundle"
            "$python" -m topology_by_example.frontier_dataset pack-tarball \
                --dir "$out/bundle" --out "$archive" --archive-root "$root"
            sha256sum "$archive"
            ;;
        images)
            "$python" "$here/images.py" "$base" --bundle "$out/bundle"
            ;;
        crosscheck)
            "$python" "$here/crosscheck.py" "$base" --revision "$out" --bundle "$out/bundle"
            ;;
        *)
            echo "Unknown stage $stage" >&2
            exit 2
            ;;
    esac
done

# Written by Codex (OpenAI's AI model) under the direction of David R. MacIver.
