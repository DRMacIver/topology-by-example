from trial import *
z=np.array([int(r['reserve_index']) for r in csv.DictReader(open('sinkCap.csv'))])
assert make(95,z)==list(z)
np.save(root/'95',z)
order=np.random.default_rng(423709).permutation(N)
key=collections.defaultdict(list)
for t in [95,98,101]:
 arr=np.load(root/f'{t}.npy')
 assert make(t,arr)==list(arr)
 for j in order[np.isin(order,arr)][:100]:key[j].append(t)
ids=list(key);random.Random(312478).shuffle(ids)
with open(root/'key','w') as f,open(root/'questions','w') as g,open(root/'coded','w') as h:
 for j,i in enumerate(ids,1):
  print(j,i,*key[i],file=f);print(j,*('~'*(k%2)+names[k//2] for k in qs[i]),file=g);print(*qs[i],file=h)
print(len(ids))
