from choose import *
import math
# Does selecting by survival still help within explicitly investigated topics?
ranks={tuple(sorted(2*master.index(x.lstrip('~'))+int(x.startswith('~')) for x in (r['a'],r['b'],r['c']))):r for r in csv.DictReader(open('../../notes/triple-priorities/status.csv'))}
def labels(d):
 a=data(d); x=np.load(d+'/X.npy');p=np.load(d+'/score.npy') if d!='now' else None
 return {k:(i,r) for i,q in enumerate(a) if (r:=ranks.get(k:=tuple(q)))}
def phase(d,which):
 P=np.load(d+'/score.npy')
 X=np.load(d+'/X.npy')
 from sklearn.metrics import roc_auc_score
 for metric,val in [('score',P),('missing',-X[:,15]),('support',X[:,9])]:
  t=[(r['outcome']=='open',val[i]) for k,(i,r) in which.items()]
  print(d,metric,len(t),round(roc_auc_score(*zip(*t)),4))
q=labels(dates[1]);phase(dates[1],q)
print('historical',collections.Counter(r['outcome'] for i,r in q.values()))
remain=labels('now');print('remain',collections.Counter(r['outcome'] for i,r in remain.values()))
base={a:s for a,s,h in records('eligible')}
print('at query',collections.Counter((r['outcome'],base.get(a,'untested')) for a,(i,r) in remain.items()))
a=data('now');m=code(a)
n=np.ones(len(a),dtype="i")
live=np.ones(len(a),dtype=bool);n[:]=1
for d in reversed(dates[:-1]):
 live&=np.isin(m,code(data(d)),kind='sort');n[live]+=1
np.save('age',n)
print('age',collections.Counter(n.tolist()))
