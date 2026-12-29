#!/usr/bin/env bash
# Run from the repository root with a fresh work directory on the release revision.
# Pass one or more stages, in order. Intermediates stay in the work directory.
# To construct the graph, build the release binary and use the following stages.
#   inputs prepare mine rank combine sweep shortlist screen
#   wide-mine wide-rank wide-combine wide-sweep wide-shortlist wide-screen
#   plus-mine plus-rank plus-combine plus-sweep plus-shortlist plus-screen
#   balance-mine balance-rank balance-combine balance-sweep balance-shortlist balance-screen
#   prospect-mine prospect-rank prospect-combine prospect-sweep prospect-shortlist prospect-screen merge dag
# Finish with select verify export crosscheck images.
# Insert first-width after screen to check the first graph separately.
# To compute all five shortlists with a single operator sweep, use
#   inputs prepare mine rank combine wide-mine wide-rank wide-combine
#   plus-mine plus-rank plus-combine balance-mine balance-rank balance-combine
#   prospect-mine prospect-rank prospect-combine
#   sweep-all shortlist wide-shortlist plus-shortlist balance-shortlist prospect-shortlist
#   screen wide-screen plus-screen balance-screen prospect-screen merge dag
# Substitute sweep-stream for sweep-all to discard images after each block.
set -euo pipefail

