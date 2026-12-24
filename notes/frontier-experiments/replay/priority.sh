set -e
until test -s now/score.npy;do sleep 10;done
sleep 2
env/bin/python -u choose.py priority 1600 >priority.log
bash query.sh priority 3 4
