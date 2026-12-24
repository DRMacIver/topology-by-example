from choose import *
import math
rng=np.random.default_rng(312)
def jol(x,y):
 return (x&y).bit_count()/max(1,(x|y).bit_count())
def metrics(mask):
 return [int(max(mask)),round(float(np.mean(mask)),1),round(float(np.quantile(mask,.95)),1)]
def test(label,A,fh):
 a=np.array(A);pp=collections.Counter((int(x),int(y)) for z in a//2 for x,y in itertools.combinations(z,2))
 count=np.bincount(a.ravel()//2,minlength=313)
 hits=np.zeros(len(models),dtype='i')
 for c in np.array_split(a,max(1,len(a)//256)):
  hits+=np.sum((models[:,c[:,0]//2]==c[:,0]%2)&(models[:,c[:,1]//2]==c[:,1]%2)&(models[:,c[:,2]//2]==c[:,2]%2),axis=1,dtype='i')
 m=[];cl=[];ct=collections.Counter()
 for z in A:
  x,y,w=z;m.append((b[x]&b[y])|(b[x]&b[w])|(b[y]&b[w]))
  cl.append(sum(1<<j for j in cc[z]));ct.update(cc[z])
 sim=[]
 for i,j in rng.integers(len(a),size=(200000,2)).tolist():
  if i!=j:sim.append((jol(m[i],m[j]),jol(cl[i],cl[j])))
 sim=np.array(sim)
 stats=[label,len(A),int((count>0).sum()),count.max(),max(pp.values()),sum(comb(n,2) for n in pp.values()),*metrics(hits)]
 for z in sim.T:stats+=[round(z.mean(),4),round(np.quantile(z,.99),4),int((z>=.5).sum()),int((z>=.9).sum())]
 fh.writerow(stats)
 print(stats,flush=True)
def verify(A):
 # independent antichain check using the transpose of the closure incidence matrix
 col=[0]*626
 for j,a in enumerate(A):
  for k in cc[a]:col[k]|=1<<j
 for j,(x,y,z) in enumerate(A):assert col[x]&col[y]&col[z]==1<<j
if __name__=='__main__':
 tag=sys.argv[1];cc=readset()
 A=[tuple(map(int,l.split())) for l in open(tag)];verify(A)
 models=np.loadtxt('models',dtype=np.uint8)
 b,ids,r,keys=state('now')
 with open(tag+'-metrics.csv','w') as f:
  fh=csv.writer(f);fh.writerow('set n properties max_use max_pair pair_collisions max_model mean_model p95_model near_mean near_p99 near50 near90 closure_mean closure_p99 closure50 closure90'.split())
  test('selected',A,fh)
  test('random',random.Random(610).sample(sorted(cc),len(A)),fh)
  test('rank',[z[0] for z in rank(cc)[:len(A)]],fh)
