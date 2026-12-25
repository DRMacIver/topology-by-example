from replay import *
import sys
p=sys.argv[1];j=int(sys.argv[2]);d=dates[1] if p=='0' else 'now'
b,ids,r,keys=state(d);s=Solver(name='m22',bootstrap_with=r)
inv={v:i for i,v in enumerate(ids) if v}
def close(t):
 seed=[ids[x] for x in t]
 assert s.solve(assumptions=seed)
 cand=set(s.get_model())
 fixed=set(seed).union(s.propagate(assumptions=seed)[1]);cand-=fixed
 for _ in range(2):
  s.set_phases([-x for x in cand]);assert s.solve(assumptions=seed);cand.intersection_update(s.get_model())
 while cand:
  x=cand.pop()
  if s.solve(assumptions=seed+[-x]):cand.intersection_update(s.get_model())
  else:fixed.add(x)
 return sorted(inv[x] for x in fixed if x in inv)
a=np.load('caps/'+p+'a.npy')
if p=='1':
 cache={}
 for i in range(2):
  for l in open('consequences'+str(i)):
   q,v=l.split(':');cache[q]=v
with open('dag/'+p+'cl'+str(j),'wb') as f:
 for t in a[j::(5 if p=='0' else 1)].tolist():
  k=' '.join(map(str,t))
  z=map(int,cache[k].split()) if p=='1' and k in cache else close(t)
  f.write(sum(1<<i for i in z).to_bytes(80,'little'))
