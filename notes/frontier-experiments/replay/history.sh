set -eo pipefail
root=$PWD
one(){
 d=$root/work/replay/$1; mkdir -p "$d"
 git rev-parse "$1" >"$d/rev"
 if [ ! -f "$d/unpacked" ];then
  git archive "$1" content data lean/TopologyByExample notes/open-problems-survey/catalogue.json notes/forbidden-triples |tar -xf - -C "$d"
  cp -R src "$d/"
  touch "$d/unpacked"
 fi
 (cd "$d"; PYTHONPATH=$d/src "$P" -u ../export.py)
}
for ref in "$@"; do (one "$ref") >work/replay/$ref.log 2>&1 || true; done
