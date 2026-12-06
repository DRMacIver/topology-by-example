#!/bin/sh
# Every project-wide check of the Halbeisen tree, in order; exit non-zero if any fails.
#
# Usage: check_all.sh [--allow-sorry] [--base SHA]
#   --allow-sorry  statement stage: `sorry` is tolerated (build warnings "declaration uses `sorry`",
#                  the audit's sorry count, axiom-audit status `sorry`); everything else stays fatal.
#   --base SHA     also run the statement freeze against git commit SHA (or set FREEZE_BASE=SHA).
#
# Steps (all run even if an earlier one fails, so one run shows every problem):
#   1. build   `lake build Halbeisen` (with --wfail unless --allow-sorry; output parsed for warnings too),
#              holding the same lock as check.sh's import builds.
#   2. audit   audit.py: banned constructs, sorry count, reachability from the root, case collisions,
#              statement freeze.
#   3. axioms  AxiomAudit.lean: every Halbeisen declaration uses only propext, Classical.choice,
#              Quot.sound (and sorryAx, with --allow-sorry). Skipped if the build failed.
# Last line: "ALL CHECKS PASSED" (exit 0) or "CHECKS FAILED: <steps>" (exit 1). Exit 2: usage error.
#
# Exit statuses are captured explicitly; nothing is piped into `tail` (the Engelking check_all.sh
# masked a failed strict build that way).
set -u
here=$(cd "$(dirname "$0")" && pwd)
build=$(cd "$here/../build" && pwd)
src=$(cd "$build/../../../lean/Textbooks" && pwd)
allow_sorry=0
base=${FREEZE_BASE:-}
while [ $# -gt 0 ]; do
  case "$1" in
    --allow-sorry) allow_sorry=1 ;;
    --base) shift; base=${1:?--base needs a SHA} ;;
    *) echo "usage: check_all.sh [--allow-sorry] [--base SHA]" >&2; exit 2 ;;
  esac
  shift
done
log=$(mktemp -t halbeisen-check-all) || exit 2
trap 'rm -f "$log"' EXIT INT TERM
failed=""

echo "== 1. build: lake build Halbeisen$( [ $allow_sorry -eq 1 ] || echo ' --wfail')"
wfail="--wfail"; [ $allow_sorry -eq 1 ] && wfail=""
start=$(date +%s)
# shellcheck disable=SC2016
/usr/bin/lockf -k -t 3600 "$build/.lake/halbeisen-build.lock" sh -c '
  t0=$(python3 -c "import time; print(time.time_ns())")
  cd "$1" && lake build --no-ansi $2 Halbeisen && python3 "$3/freshness.py" stamp "$4/Halbeisen.lean" "$t0"' \
  sh "$build" "$wfail" "$here" "$src" >"$log" 2>&1
brc=$?
# Lake prints a module's diagnostics as "warning: <file>:<l>:<c>: <msg>" / "error: ...".
nerr=$(grep -cE "^error:" "$log")
nsorry=$(grep -cE "^warning: .*declaration uses .sorry." "$log")
nwarn=$(grep -cE "^warning:" "$log")
nother=$((nwarn - nsorry)); [ $allow_sorry -eq 1 ] || nother=$nwarn
grep -E "^(error|warning):" "$log" | head -60
[ "$nwarn" -gt 60 ] && echo "   ... ($nwarn warnings in all)"
echo "   lake exit=$brc errors=$nerr warnings=$nwarn (sorry: $nsorry) time=$(( $(date +%s) - start ))s"
if [ $brc -ne 0 ] || [ "$nerr" -gt 0 ] || [ "$nother" -gt 0 ]; then
  [ $brc -ne 0 ] && [ "$nerr" -eq 0 ] && grep -vE "^(✔|⣿|info:|trace:)" "$log" | tail -20
  failed="$failed build"
fi

echo "== 2. audit"
set --; [ $allow_sorry -eq 1 ] && set -- --allow-sorry; [ -n "$base" ] && set -- "$@" --base "$base"
python3 "$here/audit.py" --root "$src" "$@"
[ $? -eq 0 ] || failed="$failed audit"

echo "== 3. axioms"
case "$failed" in
  *build*) echo "   skipped: the build failed"; failed="$failed axioms" ;;
  *)
    (cd "$build" && lake env lean "$here/AxiomAudit.lean") >"$log" 2>&1
    arc=$?
    grep -vE "^proved " "$log" | head -60
    total=$(grep -E "^TOTAL " "$log" | tail -n 1)
    bad=$(echo "$total" | sed -n 's/.* bad=\([0-9]*\).*/\1/p')
    nsor=$(echo "$total" | sed -n 's/.* sorry=\([0-9]*\).*/\1/p')
    if [ $arc -ne 0 ] || [ -z "$total" ] || [ "$bad" != 0 ] || { [ $allow_sorry -eq 0 ] && [ "$nsor" != 0 ]; }; then
      echo "   axiom audit failed (lean exit=$arc)"; failed="$failed axioms"
    fi ;;
esac

if [ -n "$failed" ]; then echo "CHECKS FAILED:$failed"; exit 1; fi
echo "ALL CHECKS PASSED"
