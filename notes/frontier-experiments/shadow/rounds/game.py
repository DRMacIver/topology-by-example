import sys,os
sys.path.insert(0,os.path.abspath('..'))
from measure import *
import random,pickle
def read(f):return [tuple(map(int,l.split())) for l in open(f)]
def init(n):
 for j in range(2,n+1):ideas.update(json.load(open(f'r{j}.json')))
 rules,_=config(ideas);sat=Solver(name='m22',bootstrap_with=base+rules)
 row=p|json.load(open('../all.pool'))
 for j in range(2,n+1):row.update(json.load(open(f'r{j}.pool')))
 return sat,row
def masks(row):
 col=collections.defaultdict(int);props=set(ids);reps=[];high=0
 for w in sorted(row,key=lambda w:-len(row[w])):
  bit=1<<len(reps);reps.append(w)
  for l in row[w]:col[l]|=bit
  if len(props.intersection(row[w]))>=251:high|=bit
 return col,reps,high
def check(t,row,sat,b,k,h):
 a=[ids[i] for i in t]
 pos=h;hit=-1
 for l in a:pos&=~b[-l];hit&=b[l]
 if hit:return 'yes'
 if not sat.solve(assumptions=a):return 'no'
 while pos:
  u=pos&-pos;pos-=u
  if sat.solve(assumptions=row[k[u.bit_length()-1]]+a):return 'compatible'
 return 'eligible'
def clean(e,t):
 r=e.run(query(t),max_witnesses=1,timeout_ms=5000)
 if r['status']!='unknown':return r['status']
 if r['conditional'] or r['matches_incomplete'] or r['conditional_incomplete'] or any(r['impact'].values()):return 'flag'
 return 'clean'
def population(n):
 if n>=5:return read("r4.live")+[t for i in range(5,n+1) for t in read(f"r{i}.added")]
 if n==1:return read(BASE/'survivors')+read('../all.eligible')
 return read(f'r{n-1}.live')+read(f'r{n}.added')
if __name__=='__main__':
 n=int(sys.argv[1]);mode=sys.argv[2]
 sat,row=init(n);b,k,h=masks(row)
 a=population(n)
 if mode=='draw':
  e=build(ideas)
  rng=random.Random(24122600+n+1);rng.shuffle(a)
  seen=set(seeds().values())
  for j in range(2,n+1):seen.update(query(t) for t in read(f'r{j}.draw'))
  with open(f'r{n+1}.draw','w') as f,open(f'r{n+1}.screen','w') as g:
   i=0
   for t in a:
    if query(t) in seen or check(t,row,sat,b,k,h)!='eligible':continue
    status=clean(e,t);print(*t,status,file=g)
    if status!='clean':continue
    i+=1;print(i,*(lit(x) for x in t),flush=True);print(*t,file=f)
    if i==10:break
 else:
  stats=collections.Counter()
  with open(f'r{n}.live','w') as f,open(f'r{n}.80','w') as g:
   for t in a:
    y=check(t,row,sat,b,k,h)
    stats[len(t),y]+=1
    if y in ('compatible','eligible'):print(*t,file=f)
    if y=='eligible':print(*t,file=g)
  print(stats)
