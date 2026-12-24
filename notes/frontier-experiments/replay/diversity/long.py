from features import *
for i in [1,0]:
 p='diversity/'+str(i)
 a=data(dates[i])[np.load(p+'idx.npy')].tolist()
 b,ids,r,k=state('now')
 print('keys',k[:4],len(r),max(map(abs,ids)),flush=True)
 csr((unpack(b[x]&b[y]&b[z]) for x,y,z in a),p+'later')
 s=Solver(name='m22',bootstrap_with=r)
 y=np.array([int(not s.solve(assumptions=[ids[x] for x in t])) for t in a])
 np.save(p+'no',y);print(i,sum(y),flush=True)
