from choose import *
import math
def check():
 cat=catalogue();compact={a:t for a,t,h in records('eligible')};other={a:t for a,t,h in records('contrast')}
 assert len(compact)==281367
 print('all queries',collections.Counter(compact.values()))
 broad={tuple(map(int,l.split())) for l in open('full.left')}
 normal={tuple(map(int,l.split())) for l in open('standard.left')}
 pool=broad & normal
 print('all screens before queries',len(pool))
 print('after query',collections.Counter(compact[a] for a in pool))
 for file in ('depth','priority','refill'):
  ext={a:t for a,t,h in records(file)}
  print(file,len(ext),collections.Counter(ext.values()))
  other.update(ext)
 M={a for a in pool if compact[a]=='clean' and other.get(a,'clean')=='clean' and query(a) not in cat}
 print('eligible',len(M))
 for d in ('panel','portfolio'):
  q=[tuple(map(int,l.split())) for l in open('priority' if d=='panel' else 'portfolio')]
  print(d,len(q),sum(a in M for a in q),len(q)-len(set(q)))
  if d=='portfolio':
   assert all(a in M and other[a]=='clean' for a in q)
   assert set(q).isdisjoint({tuple(sorted(2*master.index(x.lstrip('~'))+int(x.startswith('~')) for x in (r['a'],r['b'],r['c']))) for r in csv.DictReader(open('../../notes/triple-priorities/status.csv'))})
   age=np.load('age.npy')
   codes=code(data('now'));ix=np.argsort(codes)
   print('age',collections.Counter(age[ix[np.searchsorted(codes[ix],code(np.array(q)))]].tolist()))
   selected={query(a) for a in q}
   assert len(selected)==10000
   assert selected=={r['query'] for r in csv.DictReader(open('portfolio.csv'))}=={json.loads(l)['query'] for l in open('evidence.jsonl')}
 with open('survivors','w') as f:
  for a in sorted(M):print(*a,file=f)
 c=collections.Counter()
 for l in open('contrast.jsonl'):
  a,s,u,v=json.loads(l);a=tuple(a)
  for name in s:
   if name!='draws':c[name,len(a),a in normal and other[a]=='clean']+=1
 for name,n in sorted({(k,n) for k,n,t in c}):print(name,n,c[name,n,True],c[name,n,True]+c[name,n,False])
if __name__=='__main__':check()
