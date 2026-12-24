"""One further experiment, adding a compulsory isolated point over the unique nonisolated point."""
from measure import *
keep='first-countable countably-compact compact lindelof countable countably-infinite countable-tightness sequential frechet-urysohn cardinality-at-most-c cardinality-at-most-2-to-c cardinality-c cardinality-2-to-c cardinality-aleph-one cardinality-less-than-c cardinality-less-than-2-to-c separable'.split()
negative='alpha-1 alpha-1-5 alpha-2 alpha-3 alpha-4'.split()
for label,sel in [('fan',['7']),('fan-easy',['2','5','6','7','9','10']),('fan-all',list(ideas))]:
 rules,_=config(sel)
 s=Solver(name='m22',bootstrap_with=base+rules)
 witnesses={}
 for key,row in p.items():
  if not {v['almost-discrete'],v['t1']}<=set(row):continue
  facts=enc(literals('almost-discrete t0 ~t1 ~k2-hausdorff ~locally-hausdorff'))
  facts+=[i for i in row if abs(i) in {v[x] for x in keep} or -i in {v[x] for x in negative}]
  witnesses.setdefault(tuple(close(s,facts)),key)
 print(label,len(witnesses))
 json.dump({"compulsory("+k+")":row for row,k in witnesses.items()},open(label+".json","w"))
 cols=collections.defaultdict(int)
 for j,row in enumerate(witnesses):
  for i in row:cols[i]|=1<<j
 with open(label+'.ops','w') as f:
  for l in open(BASE/'survivors'):
   a,b,c=map(int,l.split());mask=cols[ids[a]]&cols[ids[b]]&cols[ids[c]]
   if mask:print(a,b,c,'fan','compulsory('+list(witnesses.values())[(mask&-mask).bit_length()-1]+')',file=f)
