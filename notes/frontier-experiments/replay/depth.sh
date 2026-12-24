set -e
until test -s now/score.npy && test -s full.left && test -s standard.left && [ "$(cat eligible.q? | wc -l)" -ge 210000 ];do sleep 15;done
sleep 4
env/bin/python -u choose.py depth 12200 >depth.log
bash query.sh depth 4 4
