import csv,numpy as np,sys,collections
p=sys.argv[1]
h=np.load('0hitptr.npy');v=np.fromfile('0hit','u2')
if p!='0':easy,full=np.loadtxt('shadow',dtype=int).T;assert np.all(full>=easy)
a=np.load('1a.npy' if p!='0' else '0a.npy').astype(int)//2
with open(p+'raw.csv','w') as f:
 w=csv.writer(f);w.writerow('seed threshold cap n maxbucket hit peak pair_pct distinct eff easy full pairmax'.split())
 for s,t,c,n,z in list(csv.reader(open(p+'size.csv')))[1:]:
  q=np.load(f'{p}-{s}-{t}-{c}.npy')
  x=a[q];pairs=x[:,[0,0,1]]*313+x[:,[1,2,2]]
  mx=np.bincount(pairs.flatten()).max()
  if p!='0':
   w.writerow([s,t,c,n,z,0,0,0,0,0,easy[q].sum(),full[q].sum(),mx]);continue
  d={};m=0;shared=0;cnt=collections.Counter()
  for j in q[h[q+1]>h[q]]:
   hits=v[h[j]:h[j+1]];bit=1<<m;prev=0;cnt[hits[0]]+=1
   for k in hits:
    old=d.get(k,0);prev|=old;d[k]=old|bit
   shared+=prev.bit_count();m+=1
  w.writerow([s,t,c,n,z,m,max(i.bit_count() for i in d.values()),200*shared/(m*(m-1)),len(cnt),m*m/sum(u*u for u in cnt.values()),0,0,mx])
