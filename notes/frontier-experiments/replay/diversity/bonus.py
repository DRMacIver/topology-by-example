from replay import *
import ctypes as c,csv,sys
P='diversity/'
class View(c.Structure):_fields_=[('ptr',c.c_void_p),('idx',c.c_void_p),('w',c.c_double)]
pick=c.CDLL(P+'picker.dylib').pick
pick.restype=None
def load(n):
 f=np.load(p+n+'.npz');return f['ptr'],f['idx']
def flat(x):
 assert x.max()<65536
 return np.arange(0,300001,3,dtype='i'),np.ascontiguousarray(x,dtype='u2')
def evaluate(q):
 w=collections.Counter();sums={};shared=0;n=0;ex=0
 for j,t in enumerate(q,1):
  h=hit[ptr[t]:ptr[t+1]]
  if len(h):
   mask=0
   for x in h:mask|=sums.get(x,0)
   shared+=mask.bit_count()
   bit=1<<n
   for x in h:sums[x]=sums.get(x,0)|bit
   w[int(h[0])]+=1;n+=1
  elif y[t]==-1:ex+=1
  if j in (100,500,1000,2500,5000,7500,10000):
   yield [j,n,ex,len(w),n-len(w),max(w.values(),default=0),n*n/max(1,sum(v*v for v in w.values())),max((v.bit_count() for v in sums.values()),default=0),shared]
for i in map(int,sys.argv[1:]):
 p=P+str(i);idx=np.load(p+'idx.npy');a=data(dates[i])[idx].astype('i');u=a//2
 y=np.load(dates[i]+'/y.npy')[idx];ptr,hit=load('hit')
 assert np.array_equal(y>0,np.diff(ptr)>0)
 features={'prop':flat(u),'literal':flat(a),'pair':flat(np.unique(np.sort(u[:,[0,0,1]]*313+u[:,[1,2,2]]).ravel(),return_inverse=True)[1].reshape(u.shape))}
 for k in ['logic','near','gap']:features[k]=load(k)
 for v in features.values():assert v[0].dtype==np.int32 and v[1].dtype==np.uint16 and np.diff(v[0]).min()>0
 methods={'random':{},**{k:{k:1} for k in features},'balanced':{'prop':1,'pair':10},'mix':{'prop':1,'pair':10,'logic':.15,'near':.5},'mixgap':{'prop':1,'pair':10,'logic':.15,'gap':.5}}
 if "bonus" in sys.argv[0]:methods={"pairgap":{"pair":1,"gap":.03},"plus":{"pair":1,"gap":.3},"propGap":{"prop":1,"gap":1}}
 with open(p+'extra.csv','w') as f:
  writer=csv.writer(f);writer.writerow('window seed method size hits sat distinct collateral firstmax effective max shared'.split())
  for seed in range(5):
   order=np.random.default_rng(3900+seed).permutation(len(a)).astype('i')
   for name,weights in methods.items():
    arr=(View*len(weights))(*(View(*(v.ctypes.data for v in features[k]),w) for k,w in weights.items()))
    q=np.empty(10000,dtype='i')
    pick(c.c_void_p(order.ctypes.data),c.c_void_p(q.ctypes.data),len(weights),arr)
    assert len(set(q))==10000
    np.save(p+name+str(seed),idx[q])
    for row in evaluate(q):writer.writerow([i,seed,name,*row])
   f.flush()
   print(i,seed,flush=True)
