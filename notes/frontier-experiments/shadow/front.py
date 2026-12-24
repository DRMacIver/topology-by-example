from measure import *
import random,pickle
tag=sys.argv[1]
rng=random.Random(241226)
sel=list(ideas) if tag=='all' else ['2','5','6','7','9','10']
rules,_=config(sel)
sat=Solver(name='m22',bootstrap_with=base+rules)
A={tuple(map(int,l.split())) for l in open(tag+'.new')}
old={tuple(map(int,l.split())) for l in open(BASE/'survivors')}
st=collections.Counter()
C,K=pickle.load(open(BASE.parent/'pilot/cols.bin','rb'))
print('new triples',len(A),len(A&old))
fac={a for a in A if not C[a[0]]&C[a[1]]&C[a[2]]}
print('outside pilot extra',len(fac))
with open(tag+'.eligible','w') as f:
 for l in open(tag+'.quad'):
  t=tuple(map(int,l.split()))
  if not sat.solve(assumptions=[ids[i] for i in t]):continue
  st['SAT']+=1
  if C[t[0]]&C[t[1]]&C[t[2]]&C[t[3]]:continue
  st['not-cached']+=1
  subs=list(itertools.combinations(t,3))
  if any(h in fac for h in subs):st['fresh']+=1
  if any(h in old for h in subs):
   st['reserve']+=1;print(*t,file=f)
print(st)
with open(tag+'.draw','w') as f:
 for l in rng.sample(open(tag+'.eligible').readlines(),500):f.write(l)
