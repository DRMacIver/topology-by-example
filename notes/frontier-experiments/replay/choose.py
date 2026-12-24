from replay import *
import itertools,random,sys,csv
from math import comb
def records(prefix):
 for path in sorted(Path('.').glob(prefix+'.q[0-9]')):
  for l in open(path):
   if l.endswith('\n'):
    a,t,h=json.loads(l);yield tuple(a),t,h
def catalogue():
 f=set()
 for r in csv.DictReader(open('../../notes/triple-priorities/status.csv')):
  f.add(query(sorted(2*master.index(x.lstrip('~'))+int(x.startswith('~')) for x in (r['a'],r['b'],r['c']))))
 for z in csv.DictReader(open('../pilot/audit.csv')):
  if z['informal'] or z['final']!='retained':f.add(z['query'])
 return f
def query(a):return 'exists(x, '+' & '.join('~'*(x%2)+master[x//2]+'(x)' for x in a)+')'
def readset(deep=False):
 status={a:t for a,t,h in records('eligible')}
 clean={a for a in status if status[a]=='clean'}
 print('engine',collections.Counter(status.values()))
 for src in ['standard.hit','full.*.hits']:
  for path in sorted(Path('.').glob(src)):
   with path.open() as f:
    for l in f:
     if l.endswith('\n'):clean.discard(tuple(map(int,l.split(maxsplit=3)[:3])))
  print(src,len(clean))
 veto=catalogue()
 for src in ['contrast','priority','depth','refill']:
  for a,t,h in records(src):
   if t!='clean':clean.discard(a)
 cc={}
 for path in Path('.').glob('consequences[01]'):
  for l in path.open():
   if not l.endswith('\n'):continue
   k,v=l.split(':');a=tuple(map(int,k.split()))
   if a in clean and query(a) not in veto:cc[a]=tuple(map(int,v.split()))
 print('closures',len(cc),'before veto',len(clean))
 return cc
def rank(cc):
 A=data('now');X=np.load('now/X.npy')
 scores=np.load('now/score.npy')
 order=np.argsort(code(A));ordered=code(A)[order]
 rng=np.random.default_rng(4231)
 pool=sorted(cc);i=order[np.searchsorted(ordered,code(np.array(pool)))]
 assert np.array_equal(A[i],pool)
 # Prefer low exposure and balanced support. Survival is a ranking signal only.
 score=scores[i]-.022*np.log1p(X[i,15])+.008*np.log1p(np.minimum(8,X[i,9]))+rng.random(len(i))*.002
 return [(pool[j],float(scores[i[j]]),list(map(int,X[i[j]]))) for j in np.argsort(-score)]
def portfolio(cc,order,n,limits):
 properties=collections.Counter();pairs=collections.Counter()
 single=[0]*626;closed=[0]*626;keep=[];num=0
 for cap,lim in limits:
  for a,pr,x in order:
   u,v,w=(k//2 for k in a)
   if max(properties[u],properties[v],properties[w])>=lim:continue
   if max(pairs[u,v],pairs[u,w],pairs[v,w])>=cap:continue
   if closed[a[0]]&closed[a[1]]&closed[a[2]]:continue
   once=twice=0
   for l in cc[a]:
    j=single[l]
    if j&twice:break
    twice|=once&j;once|=j
   else:
    z=1<<len(keep)
    for l in a:single[l]|=z
    for l in cc[a]:closed[l]|=z
    properties.update((u,v,w));pairs.update([(u,v),(v,w),(u,w)])
    keep.append((a,pr,x))
    if len(keep)>=n:break
  print('limit',cap,lim,len(keep),len(properties),len(pairs),max(properties.values(),default=0),max(pairs.values(),default=0))
  if len(keep)>=n:break
 return keep
if __name__=='__main__':
 tag=sys.argv[1];cc=readset();rows=rank(cc)
 subset=portfolio(cc,rows,int(sys.argv[2]),[(1,105),(2,155),(3,195),(5,220),(8,260),(12,320)])
 with open(tag,'w') as f:
  for a,pr,x in subset:print(*a,file=f)
 json.dump(subset,open(tag+'.json','w'))
