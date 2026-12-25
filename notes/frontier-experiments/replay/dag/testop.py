from width import *
import json
from pysat.solvers import Solver
p=sys.argv[1];n,v,r,m=json.load(open('../'+('now' if p=='1' else '6e90a6575')+'/pool.json'));names=json.load(open('../now/pool.json'))[0]
a=np.load('../caps/'+p+'a.npy')
def atom(i):return (1-i%2*2)*v[names[i//2]]
spec=open(p+'spec');ns,no,b=map(int,next(spec).split())
for i in range(ns):next(spec)
laws=[];labels=[]
for i in range(no):
 label,k=next(spec).split();labels.append(label)
 rows=[]
 for j in range(int(k)):
  dest,_,*ls=map(int,next(spec).split())
  rows.append([atom(dest)]+[-atom(x-700) if x>=700 else -(x+1000) for x in ls])
 laws.append(rows)
e=[]
for j in range(4 if p=='1' else 5):
 x=np.fromfile(p+'edges'+str(j),'i').reshape(-1,3);e.append(x[x[:,2]>=0])
e=np.concatenate(e);e=e[np.lexsort((e[:,0],e[:,2]))]
bits=np.unpackbits(np.fromfile(p+'z','u1').reshape(-1,80),axis=1,bitorder='little')
reps=np.fromfile(p+'rep','i');bad=set();ok=0
import itertools
for k,group in itertools.groupby(e,key=lambda row: row[2]):
 s=Solver(name='m22',bootstrap_with=r+laws[k]);start=len(bad)
 for i,g in itertools.groupby(group,key=lambda row:row[0]):
  ls=(1000+np.flatnonzero(bits[i])).tolist()
  if not s.solve(assumptions=ls):bad.add(i);continue
  forced=set(s.propagate(assumptions=ls)[1]);targets=set()
  for _,t,_ in g:targets.update(a[t].tolist());ok+=1
  for x in targets:
   l=atom(x)
   if l not in forced:assert not s.solve(assumptions=ls+[-l]),(k,i,l)
 if len(bad)>start:print(labels[k],len(bad)-start,flush=True)
 s.delete()
np.save(p+'bad',np.array(sorted(bad),int))
print('proved edges',ok,'of',len(e),'impossible premises',len(bad))
