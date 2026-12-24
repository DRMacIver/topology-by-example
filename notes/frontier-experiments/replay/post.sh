set -e
until test -s depth && test "$(cat depth.q? 2>/dev/null|wc -l)" -eq "$(wc -l <depth)" && test "$(cat eligible.q? |wc -l)" -eq 281367;do sleep 30;done
sleep 2
env/bin/python -u publish.py >publish.log || { test "$?" -eq 7; bash query.sh refill 3 4; env/bin/python -u publish.py >publish.log; }
env/bin/python -u impact.py portfolio >impact.log
env/bin/python -u leverage.py portfolio now/front >leverage.log
