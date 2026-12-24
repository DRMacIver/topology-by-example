from replay import *
import csv,itertools
from scipy.spatial import cKDTree
def encode(values):
 return tuple(sorted(2*master.index(x.lstrip('~'))+int(x.startswith('~')) for x in values))
ranked={}
for r in csv.DictReader(open('../../notes/triple-priorities/status.csv')):
 try:ranked[encode([r['a'],r['b'],r['c']])]=r
 except ValueError:continue
old=json.load(open('../pilot/known.json'))
old={encode([('' if y else '~')+x for x,y in v]):key for key,v in old.items() if len(v)==3 and all(x in master for x,y in v)}
def index(a):return a[0]*1000000+a[1]*1000+a[2]
ri={index(k):v for k,v in ranked.items()}
oi={index(k):v for k,v in old.items()}
print('listed',len(ri),len(oi))
f=csv.writer(open('attention.csv','w',buffering=1))
f.writerow('baseline exposure start_n remaining_next witnessed_next excluded_next remaining_end witnessed_end excluded_end'.split())
rng=np.random.default_rng(344)
for i,d in enumerate(dates[:-1]):
 while not Path(d+'/y.npy').exists() or not Path('now/a.npy').exists():time.sleep(5)
 a=data(d);c=code(a);y=np.load(d+'/y.npy');X=np.load(d+'/X.npy')
 at=np.isin(c,list(ri),kind='sort')
 in_cat=np.isin(c,list(oi),kind='sort')
 before={z['id'] for z in json.load(open(d+'/notes/open-problems-survey/catalogue.json'))['problems']}
 cat=np.isin(c,[k for k,id in oi.items() if id in before],kind='sort')
 other=~(in_cat|at)
 g=np.flatnonzero(other)
 x=np.log1p(X.astype(float));x=(x-x.mean(0))/(x.std(0)+1e-5)
 tree=cKDTree(x[g])
 b,ids,r,k=state('now'); s=Solver(name='m22',bootstrap_with=r)
 def end(u):
  x,z,t=map(int,a[u])
  if b[x]&b[z]&b[t]:return 1
  return 0 if s.solve(assumptions=[ids[x],ids[z],ids[t]]) else -1
 def record(tag,t):
  now=np.array([end(j) for j in t])
  f.writerow([d,tag,len(t),sum(y[t]==0),sum(y[t]>0),sum(y[t]<0),sum(now==0),sum(now>0),sum(now<0)])
 for label,h in [('ranked',at),('catalogued',cat&~at),('later_catalogued',in_cat&~at&~cat)]:
  z=np.flatnonzero(h)
  if not len(z):continue
  record(label,z)
  dist,neigh=tree.query(x[z],k=5)
  record(label+'_controls',g[neigh.ravel()])
  print(d,label,len(z),round(np.median(dist),2),len(np.unique(neigh)))
 record('unlabelled_sample',rng.choice(g,10000,replace=False))