work=${1:?usage: bash notes/frontier-questions/search.sh WORK STAGE...}
shift
(( $# )) || { echo 'Choose one or more stages.' >&2; exit 2; }
here=notes/frontier-questions
source "$here/anchors.sh"
bin=rust/target/release/tbe-frontier
python=.venv/bin/python
pool=(--pool "$work/pool.bin")
inputs=("${pool[@]}" --kb "$work/kb.json")
model=(--model-json "$work/scoring.json")
holdout=(--holdout "$work/exclusions.json")
selection_holdout=(--holdout "$work/extended-exclusions.json")
graph=("${pool[@]}" --reserve "$work/combined-reserves.bin" --dag "$work/combined-reserves-dag.bin")
root=tbe-eval-frontier-questions-v1.0.0
labels=(triples four five six hard-four hard-five tail extra-six)
more=(wide-four wide-five wide-six)
export RAYON_NUM_THREADS=${RAYON_NUM_THREADS:-2}

mine_batch() {
    local label=$1 arity=$2
    shift 2
    echo "Mining $label"
    "$bin" mine "${pool[@]}" --exclude-props "$(cat "$work/exclude-props.txt")" \
        --no-any-1miss --min-arity "$arity" --max-arity "$arity" "$@" \
        --out "$work/mined/$label.bin"
}

# Each ranked file contains at most 60,000 items, so this takes a set union.
combine() {
    local out=$1 label
    local -a files=()
    shift
    for label in "$@"; do
        files+=("$work/ranked/$label.bin")
    done
    "$bin" sample-mined --mined "$(IFS=,; echo "${files[*]}")" \
        --per-file 60000 --seed 1773 --out "$out"
}

for stage in "$@"; do
    echo "Starting $stage"
    case $stage in
        inputs)
            "$python" -m topology_by_example.frontier_dataset export-inputs --out-dir "$work"
            "$bin" build-pool --kb "$work/kb.json" --extra "$work/extra_pool.json" \
                --out "$work/pool.bin" --json-out "$work/pool.json"
            ;;
        prepare)
            (cd "$work" && sha256sum --check -) < "$here/inputs.sha256"
            # Keep the original exclusion file for the pinned shortlists.
            # A separate file also covers targets beyond the mining limit.
            "$python" "$here/prepare.py" "$work" --long-targets
            ;;
        mine)
            mkdir -p "$work/mined"
            mine_batch triples 3
            mine_batch four 4 --anchors "$A4"
            mine_batch five 5 --anchor-pairs "$A5"
            mine_batch six 6 --anchor-triples "$A6"
            mine_batch hard-four 4 --anchors "$A4_HARD"
            mine_batch hard-five 5 --anchor-pairs "$A5_HARD"
            mine_batch tail 4 --anchors "$A4_TAIL"
            mine_batch extra-six 6 --anchor-triples "$A6_MORE"
            ;;
        rank)
            mkdir -p "$work/ranked"
            for label in "${labels[@]}"; do
                echo "Ranking $label"
                "$bin" filter-mined "${pool[@]}" --mined "$work/mined/$label.bin" \
                    --zero-compat-cov 340 --dedup-closures "${model[@]}" --limit 60000 \
                    --property-cap 9000 --pair-cap 1800 --out "$work/ranked/$label.bin"
            done
            ;;
        combine)
            combine "$work/combined.bin" "${labels[@]}"
            ;;
        sweep)
            # Share the entire sweep across all arities. There is no pair limit here.
            "$bin" sweep-mined "${inputs[@]}" --mined "$work/combined.bin" \
                --out-dir "$work/unhit"
            ;;
        sweep-all|sweep-stream)
            # The anchor lists are fixed. We can combine the inputs before
            # any sweep, including when replaying just the first three.
            extras=(wide plus)
            for label in balance prospect; do
                if [[ -f "$work/$label.bin" ]]; then
                    extras+=("$label")
                fi
            done
            batches="$work/combined.bin"
            for label in "${extras[@]}"; do
                batches+=",$work/$label.bin"
            done
            for dest in unhit "${extras[@]/#/unhit-}"; do
                if [[ -e "$work/$dest" || -L "$work/$dest" ]]; then
                    echo "Refusing to overwrite $work/$dest" >&2
                    exit 1
                fi
            done
            mode=()
            if [[ $stage == sweep-stream ]]; then
                mode+=(--stream)
            fi
            "$bin" sweep-mined "${inputs[@]}" "${mode[@]}" \
                --mined "$batches" \
                --out-dir "$work/unhit"
            for label in "${extras[@]}"; do
                mkdir "$work/unhit-$label"
                mv "$work/unhit/$label.bin" "$work/unhit-$label/"
            done
            ;;
        shortlist)
            "$bin" filter-mined "${pool[@]}" --mined "$work/unhit/combined.bin" \
                --dedup-closures "${model[@]}" --limit 60000 --property-cap 5000 \
                --pair-cap 650 --out "$work/shortlist.bin"
            ;;
        screen)
            # Only skip the sweep for the exact shortlist that survived it.
            (cd "$work" && sha256sum --check -) < "$here/shortlist.sha256"
            "$bin" screen "${inputs[@]}" --mined "$work/shortlist.bin" --skip-op-sweep \
                --deep-query --query-timeout-ms 0 --out "$work/reserve.bin" \
                --summary-out "$work/screen.json"
            ;;
        first-width)
            # Optional diagnostic. This graph contains only the first shortlist.
            "$bin" dag "${inputs[@]}" --reserve "$work/reserve.bin" --out "$work/first-dag.bin"
            "$bin" select "${pool[@]}" --reserve "$work/reserve.bin" --dag "$work/first-dag.bin" \
                "${holdout[@]}" --mode sink --target 10000 --max-1miss 0 --max-compat-cov 339 \
                --bucket-cap 0 --property-cap 0 --pair-cap 0 --seed 1773 --out "$work/first-width.json"
            ;;
        wide-mine)
            mine_batch wide-four 4 --anchors "$A4_WIDE"
            mine_batch wide-five 5 --anchor-pairs "$A5_WIDE"
            mine_batch wide-six 6 --anchor-triples "$A6_WIDE"
            ;;
        wide-rank)
            for label in "${more[@]}"; do
                echo "Ranking $label"
                "$bin" filter-mined "${pool[@]}" --mined "$work/mined/$label.bin" \
                    --exclude-mined "$work/combined.bin" --zero-compat-cov 340 --dedup-closures \
                    "${model[@]}" --limit 60000 --property-cap 6000 --pair-cap 1100 \
                    --out "$work/ranked/$label.bin"
            done
            ;;
        wide-combine)
            combine "$work/wide.bin" "${more[@]}"
            ;;
        wide-sweep)
            "$bin" sweep-mined "${inputs[@]}" --mined "$work/wide.bin" \
                --out-dir "$work/unhit-wide"
            ;;
        wide-shortlist)
            # Reconsider survivors omitted by the initial caps. Check the
            # stronger holdout before the new shortlist uses its budget.
            "$bin" sample-mined --mined "$work/unhit/combined.bin,$work/unhit-wide/wide.bin" \
                --per-file 240761 --seed 1773 --out "$work/more.bin"
            "$bin" filter-mined "${pool[@]}" --mined "$work/more.bin" \
                --exclude-mined "$work/shortlist.bin" --dedup-closures "${model[@]}" \
                "${holdout[@]}" --limit 42000 --property-cap 3200 --pair-cap 420 \
                --out "$work/wide-short.bin"
            ;;
        wide-screen)
            (cd "$work" && sha256sum --check -) < "$here/wide-shortlist.sha256"
            "$bin" screen "${inputs[@]}" --mined "$work/wide-short.bin" --skip-op-sweep \
                --deep-query --query-timeout-ms 0 --out "$work/wide-reserve.bin" \
                --summary-out "$work/wide-screen.json"
            ;;
        plus-mine)
            mine_batch plus-five 5 --anchor-pairs "$A5_PLUS"
            mine_batch plus-six 6 --anchor-triples "$A6_PLUS"
            ;;
        plus-rank)
            for label in plus-five plus-six; do
                echo "Ranking $label"
                "$bin" filter-mined "${pool[@]}" --mined "$work/mined/$label.bin" \
                    --exclude-mined "$work/combined.bin,$work/wide.bin" --zero-compat-cov 340 \
                    --dedup-closures "${model[@]}" "${holdout[@]}" --limit 60000 \
                    --property-cap 4000 --pair-cap 800 --out "$work/ranked/$label.bin"
            done
            ;;
        plus-combine)
            combine "$work/plus.bin" plus-five plus-six
            ;;
        plus-sweep)
            "$bin" sweep-mined "${inputs[@]}" --mined "$work/plus.bin" \
                --out-dir "$work/unhit-plus"
            ;;
        plus-shortlist)
            "$bin" filter-mined "${pool[@]}" --mined "$work/unhit-plus/plus.bin" \
                --dedup-closures "${model[@]}" "${holdout[@]}" --limit 18000 \
                --property-cap 1500 --pair-cap 220 --out "$work/plus-short.bin"
            ;;
        plus-screen)
            (cd "$work" && sha256sum --check -) < "$here/plus-shortlist.sha256"
            "$bin" screen "${inputs[@]}" --mined "$work/plus-short.bin" --skip-op-sweep \
                --deep-query --query-timeout-ms 0 --out "$work/plus-reserve.bin" \
                --summary-out "$work/plus-screen.json"
            ;;
        balance-mine)
            mine_batch balance-four 4 --anchors "$A4_BALANCE"
            mine_batch balance-five 5 --anchor-pairs "$A5_BALANCE"
            mine_batch balance-six 6 --anchor-triples "$A6_BALANCE"
            ;;
        balance-rank)
            for label in balance-four balance-five balance-six; do
                echo "Ranking $label"
                "$bin" filter-mined "${pool[@]}" --mined "$work/mined/$label.bin" \
                    --exclude-mined "$work/combined.bin,$work/wide.bin,$work/plus.bin" --zero-compat-cov 340 \
                    --dedup-closures "${model[@]}" "${holdout[@]}" --limit 30000 \
                    --property-cap 2300 --pair-cap 300 --out "$work/ranked/$label.bin"
            done
            ;;
        balance-combine)
            combine "$work/balance.bin" balance-four balance-five balance-six
            ;;
        balance-sweep)
            "$bin" sweep-mined "${inputs[@]}" --mined "$work/balance.bin" \
                --out-dir "$work/unhit-balance"
            ;;
        balance-shortlist)
            "$bin" filter-mined "${pool[@]}" --mined "$work/unhit-balance/balance.bin" \
                --dedup-closures "${model[@]}" "${holdout[@]}" --limit 20000 \
                --property-cap 1250 --pair-cap 160 --out "$work/balance-short.bin"
            ;;
        balance-screen)
            (cd "$work" && sha256sum --check -) < "$here/balance-shortlist.sha256"
            "$bin" screen "${inputs[@]}" --mined "$work/balance-short.bin" --skip-op-sweep \
                --deep-query --query-timeout-ms 0 --out "$work/balance-reserve.bin" \
                --summary-out "$work/balance-screen.json"
            ;;
        prospect-mine)
            mine_batch prospect-five 5 --anchor-pairs "$A5_MORE"
            mine_batch prospect-six 6 --anchor-triples "$A6_EXTRA"
            ;;
        prospect-rank)
            for label in prospect-five prospect-six; do
                echo "Ranking $label"
                "$bin" filter-mined "${pool[@]}" --mined "$work/mined/$label.bin" \
                    --exclude-mined "$work/combined.bin,$work/wide.bin,$work/plus.bin,$work/balance.bin" \
                    --zero-compat-cov 340 --dedup-closures "${model[@]}" "${selection_holdout[@]}" \
                    --limit 50000 --property-cap 4000 --pair-cap 730 --out "$work/ranked/$label.bin"
            done
            ;;
        prospect-combine)
            combine "$work/prospect.bin" prospect-five prospect-six
            ;;
        prospect-sweep)
            "$bin" sweep-mined "${inputs[@]}" --mined "$work/prospect.bin" \
                --out-dir "$work/unhit-prospect"
            ;;
        prospect-shortlist)
            # Compare each addition with the earlier shortlists in both directions.
            "$bin" sample-mined --mined "$work/shortlist.bin,$work/wide-short.bin,$work/plus-short.bin,$work/balance-short.bin" \
                --per-file 60000 --seed 1773 --out "$work/earlier.bin" --queries-out "$work/earlier.json"
            "$python" - "$work" <<'PYTHON'
