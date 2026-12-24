from choose import *
import math
n,v,r,p=json.load(open('now/pool.json'))
names=set(json.load(open('laws.json'))[1])
ids=[v[x]*s for x in n for s in (1,-1)]
props=set(ids)
count={w:len(props.intersection(row)) for w,row in p.items()}
k=sorted(p,key=lambda w:(-count[w],w))
b=collections.defaultdict(int)
for i,w in enumerate(k):
 for y in p[w]:b[y]|=1<<i
full=(1<<len(k))-1
named=sum(1<<i for i,w in enumerate(k) if w in names)
print(len(k),named.bit_count(),np.percentile(list(count.values()),[0,10,25,50,75,90,100]),flush=True)
s=Solver(name='m22',bootstrap_with=r)
panel={tuple(map(int,l.split())) for l in open('portfolio')}
with open('maxima.csv','w') as f:
 out=csv.writer(f);out.writerow(['portfolio','best','named','two_signs','profile','named_profile','matches','checks'])
 for j,l in enumerate(open('survivors')):
  a=tuple(map(int,l.split()));t=[ids[i] for i in a];x,y,z=t
  possible=full&~(b[-x]|b[-y]|b[-z])
  two=possible&((b[x]&b[y])|(b[x]&b[z])|(b[y]&b[z]))
  checks=0
  def best(m):
   global checks
   while m:
    u=m&-m;m-=u;w=k[u.bit_length()-1]
    checks+=1
    if s.solve(assumptions=p[w]+t):return w
   return ''
  w=best(possible);nw=w if w in names else best(possible&named)
  out.writerow([int(a in panel),count.get(w,-1),count.get(nw,-1),count[k[(two&-two).bit_length()-1]] if two else -1,w,nw,sum(i in p.get(w,[]) for i in t),checks])
  if j%25000==0:print(j,flush=True)
