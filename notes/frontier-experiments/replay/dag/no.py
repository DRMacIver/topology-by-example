from replay import *
import sys
i=int(sys.argv[1]);b,ids,r,k=state('now')
s=Solver(name='m22',bootstrap_with=r)
a=np.load('caps/0a.npy')[i::3].tolist()
np.save(f'dag/no{i}',np.array([not s.solve(assumptions=[ids[x] for x in t]) for t in a]))
