import csv,collections,statistics
for p in '01':
 f=csv.reader(open(p+'compare.csv'));h=next(f);g=collections.defaultdict(list)
 for i,t,m,*r in f:g[t,m].append(list(map(float,r)))
 with open(p+'summary.csv','w') as o:
  w=csv.writer(o);w.writerow(h[1:3]+['min_n']+h[4:])
  for (t,m),rows in g.items():
   assert len(rows)==5
   n,*r=zip(*rows)
   w.writerow([t,m,int(min(n)),*[round(statistics.mean(x),3) if k<9 or min(x)>0 else '' for k,x in enumerate(r)]])
