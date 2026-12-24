from replay import *
import sys
a=data(dates[1]);mask=np.zeros(len(a),bool)
for j in range(5):mask[j::5]=np.load('diversity/1'+str(j)+'allfilter.npy')
assert np.array_equal(mask[np.load('diversity/1idx.npy')],np.load('diversity/1filter.npy'))
idx=np.flatnonzero(mask)
print('80% size',len(idx),flush=True)
np.save('diversity/7idx',idx)
def run(file,*edits):
 t=open('diversity/'+file+'.py').read()
 for x,y in edits:t=t.replace(x,y)
 exec(t,globals())
sys.argv=['features','1']
run('features',('str(i)','"7"'),('np.random.default_rng(80191+i).choice(len(data(d)),100000,replace=False)','np.flatnonzero(mask)'))
sys.argv=['filtered']
run('narrow',('from features import *',''),('enumerate(dates[:-1])','[(1,dates[1])]'),('str(i)','"7"'))
run('long',('[1,0]','[1]'),('str(i)','"7"'))
exec(open('diversity/run.py').read().replace('picker.dylib','three.dylib').split('for i in map(int')[0])
p=P+'7';ptr,hit=load('later');y=-np.load(p+'no.npy')
idx=np.load(p+'idx.npy');a=data(dates[1])[idx].astype('i');u=a//2
parts=open('diversity/run.py').read()
exec('if True:\n'+parts[parts.index(' features='):parts.index(' with open(p+')].replace('if "bonus" in sys.argv[0]:methods=', 'methods|='))
with open(p+'extended.csv','w') as f:
 w=csv.writer(f);w.writerow('window seed method size hits sat distinct collateral firstmax effective max shared'.split())
 for seed in range(5):
  order=np.random.default_rng(3900+seed).permutation(len(a)).astype('i')
  for name,weights in methods.items():
   arr=(View*len(weights))(*(View(*(v.ctypes.data for v in features[k]),wt) for k,wt in weights.items()))
   q=np.empty(10000,dtype='i')
   pick(c.c_void_p(order.ctypes.data),c.c_void_p(q.ctypes.data),len(weights),arr)
   assert len(set(q))==10000 and q.max()<len(a)
   np.save(p+name+str(seed),idx[q])
   for row in evaluate(q):w.writerow([7,seed,name,*row])
   h=q[np.diff(ptr)[q]>0]
   if len(h)>=500:
    r=list(evaluate(h[:500]))[-1];r[0]=-500;w.writerow([7,seed,name,*r])
