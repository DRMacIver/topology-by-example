exec(open('compare.py').read().split('with open(p+')[0])
import json,random,struct,subprocess
from pathlib import Path
root=Path('blind');root.mkdir(exist_ok=True)
names=json.load(open('../now/pool.json'))[0];qs=before('a')
lib.group(N,P(ptr),P(v),P(bucket),7400)
black={int(r['index']) for r in csv.DictReader(open('../caps/audit.csv')) if r['rating']!='-'}|{165523}
def make(t,chosen):
 pool=np.load('1opclean'+str(t)+'.npz')['allow']
 chosen=[i for i in chosen if i not in black]
 counts=[collections.Counter(b) for b in bucket[chosen].T];used=set(m[chosen])
 for i in np.flatnonzero(np.isin(m,pool)&ok&(cov*100<313*t)):
  if len(chosen)>=10000:break
  if i in black or m[i] in used or any(counts[j][x]>=10 for j,x in enumerate(bucket[i])):continue
  chosen.append(i);used.add(m[i])
  for j,x in enumerate(bucket[i]):counts[j][x]+=1
 assert len(chosen)==len(used)==10000 and not A[m[chosen]][:,m[chosen]].nnz
 assert np.all(ok[chosen]&(cov[chosen]*100<313*t)) and not (set(chosen)&black)
 assert max(max(c.values()) for c in counts)<=10
 return chosen
def native(t):
 path=root/str(t)
 chosen=make(t,np.load('1'+str(t)+'sinkCap.npy'))
 for i in range(10):
  with open(str(path)+'.in','wb') as f:
   f.write(struct.pack('<III',10000,0,10000));np.load('1/q.npy')[chosen].tofile(f);np.load('1/cl.npy')[chosen].tofile(f)
  subprocess.run(['./eng','1/testbase','equiv3',str(path)+'.in',str(path)+'.out','8'],check=True)
  links=np.fromfile(str(path)+'.out','i',offset=12).reshape(-1,2)
  if not len(links):break
  black.update(chosen[j] for j in links[:,0]);chosen=make(t,chosen)
 else:raise RuntimeError
 np.save(path,chosen)
if __name__=='__main__':
 for t in [98,101]:native(t)
