import json,os,time,numpy as np,collections
from pathlib import Path
from pysat.solvers import Solver
dates='85ad1bda4 6e90a6575 b4d66956a d47da058f dc0ec9a8b 8c312222a now'.split()
master=json.load(open('now/pool.json'))[0]
def state(d):
 names,v,r,p=json.load(open(d+'/pool.json'))
 b=collections.defaultdict(int)
 for j,z in enumerate(p.values()):
  bit=1<<j
  for i in z:b[i]|=bit
 ids=[s*v.get(x,0) for x in master for s in (1,-1)]
 return [b[i] for i in ids],ids,r,list(p)
def data(d):
 f=Path(d+'/a.npy')
 if f.exists():return np.load(f)
 names=json.load(open(d+'/pool.json'))[0]
 m=np.array([2*master.index(x)+j if x in master else -1 for x in names for j in range(2)])
 a=m[np.loadtxt(d+'/front',dtype=np.int16)]
 a=np.sort(a[a.min(axis=1)>=0],axis=1).astype(np.int16)
 np.save(f,a)
 return a
def code(a):return a.astype('i')@np.array([1000000,1000,1],dtype='i')
def features(d):
 a=data(d);b,ids,r,keys=state(d)
 full=(1<<len(keys))-1
 names=set(json.load(open('laws.json'))[1]) if d=='now' else {i.stem for i in Path(d+'/content/spaces').iterdir() if i.is_dir()}
 named=sum(1<<i for i,x in enumerate(keys) if x in names)
 print(d,len(keys),named.bit_count(),len(a),flush=True)
 count=np.bincount(a.ravel(),minlength=len(b))
 clauses=collections.Counter(abs(i) for c in r for i in c)
 strength=np.array([clauses[abs(x)] for x in ids])
 X=[np.sort(x[a],axis=1) for x in [count,strength,np.array([i.bit_count() for i in b])]]
 def make(x,y,z):
  u,v,w=b[x],b[y],b[z];i,j,k=b[x^1],b[y^1],b[z^1]
  l,m,n=v&w,u&w,u&v
  t=full^(i|j|k);h=t&(l|m|n)
  return (*sorted((l.bit_count(),m.bit_count(),n.bit_count())),t.bit_count(),h.bit_count(),(t&named).bit_count(),(h&named).bit_count(),((l|m|n)&named).bit_count(),(t&(u|v|w)).bit_count())
 X.append(np.array([make(*map(int,t)) for t in a],dtype='i'))
 np.save(d+'/X',np.column_stack(X).astype('i'))
def step(d,e):
 a=data(d);aa=code(a);nexta=code(data(e));b,ids,r,keys=state(e)
 same=np.isin(aa,nexta,kind='sort')
 y=np.zeros(len(a),dtype='i')
 s=Solver(name='m22',bootstrap_with=r)
 for j in np.flatnonzero(~same):
  x,z,t=map(int,a[j]);m=b[x]&b[z]&b[t]
  if m:y[j]=(m&-m).bit_length()
  elif not all((ids[x],ids[z],ids[t])):y[j]=-3
  elif not s.solve(assumptions=[ids[x],ids[z],ids[t]]):y[j]=-1
  else:y[j]=-2
 np.save(d+'/y',y)
 c=collections.Counter(y[y>0].tolist())
 print('transition',d,e,len(y),int((y==0).sum()),int((y>0).sum()),int((y==-1).sum()),int((y<-1).sum()),len(c),[(keys[i-1][:70],n) for i,n in c.most_common(3)],flush=True)
if __name__=='__main__':
 for i,d in enumerate(dates):
  while not Path(d+'/front').exists() or not Path('laws.json').exists():time.sleep(4)
  if i:step(dates[i-1],d)
  if not Path(d+'/X.npy').exists():features(d)
