from game import *
import subprocess
n=int(sys.argv[1]);r=f'r{n}'
_,row=init(n-1);new=json.load(open(r+'.json'));ideas.update(new)
rules,_=config(ideas);nr,w=config(new)
s=Solver(name='m22',bootstrap_with=base+rules)
delta={}
for k,a in (row|w).items():
 assert s.solve(assumptions=a),k
 if k in row and all(not set(a).isdisjoint(c) for c in nr):continue
 z=close(s,a)
 if k in w or set(z)!=set(a):delta[k]=z
json.dump(delta,open(r+'.pool','w'))
print('updates',len(delta))
b,k,h=masks(row|delta)
for i,t in enumerate(read(r+'.draw')):print(i+1,check(t,row|delta,s,b,k,h))
with open(r+'.added','w') as out:
 if not delta:sys.exit()
 for data,ext in [(row,'.old'),(delta,'.bits')]:
  col,_,_=masks(data);m=(len(data)+63)//64
  with open(r+ext,'w') as f:
   if ext=='.old':print(313,end=' ',file=f)
   print(m,file=f)
   for x in ids:print(*(col[x]>>(64*j)&(2**64-1) for j in range(m)),file=f)
 subprocess.run(['./expand',r],check=True)
 A=set(read(r+'.new')).intersection(read(f'r{min(n-1,4)}.live'))
 print('activated faces',len(A))
 if A:
  C,K=pickle.load(open(BASE.parent/'pilot/cols.bin','rb'))
  for l in open(r+'.quad'):
   t=tuple(map(int,l.split()))
   if not any(u in A for u in itertools.combinations(t,3)):continue
   if C[t[0]]&C[t[1]]&C[t[2]]&C[t[3]]:continue
   if s.solve(assumptions=[ids[i] for i in t]):print(*t,file=out)
