from choose import *
from leverage import getpool
from pysat.solvers import Solver
names,b,k,named=getpool()
ids=[u*v for v in [] for u in (1,-1)]
n,v,r,p=json.load(open('now/pool.json'));ids=[v[x]*s for x in n for s in (1,-1)]
solver=Solver(name='g4',bootstrap_with=r)
q=list(zip(open('portfolio'),open('evidence.jsonl'),strict=True))
assert len(q)==10000
sample=set(random.Random(1256).sample(range(len(q)),100))
for j,(l,row) in enumerate(q):
 a=tuple(map(int,l.split()));z=json.loads(row)
 assert not b[a[0]]&b[a[1]]&b[a[2]]
 for h,deldata in enumerate(z['deletions']):
  assert all(ids[i] in p[deldata[3]] for i in a if i!=a[h])
 assert solver.solve(assumptions=[ids[i] for i in a])
 if j in sample:
  facts={2*n.index(x.lstrip('~'))+int(x.startswith('~')) for x in z['closure']}
  for i,t in enumerate(ids):
   assert (i in facts)==(not solver.solve(assumptions=[ids[u] for u in a]+[-t]))
print('verified SAT, minimality and all deletion witnesses for',len(q),'and all signed consequences for',len(sample))
