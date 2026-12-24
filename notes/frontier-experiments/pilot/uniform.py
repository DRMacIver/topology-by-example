from common import *
from reduce import reduce
r=list(reduce(r))
sat=Solver(name='g4',bootstrap_with=r)
rng=random.Random(20261224)
kb=json.load(open('kb.json'))
catalogue={tuple(sorted(2*names.index(x)+int(not y) for x,y in o['facts'])):o['id'] for o in kb['open_problems'] if all(x in names for x,y in o['facts'])}
catalogue.update({tuple(sorted(2*names.index(x)+int(not y) for x,y in values)):pid for pid,values in json.load(open("known.json")).items() if all(x in names for x,y in values)})
out=open("sample",'w')
for k,g in itertools.groupby(sorted(open("gaps"),key=lambda s:len(s.split())),key=lambda line:len(line.split())):
 raw=[tuple(sorted(map(int,line.split()))) for line in g]
 pool=sorted(set(raw));rng.shuffle(pool)
 good=[]; dup=0
 for a in pool:
  if not sat.solve(assumptions=[ids[i] for i in a]):continue
  if a in catalogue:dup+=1;continue
  good.append(a)
 print(k,len(raw),len(pool),dup,len(good),flush=True)
 for a in good[:200]:
  assert not bits(a) and all(bits(set(a)-{i}) for i in a)
  print(json.dumps(a),file=out)
