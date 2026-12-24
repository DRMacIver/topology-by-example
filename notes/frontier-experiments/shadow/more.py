from measure import *
import os
os.chdir(BASE);sys.path.insert(0,str(BASE))
import saturate as sat, fast
os.chdir(R)
tag=sys.argv[1]
sel=list(ideas) if tag=='all' else ['2','5','6','7','9','10']
rules,_=config(sel)
sat.base.extend([(sat.prop[abs(i)]+int(i<0),[sat.prop[abs(x)]+int(x>0) for x in c if i!=x]) for c in rules for i in c])
new=json.load(open(tag+'.pool'));sat.p.update(new)
sat.q=sat.load(tag+'.draw');sat.out=open(tag+'.unary4','w')
sat.unary(list(sat.p));sat.out.close()
q=sat.q
for op,(ar,_) in sat.ops.items():
 if ar==2:
  q=fast.process(q,op,sorted(set(sat.named)&set(sat.p)|set(new)),tag+'.op4.'+op)
with open(tag+'.opr','w') as f:
 for a in q:print(*a[:4],file=f)
