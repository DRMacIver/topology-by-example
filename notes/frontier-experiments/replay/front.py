import os,sys
os.chdir(sys.argv[1])
from common import *
s=Solver(name='m22',bootstrap_with=r)
f=open('front.tmp','w')
total=collections.Counter()
for line in open('gaps'):
 a=list(map(int,line.split()))
 if len(a)<3:continue
 if len(a)>3:break
 if s.solve(assumptions=[ids[i] for i in a]):
  print(*a,file=f)
  total[3]+=1
print(total)
f.close()
os.replace('front.tmp','front')
