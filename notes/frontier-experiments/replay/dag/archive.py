from width import *
import json
for p in '10':
 A,m=graph(p+'op')
 excluded=np.load(p+'exclude.npy')
 shadow=np.loadtxt('../caps/shadow',dtype=int)[:,1]>0 if p=='1' else np.zeros(len(m),bool)
 level=np.load('../caps/'+p+'cov.npy')
 a=np.load('../caps/'+p+'a.npy')
 names=json.load(open('../now/pool.json'))[0]
 usable=(m>=0)&~excluded
 A.sort_indices()
 np.savez_compressed(p+'graph',indptr=A.indptr,indices=A.indices,component=m,excluded=excluded,shadow=shadow,level=level,triples=a,properties=names)
 if p=='1':
  for t in [92,93,94,95,98,101]:
   q=np.flatnonzero(usable&~shadow&(level*100<t*313))
   r=np.load(p+'opclean'+str(t)+'.npz')
   idx=np.unique(m[q]);pair=r['pairs']
   np.savez_compressed(str(t)+'certificate',components=idx,antichain=r['allow'],next_index=pair)
