#!/bin/sh
# Compile one file of the Halbeisen tree against the scratch project; fail on any error or warning.
#
# Usage: check.sh [--allow-sorry] path/to/lean/Textbooks/Halbeisen/....lean
#
#   --allow-sorry   statement stage: warnings "declaration uses `sorry`" are tolerated (and counted);
#                   every other warning and every error still fails.
#
# Also runs audit.py's banned-construct scan on the file (axiom, native_decide, run_cmd, ...).
# Exit codes: 0 clean; 1 the file has errors, (non-allowed) warnings or a banned construct; 2 usage error;
#             3 an imported Halbeisen module failed to build (the fault is upstream of this file);
#             4 lock timeout or internal failure.
# Output: Lean's diagnostics for the file (verbatim), then exactly one summary line starting with
#         "CHECK OK", "CHECK FAIL" or "CHECK IMPORT-FAIL".
#
# Concurrency: safe to run many at once on different files. The file itself is only elaborated (no
# .olean is written for it). Its `Halbeisen.*` imports must be built: freshness.py decides from
# file times, without Lake, whether they certainly are; if not, `lake build` runs on them while
# holding an exclusive lock (build/.lake/halbeisen-build.lock), because Lake (this version) has no
# build lock of its own and deletes a module's .olean before rebuilding it. If elaboration races
# with another process's rebuild of a shared import (missing/unreadable .olean), it is retried.
set -u
here=$(cd "$(dirname "$0")" && pwd)
allow_sorry=0
case "${1:-}" in --allow-sorry) allow_sorry=1; shift ;; esac
[ $# -eq 1 ] || { echo "usage: check.sh [--allow-sorry] FILE.lean" >&2; exit 2; }
[ -f "$1" ] || { echo "check.sh: no such file: $1" >&2; exit 2; }
file=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
build=$(cd "$here/../build" && pwd)
src=$(cd "$build/../../../lean/Textbooks" && pwd)
case "$file" in
  "$src/Halbeisen.lean" | "$src"/Halbeisen/*.lean) ;;
  *) echo "check.sh: $file is not under $src/Halbeisen" >&2; exit 2 ;;
esac
lock="$build/.lake/halbeisen-build.lock"
envf="$build/.lake/halbeisen-env"
tmp=$(mktemp -t halbeisen-check) || exit 4
trap 'rm -f "$tmp" "$tmp.env"' EXIT INT TERM

# Cached `lake env` (LEAN_PATH and the toolchain's lean): saves ~1 s per check. Rebuilt when the
# lakefile or manifest changes; written atomically.
if [ ! -s "$envf" ] || [ "$build/lakefile.toml" -nt "$envf" ] || [ "$build/lake-manifest.json" -nt "$envf" ]; then
  (cd "$build" && lake env sh -c 'printf "LEAN_PATH=%s\nLEAN=%s/bin/lean\n" "$LEAN_PATH" "$LEAN_SYSROOT"') \
    >"$tmp.env" 2>/dev/null && grep -q '^LEAN_PATH=.' "$tmp.env" && mv "$tmp.env" "$envf" \
    || { echo "CHECK FAIL internal: lake env failed in $build"; exit 4; }
fi
LEAN_PATH=$(sed -n 's/^LEAN_PATH=//p' "$envf"); export LEAN_PATH
LEAN=$(sed -n 's/^LEAN=//p' "$envf")

# leanOptions from the scratch lakefile, as -D flags (so check.sh and `lake build` cannot drift apart).
dflags=$(awk '/^\[leanOptions\]/{f=1; next} /^\[/{f=0} f && /=/ {
  gsub(/[ "]/, ""); print "-D" $0 }' "$build/lakefile.toml")

build_imports() {
  imports=$(python3 "$here/freshness.py" check "$file")
  frc=$?
  [ $frc -eq 0 ] && return 0                                  # all certainly up to date
  [ $frc -eq 1 ] || { echo "CHECK FAIL internal: freshness.py exited $frc"; exit 4; }
  [ -n "$imports" ] || return 0
  targets=$(echo "$imports" | sed 's/^/+/')
  battempt=1
  while :; do
    # shellcheck disable=SC2016,SC2086
    /usr/bin/lockf -k -t 3600 "$lock" sh -c '
      python3 "$0" check "$FILE" >/dev/null && exit 0   # built by whoever held the lock before us
      b=$1; shift; t0=$(python3 -c "import time; print(time.time_ns())")
      cd "$b" && lake build -q --no-ansi "$@" && python3 "$0" stamp "$FILE" "$t0"' \
      "$here/freshness.py" "$build" $targets >"$tmp" 2>&1
    brc=$?
    [ $brc -eq 0 ] && return 0
    [ $brc -eq 75 ] && { echo "CHECK FAIL internal: lock timeout on $lock"; exit 4; }   # EX_TEMPFAIL
    # Someone edited an imported source while Lake compiled it: Lake asks for a rerun.
    if grep -q "changed since build began" "$tmp" && [ $battempt -lt 5 ]; then
      battempt=$((battempt + 1)); continue
    fi
    grep -vE "^(✔|⣿|info:|trace:)" "$tmp" | head -60
    echo "CHECK IMPORT-FAIL $file: an imported Halbeisen module does not build (run check.sh on it)"
    exit 3
  done
}
export FILE="$file"

attempt=1
while :; do
  build_imports
  # shellcheck disable=SC2086
  (cd "$build" && exec "$LEAN" $dflags "$file") >"$tmp" 2>&1
  rc=$?
  if [ $rc -ne 0 ] && [ $attempt -lt 3 ] && \
     grep -qE "object file .*does not exist|failed to read file .*\.olean|\.olean.*(truncated|invalid)" "$tmp"; then
    attempt=$((attempt + 1)); continue   # raced with a concurrent rebuild of an import
  fi
  break
done

python3 "$here/audit.py" --banned-only "$file" >>"$tmp" 2>&1
banned=$?
cat "$tmp"
errors=$(grep -cE "^[^ ].*:[0-9]+:[0-9]+: error" "$tmp")
sorries=$(grep -cE "^[^ ].*:[0-9]+:[0-9]+: warning: declaration uses .sorry." "$tmp")
warnings=$(grep -cE "^[^ ].*:[0-9]+:[0-9]+: warning" "$tmp")
other=$((warnings - sorries))
[ $allow_sorry -eq 1 ] || other=$warnings
summary="errors=$errors warnings=$warnings sorry=$sorries"
[ $banned -eq 0 ] || summary="$summary banned=yes"
if [ $rc -ne 0 ] || [ "$errors" -gt 0 ] || [ "$other" -gt 0 ] || [ $banned -ne 0 ]; then
  [ $rc -ne 0 ] && [ "$errors" -eq 0 ] && summary="$summary lean-exit=$rc"
  echo "CHECK FAIL $file $summary"; exit 1
fi
echo "CHECK OK $file $summary"
