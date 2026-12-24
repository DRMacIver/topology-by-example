"""One operator layer. Reuse frozen transfer compilation and bitset lookup."""
from measure import *
import os
os.chdir(BASE)
sys.path.insert(0,str(BASE))
import saturate as sat
os.chdir(R)
import numpy as np
def compose(label):
 extra=json.load(open(label+'.json'))
 exclude={tuple(map(int,l.split()[:3])) for l in open(label+'.hits')}
 sat.q=np.array([list(a)+[-1]*5 for a in (tuple(map(int,l.split())) for l in open(BASE/'survivors')) if a not in exclude],dtype=np.int16)
 sat.out=open(label+'.ops','w')
 rules,spaces=config(ideas if label=='all' else ['2','5','6','7','9','10'] if label=='easy' else [label])
 base2=sat.base+[(sat.prop[abs(i)]+int(i<0),[sat.prop[abs(x)]+int(x>0) for x in c if i!=x]) for c in rules for i in c]
 sat.p.update(extra)
 data=list(sat.p);ks=list(extra);b=sat.pack(data);u=sat.pack(ks)
 for op,(arity,transfers) in sat.ops.items():
  if arity==1 and transfers:
   w=sat.evaluate({'arg1':u},transfers,base2,len(ks))
   if any(w):sat.screen(w,len(ks),op,lambda j:op+'('+ks[j]+')')
 for key in ks:
  m=[((1<<len(data))-1) if x else 0 for x in sat.pack([key])]
  for op in ('sum','product','wedge','wedge-of-copies','pointwise-function-space','dense-attachment','bernstein-extension','cocountable-extension','private-cocountable-extension'):
   for left in (True,False):
    cols=sat.evaluate(dict(arg1=m if left else b,arg2=b if left else m),sat.ops[op][1],base2,len(data))
    if any(cols):sat.screen(cols,len(data),op,lambda j:op+'('+','.join([key,data[j]] if left else [data[j],key])+')')
 sat.out.close()
if __name__=='__main__':compose(sys.argv[1])
