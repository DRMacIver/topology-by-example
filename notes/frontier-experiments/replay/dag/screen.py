exec(open('testop.py').read().split('e=[]')[0])
from width import graph
bits=np.unpackbits(np.fromfile(p+'z','u1').reshape(-1,80),axis=1,bitorder='little')
reps=np.fromfile(p+'rep','i');bad=set(np.load(p+'bad.npy'))
k=labels.index('kolmogorov-quotient')
s=Solver(name='m22',bootstrap_with=r+laws[k])
for i in np.flatnonzero((reps==np.arange(len(reps)))&(np.fromfile(p+'skip','u1')==0)):
 if not s.solve(assumptions=(1000+np.flatnonzero(bits[i])).tolist()):bad.add(i)
A,c=graph(p+'op');neg=np.zeros(A.shape[0],bool)
neg[c[list(bad)]]=True
neg|=A@neg
exclude=neg[c]&(c>=0)
print(p,len(bad),neg.sum(),exclude.sum(),flush=True)
np.save(p+'exclude',exclude)
