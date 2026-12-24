from leverage import *
names,b,k,named=getpool();named=(1<<len(k))-1
n,v,r,p=json.load(open('now/pool.json'))
ids=[v[x]*s for x in n for s in (1,-1)]
sat=Solver(name='m22',bootstrap_with=r)
hist=collections.Counter()
with open('isolated-distance.csv','w') as f:
 w=csv.writer(f);w.writerow(['id','minimum_missing','example','missing','SAT_checks'])
 for h,l in enumerate(open('isolated'),1):
  a=list(map(int,l.split()));x,y,z=a
  possible=named&~(b[x^1]|b[y^1]|b[z^1])
  two=possible&((b[x]&b[y])|(b[x]&b[z])|(b[y]&b[z]))
  one=possible&(b[x]|b[y]|b[z])
  checks=0;hit=False
  for dist,m in enumerate([two,one&~two,possible&~one],1):
   while m:
    u=m&-m;m-=u;key=k[u.bit_length()-1]
    checks+=1
    if sat.solve(assumptions=p[key]+[ids[i] for i in a]):
     w.writerow([h,dist,key,' '.join('~'*(i%2)+master[i//2] for i in a if ids[i] not in p[key]),checks]);hist[dist]+=1;hit=True;break
   if hit:break
  if not hit:w.writerow([h,'none','','',checks]);hist[0]+=1
print(hist)
