from game import *
out=csv.writer(open('draws.csv','w'));out.writerow(['round','i','query','result','recipe','activated_last'])
for n,labels in [(2,'patch patch patch patch patch - patch - patch -'),(3,'doublesphere sum doublesphere homology - doublesphere originpoint arc countableglue -'),(4,'hugeglue localarc size poles lindsize - spheres duplicate - -')]:
 r=f'r{n}';prev=f'r{n-1}'
 s,row=init(n);args=(row,s,*masks(row))
 old=set(read(prev+'.80'));draw=read(r+'.draw')
 prior=set(read(prev+'.added' if n>2 else '../all.eligible'))
 assert set(draw)<=old
 for i,(t,l) in enumerate(zip(draw,labels.split(),strict=True)):
  y=check(t,*args);out.writerow([n,i+1,query(t),y,l,t in prior])
  assert (l=='-')==(y=='eligible')
 added=set(read(r+'.added'));assert not added&old
 after=set(read(r+'.80'))
 print(n,'before',len(old),'changes',collections.Counter((len(t),check(t,*args)) for t in old-after),'new',len(after&added),'other',len(after-old-added),'after',len(after),'draw new',len(prior.intersection(draw)),flush=True)
