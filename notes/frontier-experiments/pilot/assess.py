from common import *
from reduce import reduce
r=list(reduce(r))
import csv
from topology_by_example.pair_coverage import Theory
t=Theory(v,[(str(i),x) for i,x in enumerate(r)])
rows=sorted([json.loads(l) for j in range(4) for l in open('answer'+str(j))],key=lambda z:(len(z[0]),z[0]))
def status(d,c):
 if d['status']!='unknown':return d['status']
 if d.get('conditional_incomplete') or d.get('matches_incomplete') or d['impact']['incomplete']:return 'timeout'
 if c!='[]':return 'conditional'
 return 'linked' if any(d['impact'][k] for k in ['if_yes','if_no']) else 'clean'
print('all',len(rows))
for k,g in itertools.groupby(rows,lambda z:len(z[0])):
 print(k,collections.Counter(status(d,c) for a,q,d,c,h in g))
import extra
hit=extra.lookup()
print("extra",collections.Counter(len(a) for a,q,d,c,h in rows if status(d,c)=="clean" and hit(a)))
pool=[tuple(a) for a,q,d,c,h in rows if status(d,c)=="clean" and not hit(a)]
def closure(a):
 return set(t.encode(t.consequences([t.literals[ids[i]] for i in a])))
C={a:closure(a) for a in pool}
strong={a for a in pool for z in pool if a!=z and all(ids[i] in C[a] for i in z) and (C[a]!=C[z] or a>z)}
import extra
hit=extra.lookup()
print("extra",collections.Counter(len(a) for a,q,d,c,h in rows if status(d,c)=="clean" and hit(a)))
pool=[a for a in pool if a not in strong]
print('antichain',len(pool),'distinct closures',len({frozenset(x) for x in C.values()}))
w=list(p)
def near(a):
 for i in a:
  y=bits(set(a)-{i})
  yield y.bit_count(),w[(y&-y).bit_length()-1]
support={a:list(near(a)) for a in pool}
freq=collections.Counter(i//2 for a in pool for i in a)
print('common',[(names[i],f) for i,f in freq.most_common(8)])
def choose(count,cap):
 use=collections.Counter();pairs=set();chosen=[]
 for a in sorted(pool,key=lambda a:(-min(x for x,y in support[a]),sum(freq[i//2] for i in a),a)):
  u=[i//2 for i in a]; double=set(itertools.combinations(u,2))
  if any(use[x]>=cap for x in u) or double & pairs:continue
  chosen.append(a);use.update(u);pairs.update(double)
  if len(chosen)==count:break
 return chosen
sel=choose(100,3)
print('selected',len(sel),len({i//2 for a in sel for i in a}),collections.Counter(map(len,sel)))
with open('screen.csv','w') as f:
 o=csv.writer(f);o.writerow(['arity','query','outcome','additional construction','antichain','selection','near witnesses in literal order (count, example)','details'])
 for a,q,d,c,h in rows:
  z=tuple(a)
  o.writerow([len(a),q,status(d,c),hit(a),z in pool,sel.index(z)+1 if z in sel else '',json.dumps(list(near(a))),h or (c if c!='[]' else str(d.get('impact','')))])
for i,a in enumerate(sel):print(i+1,*(lit[x] for x in a),min(n for n,_ in support[a]))
