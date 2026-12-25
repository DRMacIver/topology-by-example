import sys,os,numpy as np
from pathlib import Path
D=Path.cwd()
os.chdir('../../shadow/rounds');sys.path.insert(0,'.')
from game import *
n=int(sys.argv[1]);s,row=init(14)
a=np.load(BASE/'caps/1a.npy');m=np.load(BASE/'dag/1opmap.npy')
ok=(m>=0)&~np.load(BASE/'dag/1exclude.npy')&(np.loadtxt(BASE/'caps/shadow')[:,1]==0)
seen={int(r['reserve']) for r in csv.DictReader(open(BASE/'dag/blind/audit.csv'))}|{int(r['index']) for r in csv.DictReader(open(BASE/'caps/audit.csv'))}
for j in range(1,n):
 seen.update(map(int,open(D/f'i{j}')))
 ideas.update(json.load(open(D/f'r{j}.json')))
rules,w=config(ideas)
s=Solver(name='m22',bootstrap_with=base+rules)
for k,x in w.items():
 if k not in row:
  if not s.solve(assumptions=x):print(k,[lit(ids.index(t)) for t in s.get_core()]);exit()
  row[k]=close(s,x)
for k,x in row.items():
 if n<6:continue
 if not s.solve(assumptions=x):print(k,[lit(ids.index(t)) for t in s.get_core() if t in ids]);sys.exit(1)
 if any(set(x).isdisjoint(c) for c in rules[-(2 if n==7 else 1):]):row[k]=close(s,x)
b,_,_=masks(row)
pool={}
for i in np.random.default_rng(234144).permutation(np.flatnonzero(ok)):
 pool.setdefault(m[i],int(i))
live=[]
for i in pool.values():
 x,y,z=[ids[l] for l in a[i]]
 if not b[x]&b[y]&b[z] and s.solve(assumptions=[x,y,z]):live.append(i)
print(len(pool),len(live),flush=True)
np.save(D/f'live{n}',live)
if n==7:sys.exit()
used=set(m[list(seen)]);e=build(ideas)
random.Random(75431+n).shuffle(live)
with open(D/f'i{n}','w') as f:
 j=0
 for i in live:
  if m[i] in used:continue
  if clean(e,a[i])!='clean':continue
  j+=1;print(i,file=f,flush=True);print(j,*map(lit,a[i]),flush=True)
  if j==int(sys.argv[2]):break
