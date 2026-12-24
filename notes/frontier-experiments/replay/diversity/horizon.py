exec(open('diversity/run.py').read().split('for i in map(int')[0])
i=int(sys.argv[1]);p=P+str(i)
ptr,hit=load('later');cause=np.load(p+'cause.npy');y=-(cause>0).astype(int)
idx=np.load(p+'idx.npy');rev=np.zeros(idx.max()+1,dtype=int);rev[idx]=np.arange(len(idx))
with open(p+'extended.csv','w') as f:
 w=csv.writer(f);w.writerow('window seed method size hits sat distinct collateral firstmax effective max shared satgroups satmax'.split())
 for path in sorted(Path(P).glob(str(i)+'[a-z]*[0-4].npy')):
  name=path.stem[1:-1];seed=path.stem[-1];q=rev[np.load(path)]
  assert np.array_equal(idx[q],np.load(path))
  for r in evaluate(q):
   a=cause[q[:r[0]]];c=collections.Counter(a[a>0]);w.writerow([i,seed,name,*r,len(c),max(c.values(),default=0)])
  h=q[np.diff(ptr)[q]>0]
  if len(h)>=500:
   r=list(evaluate(h[:500]))[-1];r[0]=-500;w.writerow([i,seed,name,*r,0,0])
