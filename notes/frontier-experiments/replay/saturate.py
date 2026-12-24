import json,ctypes,numpy as np,os,pickle,sys,time,collections
from pathlib import Path
from itertools import batched
s=ctypes.CDLL('./intersect.dylib').screen
s.argtypes=[ctypes.c_int]*2+[ctypes.c_void_p]*3
s.restype=None
names,v,r,p=json.load(open('now/pool.json')); ops,named=json.load(open('laws.json'))
prop={v[x]:2*i for i,x in enumerate(names)}
base=sorted([(prop[abs(l)]+int(l<0),[prop[abs(x)]+int(x>0) for x in c if x!=l]) for c in r if all(abs(x) in prop for x in c) for l in c],key=lambda z:len(z[1]))
def evaluate(args, rules, base, n):
    out = [0] * 626
    env = {**args, "result": out}
    full = (1 << n) - 1
    while True:
        change = False
        for i, cl in rules:
            mask = full
            for role, j in cl:
                mask &= env[role][j]
                if not mask:
                    break
            if mask and mask & ~out[i]:
                out[i] |= mask
                change = True
        if not change:
            break
        while True:
            changed = False
            for i, cl in base:
                mask = full
                for j in cl:
                    mask &= out[j]
                    if not mask:
                        break
                if mask and mask & ~out[i]:
                    out[i] |= mask
                    changed = True
            if not changed:
                break
    assert not any(a & b for a, b in batched(out, 2))
    return out


def pack(data):
 x=[0]*626
 for j,k in enumerate(data):
  for i in p[k]:
   if abs(i) in prop:x[prop[abs(i)]+(i<0)]|=1<<j
 return x
def compress(data,rules,role):
 cols={i for _,z in rules for a,i in z if a==role}
 allowed={i for i in v.values() if i in prop and (prop[i] in cols or prop[i]+1 in cols)}
 h={}
 for k in data:h.setdefault(tuple(i for i in p[k] if abs(i) in allowed),k)
 return list(h.values())
def screen(m,n,tag,recipe):
 global q
 a=(n+63)//64
 b=np.frombuffer(b''.join(x.to_bytes(8*a,'little') for x in m),dtype=np.uint64).reshape(626,a)
 h=np.empty(len(q),dtype='i')
 s(len(q),a,q.ctypes.data,b.ctypes.data,h.ctypes.data)
 for i in np.flatnonzero(h>=0):print(*q[i][q[i]>=0],tag,recipe(int(h[i])),file=out)
 q=q[h<0]
 print(tag,n,len(q),collections.Counter((q>=0).sum(1).tolist()),flush=True)
 out.flush()
def load(file):
 a=[list(map(int,l.split())) for l in open(file)]
 return np.array([t+[-1]*(8-len(t)) for t in a],dtype=np.int16)
def binary(op,data):
 rules=ops[op][1]
 left=compress(data,rules,'arg1');right=compress(data,rules,'arg2')
 n=len(right); m=pack(right);stretch=(1<<n)-1
 print('dimensions',op,len(left),n,len(data)**2)
 for start in range(0,len(left),max(1,320000//n)):
  l=left[start:start+max(1,320000//n)];u=pack(l)
  rep=((1<<(len(l)*n))-1)//stretch
  cols={x:sum(stretch<<(n*j) for j in range(len(l)) if x>>j&1) for x in set(u)}
  w=evaluate({'arg1':[cols[x] for x in u],'arg2':[x*rep for x in m]},rules,base,n*len(l))
  screen(w,n*len(l),op,lambda j:op+'('+l[j//n]+','+right[j%n]+')')
def unary(data):
 m=pack(data)
 for op,(arity,rules) in ops.items():
  if arity!=1 or not rules:continue
  w=evaluate({'arg1':m},rules,base,len(data))
  screen(w,len(data),op,lambda j:op+'('+data[j]+')')
if __name__=='__main__':
 mode=sys.argv[1]
 q=load('combined' if mode=='standard' else 'standard.left')
 out=open(mode+'.hit','w')
 if mode=='standard':
  cols,keys=pickle.load(open('../pilot/cols.bin','rb'))
  for i in range(0,len(keys),32768):
   n=min(len(keys)-i,32768)
   screen([(x>>i)&((1<<n)-1) for x in cols],n,'pilot',lambda j:keys[j+i])
  unary(list(p))
  data=sorted(set(named)&set(p))
  for op in ('sum','product','wedge','pointwise-function-space','wedge-of-copies','dense-attachment','bernstein-extension','cocountable-extension','private-cocountable-extension'):binary(op,data)
 else:
  for op in sys.argv[2:]:binary(op,list(p))
 with open(mode+'.left','w') as f:
  for a in q:print(*a[a>=0],file=f)
