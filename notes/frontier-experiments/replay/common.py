import json,collections,random,itertools
from pysat.solvers import Solver
names,v,r,p=json.load(open('pool.json'))
ids=[s*v[x] for x in names for s in (1,-1)]
lit=[s+x for x in names for s in ('','~')]
b=collections.defaultdict(int)
for i,row in enumerate(p.values()):
 for n in row:b[n]|=1<<i
m=(len(p)+63)//64
def bits(a):
 z=(1<<len(p))-1
 for i in a:z &= b[ids[i]]
 return z
def query(a):return 'exists(x, '+' & '.join(lit[i]+'(x)' for i in a)+')'
if __name__=='__main__':
 print(len(names),m)
 for n in ids: print(*(b[n]>>(64*i)&(2**64-1) for i in range(m)))
