from replay import *
import sys,csv
d=dates[1];j=int(sys.argv[1])
n,v,r,p=json.load(open(d+'/pool.json'))
ids=[s*v.get(x,0) for x in master for s in (1,-1)]
keys=sorted(p,key=lambda w:-len(p[w]));b=collections.defaultdict(int)
for i,w in enumerate(keys):
 for x in p[w]:b[x]|=1<<i
s=Solver(name='m22',bootstrap_with=r)
full=(1<<len(keys))-1
def best(q):
 a=[ids[x] for x in q];x,y,z=a
 pos=full&~(b[-x]|b[-y]|b[-z])
 while pos:
  bit=pos&-pos;pos-=bit;w=keys[bit.bit_length()-1]
  if s.solve(assumptions=p[w]+a):return len(p[w])
 return -1
np.save('caps/level'+str(j),np.array(list(map(best,data(d)[j::5].tolist()))))
