import measure as m
import sys
for i in sys.argv[1:]:
 f=m.seeds()[i][10:-1].replace('(x)','').replace(' & ',' ').split()
 assert len(f)==3,f
 m.ideas[i]['rules']=[' '.join(f[:2])+' > '+('~'+f[-1]).removeprefix('~~')]
 m.run([i],'bare'+i)
