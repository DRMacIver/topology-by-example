from common import *
from engine import e
import csv
s={x['id'] for x in json.load(open('kb.json'))['spaces'] if not x['requires']}
keys=list(p)
qs={query(a):a for a in map(json.loads,open('sample'))}
rng=random.Random(617)
allq={i:qs[r['query']] for i,r in enumerate(csv.DictReader(open('screen.csv'))) if not r['selection'] and r['outcome']=='clean' and not r['additional construction']}
def pairs():
 for j,a in allq.items():
  groups=[]
  for i in a:
   y=bits(set(a)-{i});g=[]
   while y:
    n=y&-y;y-=n
    w=keys[n.bit_length()-1]
    if w in s:g.append(w)
   groups.append(rng.sample(g,min(len(g),6)))
  for g,h in itertools.permutations(groups,2):
   for l,u in itertools.product(g,h):
    for op in ('sum','product','wedge','pointwise-function-space'):
     yield op+'('+l+','+u+')'
rr=list(dict.fromkeys(pairs()))
print(len(rr))
found={}
for block in itertools.batched(rr,256):
 for x,d in zip(block,e.eval_recipes_batch(block),strict=True):
  if not d['consistent'] or d['uses_hypothetical']:continue
  facts=set(d['true_properties'])|{'~'+t for t in d['false_properties']}
  for j,a in allq.items():
   if j not in found and all(lit[i] in facts for i in a):
    found[j]=x;print(j,x)
