from measure import *
import pickle
tag=sys.argv[1]
rules,_=config(list(ideas) if tag=='all' else ['2','5','6','7','9','10'])
s=Solver(name='m22',bootstrap_with=base+rules)
cols=collections.defaultdict(int)
for j,row in enumerate(json.load(open(tag+'.pool')).values()):
 for y in row:cols[y]|=1<<j
C,K=pickle.load(open(BASE.parent/'pilot/cols.bin','rb'))
count=collections.Counter()
with open(tag+'.lost','w') as f:
 for l in open(BASE/'higher'):
  t=tuple(map(int,l.split()))
  if len(t)!=4:break
  a,b,c,d=t;z=[ids[i] for i in t]
  if cols[z[0]]&cols[z[1]]&cols[z[2]]&cols[z[3]]:r='yes'
  elif not s.solve(assumptions=z):r='no'
  else:r='still'
  count[r]+=1
  if not C[a]&C[b]&C[c]&C[d]:count['uncached-'+r]+=1
  if r!='still':print(*t,r,file=f)
print(count)
