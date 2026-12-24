#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
export PYTHONPATH="$PWD/../../src"
: "${P:=$PWD/../../.venv/bin/python}"
B="$PWD/../replay/env/bin/python"
"$P" measure.py 1:1 2:2 3:3 5:5 6:6 7:7 9:9 10:10 bare1:1 bare3:3 bare7:7 bare10:10 easy:2,5,6,7,9,10 all:1,2,3,5,6,7,9,10
"$P" narrow.py 2 5 6 9
"$P" fan.py
for i in 1 2 3 5 6 7 9 10 easy all;do "$B" compose.py "$i" >"$i.log";done
"$B" profiles.py
"$P" report.py
"$P" shadow.py
c++ -O3 -std=c++17 expand.cpp -o expand
for i in easy all;do
 ./expand "$i"
 "$P" front.py "$i"
 "$P" attrition.py "$i"
 "$P" ask4.py "$i"
 "$B" more.py "$i" >"$i.extra"
done
"$P" verify.py
