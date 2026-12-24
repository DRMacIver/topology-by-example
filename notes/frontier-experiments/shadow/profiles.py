from measure import *
import os
os.chdir(BASE);sys.path.insert(0,str(BASE))
import saturate as sat
os.chdir(R)
from itertools import combinations
for tag,sel in [('easy',['2','5','6','7','9','10']),('all',list(ideas)),('3',['3']),('10',['10'])]:
 rules,_=config(sel)
 s=Solver(name='m22',bootstrap_with=base+rules)
 sat.p=p.copy()
 delta=json.load(open(tag+'.json'))
 if tag in ('easy','all'): delta.update(json.load(open('fan-'+tag+'.json')))
 sat.p=p|delta
 for l in open(tag+'.ops'):
  i,j,k,op,recipe=l.strip().split(maxsplit=4)
  if recipe not in delta:
   args=recipe[len(op)+1:-1].split(',')
   m=sat.evaluate({'arg'+str(h+1):sat.pack([a]) for h,a in enumerate(args)},sat.ops[op][1],sat.base,1)
   delta[recipe]=close(s,[ids[h] for h,x in enumerate(m) if x])
  assert set(ids[int(h)] for h in [i,j,k])<=set(delta[recipe])
 json.dump(delta,open(tag+'.pool','w'))
 with open(tag+'.bits','w') as f:
  n=(len(delta)+63)//64
  print(n,file=f)
  for x in ids:
   w=sum(1<<i for i,row in enumerate(delta.values()) if x in row)
   print(*(w>>(64*j)&(2**64-1) for j in range(n)),file=f)
 cols=collections.defaultdict(int)
 for j,a in enumerate(delta.values()):
  for i in a:cols[i]|=1<<j
 with open(tag+'.derived','w') as f:
  for l in open(BASE/'survivors'):
   a,b,c=map(int,l.split())
   w=cols[ids[a]]&cols[ids[b]]&cols[ids[c]]
   if w:print(a,b,c,list(delta)[(w&-w).bit_length()-1],file=f)
 print(tag,len(delta))
