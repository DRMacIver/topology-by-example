import sys
from replay import *
i=1;d=dates[i];p='diversity/1'
b,ids,r,keys=state(d)
names,v,_,profiles=json.load(open(d+'/pool.json'))
s=Solver(name='m22',bootstrap_with=r)
h=sum(1<<j for j,k in enumerate(keys) if len(profiles[k])>=.8*len(names))
print(len(names),h.bit_count(),flush=True)
def keep(t):
 pos=h
 for x in t:pos&=~b[x^1]
 while pos:
  u=pos&-pos;pos-=u
  if s.solve(assumptions=profiles[keys[u.bit_length()-1]]+[ids[j] for j in t]):return False
 return True
j=int(sys.argv[1]);a=data(d)[j::5].tolist()
out=np.array(list(map(keep,a)));np.save(p+str(j)+'allfilter',out);print(out.sum())
