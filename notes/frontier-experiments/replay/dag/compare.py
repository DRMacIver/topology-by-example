from width import *
import ctypes as c,collections,os
p=sys.argv[1];scope='clean' if p=='1' else 'all'
A,m=graph(p+'op');B=A.T.tocsr();S,u=graph(p+'sat')
lib=c.CDLL('./batch.dylib');lib.group.restype=None
def P(a):
 assert a.flags.c_contiguous
 return c.c_void_p(a.ctypes.data)
def before(name):return np.load('../caps/'+p+name+'.npy')
cov=before('cov');ptr=before('gapptr');v=np.fromfile('../caps/'+p+'gap','u2')
N=len(m);bucket=np.empty((N,4),'i');out=np.empty(10000,'i')
ok=(m>=0)&~np.load(p+"exclude.npy")
if p=='1':ok&=np.loadtxt('../caps/shadow',dtype=int)[:,1]==0
else:
 h=before('hitptr');hit=np.fromfile('../caps/0hit','u2')
 no=np.zeros(N,bool)
 for j in range(3):no[j::3]=np.load('no%d.npy'%j)
 assert not no[np.diff(h)>0].any()
def first(q,labels):
 return q[np.sort(np.unique(labels[q],return_index=True)[1])]
def measure(q):
 s=m[q];unique,num=np.unique(s,return_counts=True)
 pairs=int(num@(A[unique][:,unique].astype(np.int64)@num)+(num@(num-1))//2)
 base=[len(q),len(unique),pairs,max(np.bincount(col).max() for col in bucket[q].T)]
 if p=='1':return base
 d={};cnt=collections.Counter();matched=[];k=0;sh=0
 for j in q[h[q+1]>h[q]]:
  v=hit[h[j]:h[j+1]];bit=1<<k;prev=0;cnt[v[0]]+=1
  for x in v:
   b=d.get(x,0);prev|=b;d[x]=b|bit
  sh+=prev.bit_count();k+=1
  if k==500:matched=[max(i.bit_count() for i in d.values()),200*sh/(k*(k-1))]
 return base+[k,no[q].sum(),max(i.bit_count() for i in d.values()),200*sh/(k*(k-1)),len(cnt),k*k/sum(y*y for y in cnt.values()),*(matched or [0,0])]
def pick(seq,cap=10001,cone=0):
 n=lib.choose(len(seq),P(seq),P(ptr),P(v),P(bucket),P(out),cap,N,P(m),P(A.indptr),P(A.indices),P(B.indptr),P(B.indices),cone)
 return out[:n].copy()
with open(p+'compare.csv','w') as f:
 w=csv.writer(f);w.writerow(('seed threshold method n distinct comparable bucket'+(' hits no peak pair_pct keys effective peak500 pct500' if p=='0' else '')).split())
 for seed in range(5):
  lib.group(N,P(ptr),P(v),P(bucket),7400+seed)
  order=np.random.default_rng(9031+seed).permutation(N).astype('i')
  for t in ([93,94,95,98,101] if p=='1' else [87,90,93,95,98,101]):
   seq=order[ok[order]&(cov[order]*100<t*(313 if p=='1' else 305))]
   def emit(method,q):
    res=measure(q);w.writerow([seed,t,method,*res])
    if method.startswith(('sink','source')):assert not res[2]
    if seed==0:np.save(p+str(t)+method,q)
   emit('random',seq[:10000]);emit('gap',pick(seq));emit('g10',pick(seq,10))
   reps=first(seq,m);emit('scc',pick(reps))
   for kind,lab in [('sat',u),('op',m)]:
    sets=np.load(p+kind+scope+str(t)+'.npz')
    for name,key in [('sink','allow'),('source','reverse')]:
     if kind=='sat' and key=='reverse':continue
     eligible=np.zeros(N,bool);eligible[sets[key]]=True
     sub=first(seq[eligible[lab[seq]]],lab)
     assert len(sub)==len(sets[key])
     if kind=='sat':emit('sat',pick(sub));continue
     emit(name,pick(sub));emit(name+'Cone',pick(sub,cone=1));emit(name+'Cap',pick(sub,10,1))
   print(seed,t,flush=True);f.flush()
