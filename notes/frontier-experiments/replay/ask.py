from engine import e
import sys,json,random,os
names=sorted(e.properties())
def q(a):
 return 'exists(x, '+' & '.join('~'*(i%2)+names[i//2]+'(x)' for i in a)+')'
def run(a,depth=2):
 query=q(a)
 r=e.run(query,max_witnesses=1,timeout_ms=4500 if depth==2 else 10000,**({} if depth==2 else dict(max_depth=depth,max_nodes=4096,max_candidates=1500,max_prover_nodes=12000)))
 assert r['canonical_query']==query
 s=r['status']; impact=r.get('impact',{})
 if s=='unknown':
  if r['matches_incomplete'] or r['conditional_incomplete'] or impact['incomplete']:s='timeout'
  elif r['conditional']:s='conditional'
  elif impact['if_yes'] or impact['if_no']:s='linked'
  else:s='clean'
 return [a,s,(r.get('proof',{}).get('english','').split('\n')[0][:400] or str(r.get('conditional') or impact)[:400]) if s!='clean' else '']
if __name__=='__main__':
 src,j,n,level=sys.argv[1:]; dest=src+'.q'+j
 rows=open(src).readlines()
 random.Random(241226).shuffle(rows)
 done=set()
 if os.path.exists(dest):
  with open(dest,'rb+') as f:
   while (l:=f.readline()):
    if not l.endswith(b'\n'):f.seek(-len(l),1);f.truncate();break
    done.add(tuple(json.loads(l)[0]))
 with open(dest,'a',buffering=1) as f:
  for l in rows[int(j)::int(n)]:
   a=tuple(map(int,l.split()))
   if a not in done:print(json.dumps(run(a,int(level))),file=f)
