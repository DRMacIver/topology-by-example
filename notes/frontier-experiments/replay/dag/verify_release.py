"""Check the delivered antichain and Dilworth certificates using NumPy and SciPy."""
import csv
from collections import Counter
import numpy as np
from scipy.sparse import csr_matrix
z=np.load('1graph.npz')
m=z['component'];n=len(z['indptr'])-1
a=csr_matrix((np.ones(len(z['indices']),bool),z['indices'],z['indptr']),shape=(n,n))
for t in [92,93,94,95,98,101]:
 d=np.load(str(t)+'certificate.npz')
 idx=d['components'];keep=d['antichain'];pair=d['next_index']
 good=(z['level']*100<t*313)&~z['shadow']&~z['excluded']&(m>=0)
 assert np.array_equal(idx,np.unique(m[good]))
 src=np.flatnonzero(pair>=0);dst=pair[src]
 assert len(idx)-len(src)==len(keep)==len(np.unique(keep))
 assert len(np.unique(dst))==len(dst) and a[idx[src],idx[dst]].all()
 assert np.isin(keep,idx).all() and a[keep][:,keep].nnz==0
 assert np.all(idx[src]>idx[dst])
 print(t,len(keep))
rows=list(csv.DictReader(open('sinkCap.csv')))
q=np.array([int(r['reserve_index']) for r in rows])
assert len(rows)==len(np.unique(m[q]))==10000 and a[m[q]][:,m[q]].nnz==0
assert np.isin(m[q],np.load('95certificate.npz')['antichain']).all()
assert (good[q]&(z['level'][q]*100<95*313)).all()
assert all(max(Counter(r['bucket'+str(j)] for r in rows).values())<=10 for j in range(1,5))
triples=z['triples'];props=z['properties']
for i,r in zip(q,rows):
 assert r['query']=='exists(x, '+' & '.join('~'*(k%2)+props[k//2]+'(x)' for k in triples[i])+')'
print('10,000 distinct incomparable questions')
