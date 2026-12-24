from measure import *
def hits(file):
 return {tuple(map(int,t[:3])):' '.join(t[3:]) for t in (l.split() for l in open(file))}
def stages(i):
 direct=hits(i+'.hits');ops=hits(i+'.ops')
 fan=hits({'all':'fan-all.ops','easy':'fan-easy.ops','7':'fan.ops'}[i]) if i in ('all','easy','7') else {}
 if i in ("3","10","easy","all"):
  ops.update({a:k for a,k in hits(i+".derived").items() if a not in fan and a not in direct})
 return direct,ops,fan
def union(i):
 d,o,f=stages(i)
 return f|o|d
results={i:union(i) for i in [*ideas,'easy','all']}
samples={q:i for i,q in seeds().items()}
meta={a:(i+1,int(z['best'])) for i,(l,z) in enumerate(zip(open(BASE/'survivors'),csv.DictReader(open(BASE/'maxima.csv')),strict=True)) if (a:=tuple(map(int,l.split()))) in results['all']}
def index(path):return {r['query']:r.get('id',r.get('trial')) for r in csv.DictReader(open(BASE/path))}
port=index('portfolio.csv');trial=index('trial.csv')
with open('impact.csv','w') as g:
 w=csv.writer(g);w.writerow('id bare direct via_existing_operators extra_compulsory total seed_count other in_80 other_in_80 portfolio trial'.split())
 for i,z in results.items():
  assert z.keys()<=results['all'].keys()
  d,o,f=stages(i);n=sum(query(a) in samples for a in z)
  n80=sum(meta[a][1]<251 for a in z)
  row=[i,len(hits('bare'+i+'.hits')) if i in ideas else '',len(d),len(o.keys()-d.keys()),len(f.keys()-d.keys()-o.keys()),len(z),n,len(z)-n,n80,n80-n,sum(query(a) in port for a in z),sum(query(a) in trial for a in z)]
  w.writerow(row);print(row)
with open('eliminations.csv','w') as g:
 w=csv.writer(g);w.writerow('query outcome ideas recipe reserve_row best_coverage seed portfolio trial'.split())
 for a,r in sorted(results['all'].items()):
  q=query(a);src=[i for i in ideas if a in results[i]]
  assert src
  w.writerow([q,'no' if r=='NO' else 'yes',','.join(src),r,*meta[a],samples.get(q,''),port.get(q,''),trial.get(q,'')])
for label in ('easy','all'):
 print(label,'refutations',sum(x=='NO' for x in results[label].values()),'multi',sum(sum(a in results[i] for i in ideas)>1 for a in results[label]))
print('fan',collections.Counter(v for a,v in hits('fan.ops').items() if a not in hits('7.hits')).most_common(5))
(R/'stamp').write_text(hashlib.sha256((R/'ideas.json').read_bytes()).hexdigest())
