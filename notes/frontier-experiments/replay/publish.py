from choose import *
from leverage import getpool
import math
from collections import defaultdict
A=[(tuple(a),pr,x) for a,pr,x in json.load(open('depth.json'))]
valid={a for a,t,h in records('depth') if t=='clean'}
assert len({a for a,t,h in records('depth')})==len(A)
cc=readset()
pool=[(a,p,x) for a,p,x in A if a in valid and a in cc]
print('depth retained',len(pool),flush=True)
if len(pool)<10000:
 more=portfolio(cc,rank(cc),16000,[(1,105),(2,155),(3,195),(5,220),(8,260),(12,320)])
 checked={a for a,t,h in records('refill') if t=='clean'}
 pool=[z for z in more if z[0] in valid or z[0] in checked]
 if len(pool)<10000:
  with open('refill','w') as f:
   for a,p,x in more:
    if a not in valid:print(*a,file=f)
  sys.exit(7)
pool=pool[:10000]
assert len(pool)==10000
names,b,k,named=getpool()
lookup={z:j for j,z in enumerate(k)}
def signed(t):return ('~' if t%2 else '')+master[t//2]
def info(a):
 out=[]
 for i in a:
  y,z=[j for j in a if j!=i];m=b[y]&b[z]
  assert m and not m&b[i]
  h=m&named&~b[i^1]
  w=(m&named&b[i^1]) or (m&named) or m
  j=(w&-w).bit_length()-1
  out.append([signed(i),m.bit_count(),h.bit_count(),k[j],('refuted' if (b[i^1]>>j)&1 else 'missing')])
 return out
with open('portfolio','w') as f,open('portfolio.csv','w') as g,open('evidence.jsonl','w') as h:
 w=csv.writer(g)
 w.writerow(['id','query','ranking_model_output','min_deletion_support','compatible_named','one_fact_named','forced_signs','example_without_first','example_without_second','example_without_third'])
 for j,(a,score,x) in enumerate(pool,1):
  near=info(a);assert sum(n[2] for n in near)==x[15]
  print(*a,file=f);w.writerow([j,query(a),round(score,5),x[9],x[14],x[15],len(cc[a]),*[n[3] for n in near]])
  print(json.dumps(dict(id=j,query=query(a),deletions=near,closure=[signed(i) for i in cc[a]])),file=h)
# Blocked contrast. No unsigned property pair repeated across 200 tasks.
rng=random.Random(234)
strata=defaultdict(list)
for j,(a,score,x) in enumerate(pool,1):strata[int(x[15]>0)].append((score,j,a))
pairs=set();used=collections.Counter();trial=[]
for h,items in strata.items():
 items.sort()
 for group,piece in zip(['low','high'],[items[:len(items)//3],items[-(len(items)//3):]]):
  rng.shuffle(piece);count=0
  for _,j,a in piece:
   p=[t//2 for t in a];pp=set(itertools.combinations(p,2))
   if pp & pairs or any(used[t]>=6 for t in p):continue
   pairs.update(pp);used.update(p);trial.append((j,query(a),h,group));count+=1
   if count==50:break
  print('trial',h,group,count)
rng.shuffle(trial)
with open('trial.csv','w') as f,open('trial-key.csv','w') as g:
 w=csv.writer(f);w.writerow(['trial','query']);v=csv.writer(g);v.writerow(['trial','portfolio','has_one_fact_candidate','score_band'])
 for i,(j,q,h,group) in enumerate(trial,1):w.writerow([i,q]);v.writerow([i,j,h,group])
