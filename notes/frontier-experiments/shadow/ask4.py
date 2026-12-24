from measure import *
import pickle
tag=sys.argv[1]
sel=list(ideas) if tag=='all' else ['2','5','6','7','9','10']
e=build(sel)
def run(q):
 d=e.run(q,max_witnesses=1,timeout_ms=4000)
 assert d['canonical_query']==q
 impact=d.get('impact',{})
 t=d['status']
 if t=='unknown':
  if d['matches_incomplete'] or d['conditional_incomplete'] or impact['incomplete']:t='timeout'
  elif d['conditional']:t='conditional'
  elif impact['if_yes'] or impact['if_no']:t='linked'
  else:t='clean'
 return t
with open(tag+'.tested','w',buffering=1) as f:
 for l in open(tag+'.draw'):
  t=tuple(map(int,l.split()))
  print(*t,run(query(t)),file=f)
