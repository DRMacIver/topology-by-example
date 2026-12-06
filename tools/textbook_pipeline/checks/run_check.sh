#!/bin/sh
# usage: run_check.sh (dump|axioms) LIB "IMPORT1 IMPORT2..." PROJECT_DIR OUT
# Instantiates DeclDump.lean.in / AxiomAudit.lean.in for library LIB and runs the result with
# `lake env lean` in PROJECT_DIR, writing stdout to OUT and stderr to OUT.err.
# The instantiated file is written to $CHECK_GEN_DIR (default: a fresh temporary directory).
here=$(cd "$(dirname "$0")" && pwd)
[ $# -eq 5 ] || { echo "usage: $0 (dump|axioms) LIB \"IMPORT1 IMPORT2...\" PROJECT_DIR OUT" >&2; exit 2; }
kind=$1; lib=$2; imports=$3; proj=$4; out=$5
case $kind in dump) tpl=DeclDump.lean.in ;; axioms) tpl=AxiomAudit.lean.in ;; *) exit 2 ;; esac
gendir=${CHECK_GEN_DIR:-$(mktemp -d)}
mkdir -p "$gendir"
gen="$gendir/${kind}_$lib.lean"
imps=$(for i in $imports; do printf 'import %s\\n' "$i"; done)
sed -e "s|@IMPORTS@|$imps|" -e "s|@LIB@|$lib|g" "$here/$tpl" > "$gen"
case $out in /*) ;; *) out=$(pwd)/$out ;; esac
cd "$proj" && lake env lean "$gen" > "$out" 2> "$out.err"
echo "exit $?"
