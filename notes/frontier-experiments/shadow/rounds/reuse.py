from game import *
data=[]
for n in range(5,15):
 for j,(q,l) in enumerate(zip(read(f'r{n}.draw'),open(f'r{n}.labels').read().split()),1):
  data.append((n,j,q,l))
for pred in [lambda t:True,lambda t:'hyperconnected' in t,lambda t:'semimetrizable' in t,lambda t:'hyperconnected' not in t,lambda t:any('euclidean' in s for s in t)]:
 print(collections.Counter(l for n,j,q,l in data if pred([lit(x) for x in q])))
for n in range(5,15):
 print(n,collections.Counter(l for i,j,q,l in data if i==n))
