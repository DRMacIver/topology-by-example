import csv,collections
l={int(i):(y,s) for i,y,s in (a.strip().split(' ',2) for a in open('labels'))}
g=collections.defaultdict(collections.Counter)
with open('audit.csv','w') as f:
 w=csv.writer(f);w.writerow('id threshold cap seed index query rating reason'.split())
 for r in csv.reader(open('arm.csv')):
  y,s=l.get(int(r[0]),('-',''))
  g[tuple(r[1:3])][y]+=1;w.writerow([*r,y,s])
print(g)
