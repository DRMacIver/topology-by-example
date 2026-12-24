import os,time
while not os.path.exists("ready"):time.sleep(1)
from engine import e
from common import *
import sys
j=int(sys.argv[1]);f=open('answer'+str(j),'w')
for line in open("sample").readlines()[j::4]:
 a=json.loads(line)
 q=query(a)
 d=e.run(q,max_witnesses=1,timeout_ms=3000)
 print(json.dumps([a,q,{k:d[k] for k in ('status','canonical_query','conditional_incomplete','matches_incomplete','impact') if k in d},str(d.get('conditional',[]))[:380],d.get('proof',{}).get('english','')[:350]]),file=f,flush=True)
