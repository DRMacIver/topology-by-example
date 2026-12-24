from replay import *
b,ids,r,_=state('now')
import random
rng=random.Random(5594)
s=Solver(name='m22',bootstrap_with=r)
full=(1<<len(_))-1
def witnessed(a):
 m=full
 for i in a:m&=b[i]
 return bool(m)
with open('draws2','w') as f,open('models2','w') as md:
 for j in range(10000):
  prefix=[];m=full
  for x in rng.sample(range(313),313):
   i=2*x+rng.randrange(2)
   if not s.solve(assumptions=[ids[k] for k in prefix+[i]]):i^=1
   prefix.append(i);m&=b[i]
   if not m:break
  if m:continue
  s.set_phases([k if rng.randrange(2) else -k for k in range(1,s.nof_vars()+1)])
  assert s.solve(assumptions=[ids[k] for k in prefix])
  z=set(s.get_model())
  print(*(int(x not in z) for x in ids[::2]),file=md)
  for i in rng.sample(prefix,len(prefix)):
   trial=[k for k in prefix if k!=i]
   if not witnessed(trial):prefix=trial
  print(*sorted(prefix),file=f)
