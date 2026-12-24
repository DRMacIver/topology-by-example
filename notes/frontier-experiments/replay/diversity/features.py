from replay import *
import sys
def csr(rows,p):
 ind=[0];out=bytearray()
 for a in rows:
  out.extend(a);ind.append(len(out)//2)
 np.savez(p,idx=np.frombuffer(out,dtype='<u2'),ptr=np.array(ind,dtype='i'))
def unpack(x):return np.flatnonzero(np.unpackbits(np.frombuffer(x.to_bytes((x.bit_length()+7)//8,'little'),dtype='u1'),bitorder='little')).astype('<u2').tobytes()
for i in map(int,sys.argv[1:]):
 d=dates[i];out='diversity/'+str(i);idx=np.random.default_rng(80191+i).choice(len(data(d)),100000,replace=False)
 a=data(d)[idx].astype(int).tolist();np.save(out+'idx',idx)
 b,ids,r,keys=state(d)
 def near(t):
  x,y,z=[b[j] for j in t];return unpack((x&y)|(x&z)|(y&z))
 csr(map(near,a),out+'near')
 print(i,'near',flush=True)
 s=Solver(name='m22',bootstrap_with=r)
 def logic(t):
  u=[ids[j] for j in t];ok,ls=s.propagate(assumptions=u);assert ok
  return np.asarray(sorted(set(ls+u)),dtype='<i2').tobytes()
 csr(map(logic,a),out+'logic')
 print(i,'logic',flush=True)
 b,_,_,keys=state(dates[i+1])
 csr((unpack(b[x]&b[y]&b[z]) for x,y,z in a),out+'hit')
 print(i,'done',flush=True)
