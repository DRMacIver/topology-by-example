from width import *
from collections import Counter
import ctypes as c,json
for p in '10':
 levels=np.load('../caps/'+p+'cov.npy')
 neg=np.load(p+'exclude.npy')
 if p=='0':
  h=np.load('../caps/0hitptr.npy');print('later matches on rejected',sum(np.diff(h)[neg]>0))
 else:good=np.loadtxt('../caps/shadow',dtype=int)[:,1]==0
 for kind in ['sat','op']:
  name=p+kind;a,m=graph(name)
  for row in csv.DictReader(open(name+'width.csv')):
   scope=row['scope'];t=row['threshold'];width=int(row['width'])
   mask=(levels*100<int(t)*(313 if p=='1' else 305))&(m>=0)&~neg
   if scope=='clean':mask&=good
   idx=np.unique(m[mask]);r=np.load(name+scope+t+'.npz')
   pair=r['pairs'];src=np.flatnonzero(pair>=0);dst=pair[src]
   assert len(np.unique(dst))==len(src)==len(idx)-width
   assert a[idx[src],idx[dst]].all()
   for k in ['allow','reverse']:
    keep=r[k]
    assert len(np.unique(keep))==width and np.isin(keep,idx).all() and a[keep][:,keep].nnz==0
  print(p,kind,'OK',flush=True)
 if p=='0':continue
 names=json.load(open('../now/pool.json'))[0]
 qs=np.load('../caps/1a.npy')
 lib=c.CDLL('./batch.dylib');lib.group.restype=None
 ptr=np.load('../caps/1gapptr.npy');v=np.fromfile('../caps/1gap','u2')
 buckets=np.empty((len(m),4),'i')
 lib.group(len(m),*(c.c_void_p(i.ctypes.data) for i in [ptr,v,buckets]),7400)
 black={int(r['index']) for r in csv.DictReader(open('../caps/audit.csv')) if r['rating']!='-'}
 orig=np.array([int(r['reserve_index']) for r in csv.DictReader(open('../caps/candidates.csv'))])
 print('old exclusions',sum(neg[orig]))
 for method in ['sinkCap','sourceCap']:
  q=np.load('195'+method+'.npy')
  chosen=list(i for i in q if i not in black and i!=165523)
  pool=np.load(name+'clean95.npz')['allow' if method=='sinkCap' else 'reverse']
  counts=[Counter(b) for b in buckets[chosen].T];used=set(m[chosen])
  for i in np.flatnonzero(np.isin(m,pool)&good&~neg&(levels*100<313*95)):
   if len(chosen)>=10000:break
   if i==165523 or i in black or m[i] in used or any(counts[j][x]>=10 for j,x in enumerate(buckets[i])):continue
   chosen.append(i);used.add(m[i])
   for j,x in enumerate(buckets[i]):counts[j][x]+=1
  assert len(chosen)==len(used)==10000 and not a[m[chosen]][:,m[chosen]].nnz
  assert np.all(good[chosen]&~neg[chosen]&(levels[chosen]*100<313*95)) and not (set(chosen)&black)
  assert max(max(c.values()) for c in counts)<=10
  print(method,'replaced',len(black&set(q)),flush=True)
  with open(method+'.csv','w') as f:
   w=csv.writer(f);w.writerow('reserve_index query component implies implied_by coverage bucket1 bucket2 bucket3 bucket4'.split())
   inc=np.diff(a.T.tocsr().indptr)
   for i in chosen:w.writerow([i,'exists(x, '+' & '.join('~'*(j%2)+names[j//2]+'(x)' for j in qs[i])+')',m[i],a.indptr[m[i]+1]-a.indptr[m[i]],inc[m[i]],levels[i],*buckets[i]])
