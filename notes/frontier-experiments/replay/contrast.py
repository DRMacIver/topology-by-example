import itertools
from replay import *
import random
rng=random.Random(887)
b,ids,r,k=state('now')
names=set(json.load(open('laws.json'))[1]);mask=sum(1<<i for i,w in enumerate(k) if w in names)
def info(a):
 m=(1<<len(k))-1
 for j in a:m&=~b[j^1]
 z=0;h=[]
 for i in a:
  y=(1<<len(k))-1
  for j in a:
   if i!=j:y&=b[j]
  assert y and not y&b[i]
  z|=y;h.append(y.bit_count())
 return min(h),(z&m&mask).bit_count()
records={}
for source in ('higher','draws'):
 groups=collections.defaultdict(list)
 for l in itertools.islice(open(source),43997 if source=="draws" else None):
  a=tuple(map(int,l.split()))
  if 3<=len(a)<=8:groups[len(a)].append(a)
 for n,aa in sorted(groups.items()):
  print(source,n,len(aa),len(set(aa)))
  for a in rng.sample(sorted(set(aa)),min(500,len(set(aa)))):
   records.setdefault(a,[]).append(source)
  if source=='higher' and n<=6:
   pool=rng.sample(aa,min(len(aa),10000))
   ordered=sorted(pool,key=lambda a:(info(a)[1],-info(a)[0]))
   for a in ordered[:300]:records.setdefault(a,[]).append('low-missing')
   for a in sorted(pool,key=lambda a:-info(a)[0])[:300]:records.setdefault(a,[]).append('high-support')
with open('contrast','w') as f,open('contrast.jsonl','w') as j:
 for a,x in records.items():
  print(*a,file=f);print(json.dumps([a,x,*info(a)]),file=j)
