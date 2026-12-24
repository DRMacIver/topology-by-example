from features import *
for i,d in enumerate(dates[:-1]):
 p='diversity/'+str(i)
 b,*_=state(d)
 def narrow(t):
  x,y,z=t;l,m,n=b[x],b[y],b[z]
  u=(l&m)|(m&n)|(l&n)
  w=u&~(b[x^1]|b[y^1]|b[z^1])
  return unpack(w or u)
 csr(map(narrow,data(d)[np.load(p+'idx.npy')].tolist()),p+'gap')
 print(i,flush=True)
