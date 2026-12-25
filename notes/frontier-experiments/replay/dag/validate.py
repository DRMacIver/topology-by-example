import numpy as np,json,sys,collections,random,os
from pysat.solvers import Solver
from width import graph
random.seed(211)
for p in '10':
 n,v,r,m=json.load(open('../'+('now' if p=='1' else '6e90a6575')+'/pool.json'))
 names=json.load(open('../now/pool.json'))[0]
 assert n==sorted(n)
 a=np.load('../caps/'+p+'a.npy')
 states=np.unpackbits(np.fromfile(p+'z','u1').reshape(-1,80),axis=1,bitorder='little')
 d=graph(p+'op');A,ic=d
 def atom(i):return (1-i%2*2)*v[names[i//2]]
 z=Solver(name='m22',bootstrap_with=r)
 for i in random.sample(range(len(a)),50):
  ass=[atom(int(l)) for l in a[i]]
  for x in n:
   j=names.index(x)*2
   for l in [j,j+1]:assert states[i,l]==(not z.solve(assumptions=ass+[-atom(l)]))
 spec=open(p+'spec');ns,no,b=map(int,next(spec).split())
 for i in range(ns):next(spec)
 laws=[];labels=[]
 for i in range(no):
  label,k=next(spec).split();labels.append(label)
  rows=[]
  for j in range(int(k)):
   dest,_,*ls=map(int,next(spec).split());rows.append((dest,ls))
  laws.append(rows)
 cnt=collections.Counter();bad=collections.Counter()
 for j in range(4 if p=='1' else 5):
  e=np.fromfile(p+'edges'+str(j),'i').reshape(-1,3)
  op=e[e[:,2]>=0];cnt.update(op[:,2].tolist())
  for i,t,k in op[random.sample(range(len(op)),100)]:
   s=Solver(name='m22',bootstrap_with=r)
   for l,pr in laws[k]:
    if all(states[i,x] for x in pr if x<700):
     s.add_clause([atom(l)]+[-atom(x-700) for x in pr if x>=700])
   if not s.solve():bad[labels[k]]+=1
   if not (all(not s.solve(assumptions=[-atom(int(x))]) for x in a[t])):
    print("FAIL",p,i,t,k,labels[k],a[i],a[t],s.solve(),[s.solve(assumptions=[-atom(int(x))]) for x in a[t]]);raise SystemExit
   s.delete()
   assert ic[i]==ic[t] or A[ic[i],ic[t]]
 print("conflicts",bad);print(p,sum(cnt.values()),[(labels[k],n) for k,n in cnt.most_common(7)],flush=True)
 if p=='1':
  import csv
  q=np.array([int(r['reserve_index']) for r in csv.DictReader(open('../caps/candidates.csv'))])
  for g,mapping in [graph(p+'sat'),d]:
   assert (mapping[q]>=0).all()
   u,counts=np.unique(mapping[q],return_counts=True)
   print(len(u),counts.max(),int(counts@(g[u][:,u].astype(int)@counts)+counts@(counts-1)//2))
