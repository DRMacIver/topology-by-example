import os,sys
os.chdir('../shadow/rounds');sys.path.insert(0,'.')
from game import *
sat,row=init(14);b,_,_=masks(row)
easy=set(tuple(map(int,l.split()[:3])) for l in open('../easy.hits'))
with open(BASE/'caps/shadow','w') as f:
 for q in read(BASE/'survivors'):
  x,y,z=[ids[j] for j in q]
  w=b[x]&b[y]&b[z]
  print(int(q in easy),int(bool(w) or not sat.solve(assumptions=[x,y,z])),file=f)