import json
from pathlib import Path
import sys

work = Path(sys.argv[1])
prior = json.loads((work / "earlier.json").read_bytes())
extended = json.loads((work / "extended-exclusions.json").read_bytes())
extended["incomparable_to"].extend(prior)
(work / "prior-exclusions.json").write_text(json.dumps(extended, separators=(",", ":")) + "\n")
PYTHON
            "$bin" sample-mined --mined "$work/more.bin,$work/unhit-plus/plus.bin,$work/unhit-balance/balance.bin,$work/unhit-prospect/prospect.bin" \
                --per-file 300000 --seed 1773 --out "$work/last.bin"
            "$bin" filter-mined "${pool[@]}" --mined "$work/last.bin" --exclude-mined "$work/earlier.bin" \
                --holdout "$work/prior-exclusions.json" --dedup-closures "${model[@]}" --limit 12000 \
                --property-cap 1200 --pair-cap 180 --out "$work/prospect-short.bin"
            ;;
        prospect-screen)
            (cd "$work" && sha256sum --check -) < "$here/prospect-shortlist.sha256"
            "$bin" screen "${inputs[@]}" --mined "$work/prospect-short.bin" --skip-op-sweep \
                --deep-query --query-timeout-ms 0 --out "$work/prospect-reserve.bin" \
                --summary-out "$work/prospect-screen.json"
            ;;
        merge)
            "$bin" merge-reserves --reserves "$work/reserve.bin,$work/wide-reserve.bin,$work/plus-reserve.bin,$work/balance-reserve.bin,$work/prospect-reserve.bin" \
                --out "$work/combined-reserves.bin" --summary-out "$work/combined-reserves.json"
            ;;
        dag)
            "$bin" dag "${inputs[@]}" --reserve "$work/combined-reserves.bin" --out "$work/combined-reserves-dag.bin"
            ;;
        select)
            "$bin" select "${graph[@]}" "${model[@]}" "${selection_holdout[@]}" --target 10000 \
                --mode sink --distinct-property-sets --max-near-jaccard-pct 90 \
                --max-1miss 0 --max-compat-cov 339 --min-arity 3 --max-arity 6 \
                --bucket-cap 125 --property-cap 900 --pair-cap 120 \
                --triple-cap 44 --face-cap 10 --min-p-unsolved 0.34 \
                --w-p-unsolved 200 --w-near 0.08 --w-cone 1 --w-2miss 1 \
                --seed 1773 --tournament-k 64 --out "$work/portfolio.json"
            ;;
        verify)
            "$bin" deep-verify "${graph[@]}" "${selection_holdout[@]}" --kb "$work/kb.json" \
                --portfolio "$work/portfolio.json" --timeout-ms 0 --out "$work/final.json"
            "$bin" verify-portfolio "${graph[@]}" "${selection_holdout[@]}" --portfolio "$work/final.json"
            ;;
        export)
            archive="$work/$root.tar.gz"
            if [[ -e "$archive" || -L "$archive" ]]; then
                echo "Refusing to overwrite $archive" >&2
                exit 1
            fi
            revision=$(git rev-parse HEAD)
            mathlib=$("$python" -c 'import json
print(next(p["rev"] for p in json.load(open("lean/lake-manifest.json"))["packages"]
           if p["name"] == "mathlib"))')
            "$bin" export "${graph[@]}" "${selection_holdout[@]}" --portfolio "$work/final.json" \
                --prop-meta "$work/property_metadata.json" --out-dir "$work/bundle" \
                --git-commit "$revision" --mathlib-rev "$mathlib"
            "$bin" verify --dir "$work/bundle"
            "$python" -m topology_by_example.frontier_dataset pack-tarball \
                --dir "$work/bundle" --out "$archive" --archive-root "$root"
            sha256sum "$archive"
            ;;
        images)
            "$python" "$here/images.py" "$work" --bundle "$work/bundle"
            ;;
        crosscheck)
            "$python" "$here/crosscheck.py" "$work" --long-targets --bundle "$work/bundle"
            ;;
        *)
            echo "Unknown stage $stage" >&2
            exit 2
            ;;
    esac
done

# Written by Codex (OpenAI's AI model) under the direction of David R. MacIver.
