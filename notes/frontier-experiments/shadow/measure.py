from shadow import *
from pysat.solvers import Solver
import collections,itertools
names,v,base,p=json.load(open(BASE/'now/pool.json'))
def enc(l):return [v[x] if val else -v[x] for x,val in l]
ids=[y for x in names for y in (v[x],-v[x])]
def lit(i):return ('~' if i%2 else '')+names[i//2]
def query(t):return 'exists(x, '+' & '.join(lit(i)+'(x)' for i in t)+')'
def config(sel,extended=True):
 rules=[];spaces={}
 for i,kind,j,f,c in load(sel,extended):
  if kind=='rule':rules.append([-x for x in enc(f)]+enc([c]))
  else:spaces['shadow-'+i+'-0']=enc(f)
 return rules,spaces
def close(s,a):
 assert s.solve(assumptions=a),a
 fixed=set(a);fixed.update(s.propagate(assumptions=a)[1])
 cand=set(s.get_model())-fixed
 while cand:
  x=cand.pop()
  if s.solve(assumptions=a+[-x]):cand.intersection_update(s.get_model())
  else: fixed.add(x)
 return sorted(fixed)
def run(sel,label,extended=True):
 rules,spaces=config(sel,extended)
 s=Solver(name='m22',bootstrap_with=base+rules)
 extra={}
 if rules:
  for k,a in p.items():
   if all(not set(a).isdisjoint(c) for c in rules):continue
   z=close(s,a)
   if set(z)!=set(a):extra[k]=z
 for k,a in spaces.items():extra[k]=close(s,a)
 print(label,'profiles',len(extra),flush=True)
 json.dump(extra,open(label+'.json','w'))
 cols=collections.defaultdict(int)
 for j,a in enumerate(extra.values()):
  for l in a:cols[l]|=1<<j
 keys=list(extra)
 n=collections.Counter()
 with open(label+'.hits','w') as out:
  for l in open(BASE/'survivors'):
   t=list(map(int,l.split()));a,b,c=(ids[i] for i in t)
   m=cols[a]&cols[b]&cols[c]
   if m:res=keys[(m&-m).bit_length()-1];n['yes']+=1
   elif rules and not s.solve(assumptions=[a,b,c]):res='NO';n['no']+=1
   else:continue
   print(*t,res,file=out)
 print(label,n,flush=True)
if __name__=='__main__':
 for spec in sys.argv[1:]:
  key,spec=spec.split(':')
  run(spec.split(','),key,not key.startswith('bare'))
