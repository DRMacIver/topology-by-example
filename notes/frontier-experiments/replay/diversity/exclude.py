from replay import *
for i in [1,0]:
 p='diversity/'+str(i);n,v,r,_=json.load(open(dates[i]+'/pool.json'));N,V,R,_=json.load(open('now/pool.json'))
 def norm(c,inv):return tuple(sorted((inv[abs(j)],j>0) for j in c))
 old={norm(c,{y:x for x,y in v.items()}) for c in r}
 inv={y:x for x,y in V.items()}
 A=[c for c in R if norm(c,inv) in old];B=[c for c in R if norm(c,inv) not in old]
 ids=[s*V[x] for x in master for s in (1,-1)]
 rows=data(dates[i])[np.load(p+'idx.npy')]
 y=np.load(p+'no.npy');print(i,len(A),len(B),flush=True)
 s=Solver(name='m22',bootstrap_with=A+[c+[-1000-k] for k,c in enumerate(B)]+[[-1000-k,999+k] for k in range(1,len(B))])
 for j in y.nonzero()[0]:
  a=[ids[k] for k in rows[j]];lo=-1;hi=len(B)-1
  assert s.solve(assumptions=a) and not s.solve(assumptions=a+[1000+hi])
  while hi>lo+1:
   mid=(lo+hi)//2
   if s.solve(assumptions=a+[1000+mid]):lo=mid
   else:hi=mid
  y[j]=hi+1
 np.save(p+'cause',y)
