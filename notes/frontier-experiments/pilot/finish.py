import csv,json,glob,collections,itertools
rows=list(csv.DictReader(open('screen.csv')))
lookup={r['query']:r for r in rows}
assert len(lookup)==1218
short={int(r['selection']):r for r in rows if r['selection']}
for f in glob.glob('deep?')+glob.glob('rest?'):
 for l in open(f):
  i,q,s,t,c,h=json.loads(l)
  assert not t and c=='[]'
  lookup[q].update(deep=s,deeper_evidence=h)
for file,index in [('attack.log',short),('other.log',rows)]:
 for l in open(file).readlines()[1:]:
  i,k=l.strip().split(' ',1);index[int(i)]['targeted']=k
notes={5:'cone',21:'compact star',22:'split limit',27:'doubled sphere',33:'ordinal sum',42:'compact star',50:'doubled line',52:'convex disc',70:'cube',71:'punctured homology sphere'}
for i,k in notes.items():short[i]['informal']=k
for r in rows:
 if r['outcome']!='clean':s=r['outcome']
 elif r['additional construction']:s='extra recipe'
 elif r['deep']!='unknown':s='deep '+r['deep']
 elif 'targeted' in r:s='targeted recipe'
 elif 'informal' in r:s='informal'
 else:s='retained' if r['antichain']=='True' else 'overlap'
 r['final']=s
for k in range(2,9):print(k,collections.Counter(r['final'] for r in rows if r['arity']==str(k)))
print(collections.Counter(r['final'] for r in rows))
print(collections.Counter(r['final'] for r in short.values()))
sel=[r for i,r in sorted(short.items()) if r['final']=='retained']
import re
sets=[set(re.findall(r'([a-z0-9-]+)\(x\)',r['query'])) for r in sel]
assert all(len(a&b)<=1 for a,b in itertools.combinations(sets,2))
print(len(set.union(*sets)),max(collections.Counter(itertools.chain(*sets)).values()))
for name,rr in [('audit',rows),('shortlist',sel)]:
 with open(name+'.csv','w') as f:
  w=csv.DictWriter(f,fieldnames=['final','selection','arity','query','outcome','additional construction','deep','targeted','informal','antichain','near witnesses in literal order (count, example)','details','deeper_evidence'])
  w.writeheader();w.writerows(rr)
