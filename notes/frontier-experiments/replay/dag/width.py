import numpy as np,sys,csv
from scipy.sparse import csr_matrix
from scipy.sparse.csgraph import maximum_bipartite_matching
def graph(name):
 order=np.fromfile(name+'order','i');n=len(order)
 lens=np.fromfile(name+'lens','i')
 col=np.fromfile(name+'targets','i')
 m=np.load(name+'map.npy');rev=np.empty(n,'i');rev[order]=np.arange(n)
 good=m>=0;m[good]=rev[m[good]]
 a=csr_matrix((np.ones(len(col),dtype=bool),rev[col],np.r_[0,np.cumsum(lens)]),shape=(n,n))
 assert a.nnz==len(col)
 return a,m
def antichain(a):
 pair=maximum_bipartite_matching(a,perm_type='column')
 L=pair<0;R=np.zeros(len(L),bool)
 b=a.T.tocsr()
 while True:
  reach=b@L
  if np.array_equal(R,reach):break
  R=reach
  L=(pair<0)|R[pair]
 keep=L&~R
 assert keep.sum()==(pair<0).sum() and not (a@keep)[keep].any()
 return keep,pair
if __name__=='__main__':
 p=sys.argv[1];levels=np.load('../caps/'+p+'cov.npy')
 shadow=np.loadtxt('../caps/shadow',dtype=int)[:,1]==0 if p=='1' else None
 for kind in ['sat','op']:
  name=p+kind;a,m=graph(name)
  with open(name+'width.csv','w') as f:
   w=csv.writer(f);w.writerow('scope threshold triples scc width max_scc'.split())
   for scope in (['all','clean'] if p=='1' else ['all']):
    for t in [75,80,81,82,83,85,87,90,91,92,93,94,95,98,101]:
     mask=(levels*100<t*(313 if p=='1' else 305))&(m>=0)&~np.load(p+"exclude.npy")
     if scope=='clean':mask&=shadow
     cnt=np.bincount(m[mask],minlength=a.shape[0]);idx=np.flatnonzero(cnt)
     mat=a[idx][:,idx];keep,pairs=antichain(mat);rev,rp=antichain(mat.T.tocsr());assert rev.sum()==keep.sum()
     line=[scope,t,mask.sum(),len(idx),keep.sum(),cnt.max()];print(name,*line,flush=True);w.writerow(line);f.flush()
     np.savez(name+scope+str(t),allow=idx[keep],reverse=idx[rev],pairs=pairs)
