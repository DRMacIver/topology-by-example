from measure import *
import math
def tuples(f):return {tuple(map(int,l.split())) for l in open(f)}
m=math.comb(313,4)*16
prob=-math.expm1(50000000*math.log1p(-1/m))
for tag in ('easy','all'):
 extra=json.load(open(tag+'.pool'))
 theory,_=config(list(ideas) if tag=='all' else ['2','5','6','7','9','10'])
 s=Solver(name='g4',bootstrap_with=base+theory)
 old=collections.defaultdict(int);new=collections.defaultdict(int)
 for data,cols in ((p,old),(extra,new)):
  for i,row in enumerate(data.values()):
   for x in row:cols[x]|=1<<i
 def mask(cols,a):
  t=-1
  for i in a:t&=cols[ids[i]]
  return t
 eligible=tuples(tag+'.eligible')
 assert len(eligible)==sum(1 for _ in open(tag+'.eligible'))
 faces=tuples(BASE/'survivors')
 residual=tuples(tag+'.opr')
 outcome={tuple(map(int,z[:-1])):z[-1] for z in (l.split() for l in open(tag+'.tested'))}
 assert len(outcome)==500
 stats=collections.Counter()
 with open(tag+'-sample.csv','w') as f:
  w=csv.writer(f);w.writerow(['query','text_query','operator_hit','survives','one_new_reserve_face','new_witness'])
  for a,d in outcome.items():
   assert a in eligible and not mask(old,a) and not mask(new,a)
   assert s.solve(assumptions=[ids[i] for i in a])
   for face in itertools.combinations(a,3):assert mask(old,face) or mask(new,face)
   h=next(h for h in itertools.combinations(a,3) if h in faces)
   v1=mask(new,h);assert v1 and not mask(old,h)
   ok=d=='clean' and a in residual
   stats[ok]+=1;w.writerow([query(a),d,a not in residual,ok,query(h),list(extra)[(v1&-v1).bit_length()-1]])
 k=sum(1 for l in open(tag+'.lost'))
 print(tag,stats,'new estimated after screens',round(len(eligible)*stats[True]/500),'old lost',k,round(k/prob),'se',round(math.sqrt(k*(1-prob))/prob))
print('inclusion',prob)
