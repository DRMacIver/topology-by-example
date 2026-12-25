import numpy as np,sys,subprocess
from scipy.sparse import csr_matrix
from scipy.sparse.csgraph import connected_components
p=sys.argv[1]
rep=np.fromfile(p+'rep','i');skip=np.fromfile(p+'skip','u1').astype(bool)
ids,ic=np.unique(rep[~skip],return_inverse=True)
u=np.full(len(rep),-1,'i');u[~skip]=ic
def edges(j):return np.fromfile(p+'edges'+str(j),'i').reshape(-1,3)
def make(same):
 name=p+('sat' if same else 'op')
 def pairs(j):
  a=edges(j)
  print(j,len(a),sum((a[:,2]>=0).tolist()),flush=True)
  if same:a=a[a[:,2]<0]
  return u[a[:,:2]]
 e=np.concatenate([pairs(j) for j in range(5 if p=='0' else 4)])
 assert e.min()>=0
 A=csr_matrix((np.ones(len(e),'b'),(e[:,0],e[:,1])),shape=(len(ids),)*2)
 n,ic=connected_components(A,connection='strong');del A
 out=np.full(len(u),-1,'i');out[~skip]=ic[u[~skip]]
 np.save(name+'map',out)
 E=ic[e];del e
 print(name,'components',n,'largest',np.bincount(out[out>=0]).max(),flush=True)
 with open(name+'direct','wb') as f:
  np.array([n],'i').tofile(f);E[E[:,0]!=E[:,1]].astype('i').tofile(f)
 subprocess.run(['./reach',name],check=True)
for same in [True,False]:make(same)
