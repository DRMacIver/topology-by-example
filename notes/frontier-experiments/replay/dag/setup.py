from replay import *
import sys
p=sys.argv[1];d='now' if p=='1' else dates[1];root='dag/'+p
n,v,r,profile=json.load(open(d+'/pool.json'));ops,named=json.load(open('laws.json' if p=='1' else d+'/laws.json'))
def pack(a):return sum(1<<x for x in set(a)).to_bytes(80,'little')
def var(x):return [2*master.index(n[x//2])+x%2][0]
inv={v[x]:2*master.index(x) for x in n}
for j,h in enumerate(sorted(set(v.values())-set(inv))):inv[h]=626+2*j
def lit(x):return inv[abs(x)]+int(x<0)
def bits(w):return set(lit(x) for x in profile[w] if lit(x)<626)
fix='empty-space one-point-space sierpinski-space discrete-naturals cofinite-naturals rationals real-line unit-interval plane circle torus long-ray'.split()
fix=[w for w in fix if w in profile and w in named]
rows=sorted(set(pack(bits(w)) for w in named if w in profile))
with open(root+'base','wb') as f:
 for b in rows:f.write(b)
spec=[]
for name,(arity,rules) in ops.items():
 if not rules:continue
 for fixed in [None]+([(i,w) for w in fix for i in ('arg1','arg2')] if arity==2 else []):
  facts=bits(fixed[1]) if fixed else set()
  out=set()
  for dest,pre in rules:
   a=[]
   for role,x in pre:
    l=var(x)
    if fixed and role==fixed[0]:
     if l not in facts:break
    else:a.append(l+(700 if role=='result' else 0))
   else:out.add((var(dest),tuple(sorted(set(a)))))
  if out:spec.append((name+('_'+fixed[0]+'_'+fixed[1] if fixed else ''),sorted(out)))
print('operators',len(ops),'programs',len(spec),'fixed',fix,'base',len(rows),'rules',sum(len(x) for _,x in spec))
with open(root+'spec','w') as f:
 print(len(r),len(spec),len(rows),file=f)
 for c in r:print(len(c),*(lit(x)^1 for x in c),file=f)
 for name,rules in spec:
  print(name,len(rules),file=f)
  for l,t in rules:print(l,len(t),*t,file=f)
a=np.load('caps/'+p+'a.npy');a.astype('<u2').tofile(root+'q')
z=np.empty((len(a),80),'u1')
for j in range(1 if p=='1' else 5):
 z[j::(1 if p=='1' else 5)]=np.fromfile(root+'cl'+str(j),'u1').reshape(-1,80)
assert np.all(np.unpackbits(z,axis=1,bitorder='little')[np.arange(len(a))[:,None],a])
z.tofile(root+'z')
