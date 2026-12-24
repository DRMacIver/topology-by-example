export RAYON_NUM_THREADS=1
for ((j=0;j<$2;j++));do "$P" ask.py "$1" "$j" "$2" "$3" >"$1.err$j" 2>&1 & done
wait
