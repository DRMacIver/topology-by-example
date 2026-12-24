import csv,statistics,collections
def group(f):
 d=collections.defaultdict(list)
 for s,t,c,*r in list(csv.reader(open(f+'.csv')))[1:]:d[int(t),int(c)].append(list(map(float,r)))
 return d
a,b,z=map(group,['0raw','1raw','2size'])
with open('comparison.csv','w') as f:
 w=csv.writer(f);w.writerow('threshold cap hist_min hist_witnessed hist_max hist_shared_pct hist_distinct hist_effective now_min now_easy now_all clean_min clean_maxbucket'.split())
 for k in a:
  h,j,l=[list(zip(*x[k])) for x in (a,b,z)]
  assert len(h[0])==len(j[0])==len(l[0])==5
  m=lambda t:round(statistics.mean(t),2)
  w.writerow([*k,min(h[0]),*map(m,h[2:7]),min(j[0]),m(j[7]),m(j[8]),min(l[0]),m(l[1])])
