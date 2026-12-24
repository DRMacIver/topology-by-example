from replay import *
import csv
rng=np.random.default_rng(113)
def select(a,order,maxpair,maxprop,n):
 p=collections.Counter();pair=collections.Counter();out=[]
 for j in order:
  x,y,z=map(int,a[j]//2)
  if p[x]>=maxprop or p[y]>=maxprop or p[z]>=maxprop or pair[x,y]>=maxpair or pair[x,z]>=maxpair or pair[y,z]>=maxpair:continue
  p.update([x,y,z]);pair.update([(x,y),(x,z),(y,z)])
  out.append(j)
  if len(out)==n:break
 return out
o=csv.writer(open('concentration.csv','w',buffering=1))
o.writerow('revision strategy count survivors excluded witnessed distinct_first first_max first_top10 effective_first'.split())
for d in dates[:-1]:
 while not Path(d+'/y.npy').exists() or (d!=dates[0] and not Path(d+'/score.npy').exists()):time.sleep(10)
 time.sleep(1)
 a=data(d); y=np.load(d+'/y.npy')
 valid=np.flatnonzero(y>=-1);rand=rng.permutation(valid)
 score=np.load(d+'/score.npy') if d!=dates[0] else rng.random(len(y))
 order=valid[np.argsort(-score[valid])]
 for label,t in [('random',rand[:10000]),('strict',select(a,rand,1,160,10000)),('rank',order[:10000]),('balanced',select(a,order,3,180,10000))]:
  z=y[t];ct=np.bincount(z[z>0]);u=np.sort(ct)[::-1]
  o.writerow([d,label,len(t),(z==0).sum(),(z<0).sum(),len(z[z>0]),(ct>0).sum(),u[0] if len(u) else 0,u[:10].sum(),round(u.sum()**2/max(1,u@u),1)])
