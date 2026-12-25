from trial import *
from collections import Counter
audit=list(csv.DictReader(open(root/'audit.csv')))
votes={int(r['reserve']):r for r in audit}
assert len(votes)==198 and all(r['deep']=='clean' for r in audit)
def counts(l):
 a=Counter(votes[i]['rating'] for i in l)
 return [len(l),a['T'],a['A'],a['-']]
with open(root/'strata.csv','w') as g:
 w=csv.writer(g);w.writerow(['threshold','coverage_band','portfolio','sample','T','A','pass'])
 for t in [95,98,101]:
  arr=np.load(root/f'{t}.npy')
  q=set(int(r['reserve']) for r in audit if str(t) in r['thresholds'].split())
  assert len(q)==100 and q<=set(arr)
  with open(root/f'portfolio-{t}.csv','w') as f:
   o=csv.writer(f);o.writerow(['index','query','max_coverage','component','bucket1','bucket2','bucket3','bucket4','audit_id','grade'])
   for i in arr:
    r=votes.get(i,{})
    o.writerow([i,'exists(x, '+' & '.join('~'*(k%2)+names[k//2]+'(x)' for k in qs[i])+')',cov[i],m[i],*bucket[i],r.get('id',''),r.get('rating','')])
  for l,h in [(-1,95),(95,98),(98,101),(95,101)]:
   subset=set(x for x in arr if l*313<=cov[x]*100<h*313)
   w.writerow([t,f'{l} to {h}',len(subset),*counts(q&subset)])
  print(t,'unique to arm within samples',counts([i for i in q if len(votes[i]['thresholds'].split())==1]))
print('unique labels',counts(votes))
for t in [95,98,101]:
 arr=set(np.load(root/f'{t}.npy'))
 print(t,'answers seen across all draws',counts(arr&votes.keys()))
