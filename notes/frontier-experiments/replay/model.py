from replay import *
from sklearn.ensemble import HistGradientBoostingClassifier
from sklearn.metrics import roc_auc_score
import csv
rng=np.random.default_rng(667)
def fit(x,y):
 return HistGradientBoostingClassifier(max_iter=100,max_leaf_nodes=20,min_samples_leaf=130,l2_regularization=3,random_state=72).fit(x,y)
def stats(t,pr):
 n=len(t)//10
 order=np.argsort(pr)
 return [len(t),round(t.mean(),5),round(roc_auc_score(t,pr),5),round(t[order[:n]].mean(),5),round(t[order[-n:]].mean(),5)]
held=np.array([any(w in x for w in ('homogeneous','homeomorph','orbit','rigid','stabilizer','fundamental','homology','contract','path','acyclic','euclidean','manifold','connected','arc-')) for x in master])
print('held',held.sum())
x=[];y=[];g=[]
metrics=csv.writer(open('validation.csv','w',buffering=1))
metrics.writerow('date variant n mean_survival auc bottom_decile top_decile'.split())
for i,d in enumerate(dates):
 while not Path(d+'/X.npy').exists() or (i<6 and not Path(d+'/y.npy').exists()):time.sleep(8)
 time.sleep(1)
 a=data(d);X=np.load(d+'/X.npy'); group=held[a//2].any(1)
 print('support',d,len(a),(X[:,12]==0).sum(),(X[:,14]==0).sum(),(X[:,15]>0).sum())
 if i<6:
  Y=np.load(d+'/y.npy'); valid=Y>=-1
  win=(Y==0).astype(int)
 if i:
  xx,yy,gg=map(np.concatenate,(x,y,g))
  mdl=fit(xx,yy)
  p=mdl.predict_proba(X)[:,1];np.save(d+'/score',p)
  if i<6:
   for label,mask,u in [('all',valid,p),('missing',valid,-X[:,15]),('support',valid,X[:,9]),('families',valid&group,fit(xx[~gg],yy[~gg]).predict_proba(X)[:,1])]:
    if np.unique(win[mask]).size<2:continue
    val=stats(win[mask],u[mask]);print('score',d,label,val);metrics.writerow([d,label,*val])
   for j in [12,14,15]:
    mask=valid&(X[:,j]==0)
    print('rates',j,mask.sum(),win[mask].mean(),win[valid&~mask].mean())
 if i<6:
  idx=rng.choice(np.flatnonzero(valid),min(150000,valid.sum()),replace=False)
  x.append(X[idx]);y.append(win[idx]);g.append(group[idx])
