from replay import *
import sys
from topology_by_example.pair_coverage import Theory
def oracle():
 n,v,r,p=json.load(open('now/pool.json'))
 th=Theory(v,list(enumerate(r)))
 def close(a):
  if len(th.cache)>500:th.cache.clear()
  return [2*n.index(x)+int(not s) for x,s in th.consequences([(n[i//2],i%2==0) for i in a]) if x in n]
 return close
if __name__=='__main__':
 close=oracle()
 j=int(sys.argv[1]);dest='consequences'+str(j)
 done=set()
 if Path(dest).exists():
  done={l.split(':')[0] for l in open(dest)}
 with open(dest,'a') as f:
  while True:
   skip={tuple(map(int,l.split()[:3])) for file in Path('.').glob('full.*.hits') for l in file.open()}
   for file in sorted(Path('.').glob('eligible.q?')):
    if int(file.name[-1])%2!=j:continue
    for l in file.open():
     if not l.endswith('\n'):break
     a,t,_=json.loads(l)
     if t!='clean' or tuple(a) in skip:continue
     key=' '.join(map(str,a))
     if key in done:continue
     print(key+':'+' '.join(map(str,sorted(close(a)))),file=f);done.add(key)
   f.flush()
   if sum(sum(1 for l in file.open()) for file in Path('.').glob('eligible.q?'))==281367:break
   time.sleep(30)
