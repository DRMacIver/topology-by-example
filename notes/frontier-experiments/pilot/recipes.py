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
run(s)
for op in e.operators():
 if op['has_lean'] and op['transfer_count']:
  run(op['id']+'('+','.join([x]*op['arity'])+')' for x in s)
  print(op['id'],n,bad,len(out))
json.dump(list(out.items()),open('expanded.json','w'))
