import json
from pysat.solvers import Solver
n,v,r,p=json.load(open('now/pool.json'));s=Solver(name='m22',bootstrap_with=r)
ids=[f*v[x] for x in n for f in (1,-1)]
seen=set()
with open('higher','w') as o:
 for l in open('raw'):
  a=tuple(sorted(map(int,l.split())))
  if a in seen:continue
  seen.add(a)
  if s.solve(assumptions=[ids[i] for i in a]):print(*a,file=o)
