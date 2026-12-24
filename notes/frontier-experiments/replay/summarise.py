from choose import *
from math import ceil
n,v,r,p=json.load(open('now/pool.json'))
names=set(json.load(open('laws.json'))[1])
props={s*v[x] for x in n for s in (1,-1)}
C=np.array([len(props.intersection(row)) for row in p.values()])
N=np.array([w in names for w in p])
rows=list(csv.DictReader(open('maxima.csv')))
assert len(rows)==207847
P,A,B,D,H=np.array([[int(z[x]) for x in ('portfolio','best','named','two_signs','matches')] for z in rows]).T
assert P.sum()==10000 and np.all(A>=B) and np.all(A>=D)
assert (A<0).sum()==3 and (B<0).sum()==379
print(np.percentile(A,[0,.01,.1,1,5,10,25,50,75,90,100]))
print(collections.Counter(H.tolist()))
with open('coverage.csv','w') as f:
 w=csv.writer(f);w.writerow('minimum_known fraction profiles named_profiles reserve_excluded portfolio_excluded named_only_excluded require_two_target_signs_excluded'.split())
 for t in range(314):
  row=[t,round(t/313,6),sum(C>=t),sum((C>=t)&N),sum(A<t),sum((A<t)&(P==1)),sum(B<t),sum(D<t)]
  w.writerow(row)
  if t in {ceil(313*x/100) for x in (0,10,20,25,30,40,50,60,70,75,80,85,90,95,98,99,100)}|{250,275,300,310,312}:print(*map(int,row[:1]+row[2:]))
print('top',collections.Counter(z['profile'] for z in rows if 0<int(z['best'])<157).most_common(6))
with open('coverage-by-query.csv','w') as f:
 w=csv.writer(f);w.writerow(['query',*rows[0]])
 for l,z in zip(open('survivors'),rows,strict=True):
  w.writerow([query(tuple(map(int,l.split()))),*z.values()])
