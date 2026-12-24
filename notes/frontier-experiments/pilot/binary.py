from engine import e
import json, itertools
k=json.load(open('kb.json'));s=[x['id'] for x in k['spaces'] if not x['requires']]
m={p:1<<(2*i) for i,p in enumerate(sorted(e.properties()))}
out={}
n=bad=0
def run(rr):
 global n,bad
 for block in itertools.batched(rr,256):
  for name,d in zip(block,e.eval_recipes_batch(block),strict=True):
   n+=1
   if not d['consistent'] or d['uses_hypothetical']:bad+=1;continue
   a=sum(m[x] for x in d['true_properties'])+2*sum(m[x] for x in d['false_properties'])
   out.setdefault(a,name)
import random
rng=random.Random(20261224)
for op in ('sum','product','wedge'):
 run(op+'('+rng.choice(s)+','+rng.choice(s)+')' for _ in range(75000))
 print(op,n,bad,len(out))
json.dump(list(out.items()),open('binary.json','w'))
