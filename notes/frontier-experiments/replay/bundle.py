from choose import *
from pathlib import Path
import zipfile,hashlib,shutil
from collections import Counter
from pysat.solvers import Solver
n,v,r,p=json.load(open('now/pool.json'));ids=[v[x]*s for x in n for s in (1,-1)]
s=Solver(name='g4',bootstrap_with=r)
U={query(a):t for a,t,h in records('isolated')}
with open('isolation.csv','w') as f:
 w=csv.writer(f);w.writerow(['query','named_checked_after_literal_filter','depth4','all_pool_minimum_missing','example','missing'])
 for a,r1,r2 in zip(open('isolated'),csv.DictReader(open('isolated.csv')),csv.DictReader(open('isolated-distance.csv')),strict=True):
  q=query(tuple(map(int,a.split())));assert q==r1['query'] and U[q]=='clean'
  if r2['minimum_missing']=='none':
   z=[ids[i] for i in map(int,a.split())]
   assert s.solve(assumptions=z)
   assert not any(s.solve(assumptions=row+z) for row in p.values())
  w.writerow([q,r1['profiles_tested'],U[q],r2['minimum_missing'],r2['example'],r2['missing']])
stats=Counter();allpairs=set();sel=list(csv.DictReader(open('portfolio.csv')))
for row,key in zip(csv.DictReader(open('trial.csv')),csv.DictReader(open('trial-key.csv')),strict=True):
 assert row['trial']==key['trial'] and row['query']==sel[int(key['portfolio'])-1]['query']
 import re
 prop=re.findall('([a-z0-9-]+)\\(x\\)',row['query'])
 assert len(prop)==3
 for pair in itertools.combinations(prop,2):assert pair not in allpairs;allpairs.add(pair)
 stats[key['has_one_fact_candidate'],key['score_band']]+=1
assert set(stats.values())=={50} and len(stats)==4
print('Trial strata',stats)
with open('runs.csv','w') as f:
 w=csv.writer(f);w.writerow(['from','to','frontier','survived','witness','exclusion','other','different_first_witnesses'])
 for l in open('replay.log'):
  if l.startswith('transition'):w.writerow(l.split()[1:9])
with open('reserve.csv','w') as f:
 w=csv.writer(f);w.writerow(['query','minimum_missing_named','example','missing'])
 for l,z in zip(open('survivors'),csv.DictReader(open('all-distance.csv')),strict=True):
  w.writerow([query(tuple(map(int,l.split()))),z['minimum_missing'],z['example'],z['missing']])
with open('review.csv','w') as f:
 w=csv.writer(f);w.writerow(['trial','attempt','time_or_token_budget','outcome','construction_or_lemma','other_tasks_resolved','source','review_status','notes'])
 for i in range(1,201):w.writerow([i,1]+['']*7)
