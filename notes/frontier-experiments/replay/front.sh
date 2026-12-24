set -e
for d in "$@";do
 until test -s "$d/pool.json"; do sleep 5;done
 sleep 2
 if ! test -s "$d/gaps";then (cd "$d"; ../env/bin/python ../common.py | ../enum >gaps.tmp && mv gaps.tmp gaps);fi
 if ! test -s "$d/front";then env/bin/python front.py "$d" >"$d/front.log" 2>&1;fi
done
