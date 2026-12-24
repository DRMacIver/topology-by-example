from common import *
import math
rng=random.Random(55)
gaps=collections.defaultdict(set)
for l in open('gaps'):
 a=tuple(sorted(map(int,l.split())))
 gaps[len(a)].add(a)
for k in range(2,9):
 for a in rng.sample(sorted(gaps[k]),min(1000,len(gaps[k]))):
  assert not bits(a) and all(bits(set(a)-{i}) for i in a)
 if k<=3:
  for _ in range(100000):
   a=tuple(sorted(i*2+rng.randrange(2) for i in rng.sample(range(len(names)),k)))
   assert (a in gaps[k])==(not bits(a) and all(bits(set(a)-{i}) for i in a))
 print(k,len(gaps[k]),math.comb(len(names),k)*2**k)
