from choose import *
C={a:t for a,t,_ in records('contrast')}
U=collections.Counter();counts=collections.Counter()
for l in open('contrast.jsonl'):
 a,s,m,n=json.loads(l)
 for label in s:
  v=(label,len(a));counts[v]+=1
  if C.get(tuple(a))=='clean':U[v]+=1
for i,n in sorted(counts.items()):print(*i,n,U[i],round(U[i]/n,3))
