import collections,json,math,csv,numpy as np
from pathlib import Path
root=Path('blind')
key=[list(map(int,l.split())) for l in open(root/'key')]
q={int(i):s for i,s in (l.strip().split(' ',1) for l in open(root/'questions'))}
labels={}
for l in open(root/'ratings'):
 i,g,r=l.strip().split(' ',2);i=int(i);assert i not in labels and i in q and g in ('T','A')
 labels[i]=g,r
deep={}
for path in root.glob('depth[0-4]'):
 for line in open(path):
  j,a,s,r=json.loads(line);deep[j]=(s,r)
assert len(deep)==len(key)
groups=[95,98,101]
with open(root/'audit.csv','w') as f:
 w=csv.writer(f);w.writerow(['id','reserve','thresholds','query','rating','reason','deep','detail'])
 for i,k,*ts in key:
  w.writerow([i,k,' '.join(map(str,ts)),q[i],*labels.get(i,('-','')),*deep[i]])
def wilson(x,n):
 z=1.96;p=x/n;k=1+z*z/n
 mid=(p+z*z/(2*n))/k;d=z*math.sqrt(p*(1-p)/n+z*z/(4*n*n))/k
 return [round(100*a,1) for a in (mid-d,mid+d)]
co=np.array([[t in ts for t in groups] for i,k,*ts in key],int)
assert np.all(co.sum(0)==100)
print('sample overlap',co.T@co)
for j,t in enumerate(groups):
 r=collections.Counter(labels.get(i,('-',))[0] for i,k,*ts in key if t in ts)
 print(t,r,wilson(r['T'],100),collections.Counter(deep[i][0] for i,k,*ts in key if t in ts))
for hit in ['T','TA']:
 y=np.array([labels.get(i,('-',))[0] in hit for i,k,*ts in key],int)
 weight=np.random.default_rng(4837).exponential(size=(10000,len(key)))
 prob=(weight@(co*y[:,None]))/(weight@co)
 for i,j in [(0,1),(0,2),(1,2)]:print(hit,groups[j],'-',groups[i],np.round(np.quantile(100*(prob[:,j]-prob[:,i]),[.025,.975]),1))
print('portfolios')
for t in groups:
 a=set(np.load(root/f'{t}.npy'))
 print(t,[len(a&set(np.load(root/f'{s}.npy'))) for s in groups])
