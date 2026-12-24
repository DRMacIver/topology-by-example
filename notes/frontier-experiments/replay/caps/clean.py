import numpy as np,ctypes as c,sys,csv
p=sys.argv[1];lib=c.CDLL('./selector.dylib');lib.group.restype=None
cov=np.load(p+'cov.npy');ptr=np.load(p+'gapptr.npy');v=np.fromfile(p+'gap','u2');N=len(cov)
assert ptr[-1]==len(v) and np.diff(ptr).min()>0 and v.max()<22000
def P(x):return c.c_void_p(x.ctypes.data)
g=np.empty((N,4),'i');out=np.empty(10000,'i')
full=np.loadtxt('shadow',dtype=int)[:,1]
with open('2size.csv','w') as f:
 w=csv.writer(f);w.writerow('seed threshold cap n maxbucket'.split())
 for seed in range(5):
  lib.group(N,P(ptr),P(v),P(g),7400+seed)
  order=np.random.default_rng(seed+9031).permutation(N).astype('i')
  for t in (75,80,81,82,83,85,87,90,95,98,101):
   seq=order[cov[order]*100<t*(313 if p=='1' else 305)]
   seq=seq[full[seq]==0]
   for cap in (-1,0,100,50,25,10,5):
    n=lib.pick(len(seq),P(seq),P(ptr),P(v),P(g),P(out),cap if cap>0 else 10001,1 if cap==-1 else 3,N)
    q=out[:n];peak=max(np.bincount(x).max() for x in g[q].T)
    assert (cap<=0 or peak<=cap) and len(np.unique(q))==n
    w.writerow([seed,t,cap,n,peak])
    np.save(f'2-{seed}-{t}-{cap}',q)
   f.flush()
  print(seed,flush=True)
