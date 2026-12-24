import numpy as np,json,csv,random
a=np.load('1a.npy');master=json.load(open('../now/pool.json'))[0]
rng=random.Random(175813);samples=[]
for t,c in [(85,25),(90,10),(95,0),(95,10),(101,5)]:
 for i in range(5):
  x=np.load(f'2-{i}-{t}-{c}.npy');assert len(x)==10000
  for k in rng.sample(list(x),4):samples.append([t,c,i,k,' '.join('~'*(j%2)+master[j//2] for j in a[k])])
rng.shuffle(samples)
with open('arm.csv','w') as f:
 w=csv.writer(f)
 for j,r in enumerate(samples,1):w.writerow([j,*r]);print(j,r[-1])
