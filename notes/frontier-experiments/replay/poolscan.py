import numpy as np,json,pickle,os
names=json.load(open('now/pool.json'))[0]
K=json.load(open('kb.json'))
cat={tuple(sorted(2*names.index(x)+int(not y) for x,y in v)) for v in list(json.load(open('../pilot/known.json')).values())+[o['facts'] for o in K['open_problems']] if all(x in names for x,y in v)}
cols,keys=pickle.load(open('../pilot/cols.bin','rb'))
a=open('eligible','w');f=open('first-hits','w')
for l in open('now/front'):
 t=tuple(map(int,l.split()))
 if t in cat:continue
 x,y,z=t; h=cols[x]&cols[y]&cols[z]
 if h:print(*t,keys[(h&-h).bit_length()-1],file=f)
 else: print(*t,file=a)
