exec(open('diversity/run.py').read().split('for i in map(int')[0])
i=1;p=P+'1';idx=np.load(p+'idx.npy')
a=data(dates[i])[idx].astype(int)//2
pairs=np.unique(a[:,[0,0,1]]*313+a[:,[1,2,2]],return_inverse=True)[1].reshape(a.shape).tolist()
props=a.tolist()
ptr,hit=load('later');cause=np.load(p+'cause.npy');y=-(cause>0).astype(int)
def schedule(seq):
 counts=[0]*100000;u=[0]*313;chosen=[]
 for cap,lim in [(1,100),(2,160),(3,210),(4,260),(6,300),(10,350),(10000,10000)]:
  later=[]
  for q in seq:
   if any(counts[x]>=cap for x in pairs[q]) or any(u[x]>=lim for x in props[q]):later.append(q);continue
   for x in pairs[q]:counts[x]+=1
   for x in props[q]:u[x]+=1
   chosen.append(q)
   if len(chosen)==10000:return np.array(chosen)
  if cap==1:print(len(chosen))
  seq=later
with open(p+'capextended.csv','w') as f:
 w=csv.writer(f);w.writerow('window seed method size hits sat distinct collateral firstmax effective max shared satgroups satmax'.split())
 for seed in range(5):
  q=schedule(np.random.default_rng(3900+seed).permutation(len(a)).tolist())
  np.save(p+'capOrder'+str(seed)+'q',idx[q])
  for r in evaluate(q):
   c=collections.Counter(cause[q[:r[0]]]);del c[0];w.writerow([i,seed,'caps',*r,len(c),max(c.values(),default=0)])
  h=q[np.diff(ptr)[q]>0];r=list(evaluate(h[:500]))[-1];r[0]=-500;w.writerow([i,seed,'caps',*r,0,0])
