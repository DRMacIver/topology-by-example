grades={(1,2):"T",(1,28):"T",(3,7):"T",(4,23):"A",(5,8):"T",(6,39):"T",(6,41):"T",(6,94):"A"}
import numpy as np,json,csv
a=np.load('../caps/1a.npy');names=json.load(open('../now/pool.json'))[0]
cov=np.load('../caps/1cov.npy');g=np.diff(np.load('../caps/1gapptr.npy'))
def q(i):return ' '.join('~'*(x%2)+names[x//2] for x in a[i])
with open('draws.csv','w') as f:
 w=csv.writer(f);w.writerow('round number index question rating coverage gap'.split())
 for j in range(1,7):
  for k,i in enumerate(map(int,open(f'i{j}')),1):
   w.writerow([j,k,i,q(i),grades.get((j,k),'-'),cov[i],g[i]])
live=np.load('live6.npy')
for x in [g,cov]: print(np.percentile(x[live],[25,50,75]))
rows=list(csv.DictReader(open('draws.csv')))
for t in [lambda i:True,lambda i:cov[i]*100<95*313,lambda i:g[i]<=np.median(g[live])]:
 h=[r['rating'] for r in rows if t(int(r['index']))]
 print(len(h),h.count('T'),h.count('A'))
