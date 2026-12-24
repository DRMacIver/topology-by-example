from replay import *
p="diversity/7";idx=np.load(p+'idx.npy')
rev=np.zeros(idx.max()+1,dtype=int);rev[idx]=np.arange(len(idx))
f=np.load(p+'later.npz');ptr,hit=f['ptr'],f['idx']
keys=state('now')[3]
for method in ['random','gap','plus']:
 counts=collections.Counter()
 for seed in range(5):
  q=rev[np.load(p+method+str(seed)+'.npy')]
  for t in q:counts.update(hit[ptr[t]:ptr[t+1]])
 print(method,[(keys[x][:90],n/5) for x,n in counts.most_common(4)])
import csv
group={j for j,k in enumerate(keys) if k.startswith(('sierpinski-plus-discrete-','excluded-point-countable-plus-discrete-')) and k.endswith(('power-set-reals','supercontinuum'))}
assert len(group)==4
touch=np.diff(np.r_[0,np.cumsum(np.isin(hit,list(group)))][ptr])>0
with open(p+'family.csv','w') as f:
 w=csv.writer(f);w.writerow(['method','seed','size','union'])
 for method in ['random','caps','gap','plus','balanced','near','logic','propGap']:
  for seed in range(5):
   name=method+str(seed) if method!='caps' else 'capOrder'+str(seed)+'q'
   q=rev[np.load(p+name+'.npy')]
   for n in [500,1000,2500,5000,7500,10000]:w.writerow([method,seed,n,touch[q[:n]].sum()])
