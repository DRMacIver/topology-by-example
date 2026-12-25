import os,sys
os.chdir('..');sys.path.insert(0,'.')
from ask import run
import json
j=int(sys.argv[1]);d='dag/blind/'
with open(d+'depth'+str(j),'w') as f:
 for i,l in enumerate(open(d+'coded'),1):
  if i%5==j:print(json.dumps([i,*run(list(map(int,l.split())),4)]),file=f,flush=True)
