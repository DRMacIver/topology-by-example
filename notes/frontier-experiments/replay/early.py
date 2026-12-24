import csv,json,random,glob,collections
from itertools import combinations
m=json.load(open('now/pool.json'))[0]
def query(a):return 'exists(x, '+' & '.join('~'*(x%2)+m[x//2]+'(x)' for x in a)+')'
def status(src):
 d={}
 for f in glob.glob(src+'.q?'):
  for l in open(f):
   if l.endswith('\n'):
    a,t,_=json.loads(l);d[tuple(a)]=t
 return d
base=status('eligible');deep=status('priority')
rows=json.load(open('priority.json'))
assert len(deep)==len(rows)==1600
used=set();rr=[];groups=collections.defaultdict(list)
for i,(a,p,x) in enumerate(rows,1):
 if deep[tuple(a)]!='clean':continue
 assert base[tuple(a)]=='clean'
 for pair in combinations([k//2 for k in a],2):
  assert pair not in used;used.add(pair)
 rr.append([i,query(a),p,x[9],x[14],x[15]]);groups[int(x[15]>0)].append((p,i,query(a)))
with open('panel.csv','w') as f:
 w=csv.writer(f);w.writerow(['id','query','model_output','min_support','compatible_named','one_fact_named']);w.writerows(rr)
rng=random.Random(7831);trial=[]
for group,t in groups.items():
 t.sort()
 for label,g in [('high',t[-len(t)//3:]),('low',t[:len(t)//3])]:
  for _,i,q in rng.sample(g,50):trial.append((q,i,group,label))
rng.shuffle(trial)
with open('panel-test.csv','w') as f,open('panel-key.csv','w') as g:
 w=csv.writer(f);v=csv.writer(g);w.writerow(['trial','query']);v.writerow(['trial','panel','one_fact_available','model_band'])
 for j,(q,i,h,l) in enumerate(trial,1):w.writerow([j,q]);v.writerow([j,i,h,l])
print(len(rr),len(used),len(trial))
