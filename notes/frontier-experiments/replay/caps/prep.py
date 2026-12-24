from replay import *
import sys,csv
now=int(sys.argv[1]);p='caps/'+str(now);d='now' if now else dates[1]
if now:
 a=np.loadtxt('survivors',dtype='i');level=np.array([int(r['best']) for r in csv.DictReader(open('maxima.csv'))]);n=313
else:
 a=data(d);level=np.zeros(len(a),int);n=305
 for j in range(5):level[j::5]=np.load('caps/level%d.npy'%j)
 assert np.array_equal(np.flatnonzero(level<244),np.load('diversity/7idx.npy'))
print(d,[(t,int(sum(level*100<t*n))) for t in (75,80,81,82,83,85,87,90,95,98,100,101)],flush=True)
np.save(p+'cov',level);np.save(p+'a',a)
b,ids,r,k=state(d)
def unpack(x):return np.flatnonzero(np.unpackbits(np.frombuffer(x.to_bytes((x.bit_length()+7)//8,'little'),dtype='u1'),bitorder='little')).astype('<u2').tobytes()
def make(name,func):
 off=[0]
 with open(p+name,'wb') as f:
  for t in a.tolist():
   f.write(unpack(func(*t)));off.append(f.tell()//2)
 np.save(p+name+'ptr',np.array(off,dtype='i'))
def gap(x,y,z):
 u,v,w=b[x],b[y],b[z];h=(u&v)|(v&w)|(u&w)
 return h&~(b[x^1]|b[y^1]|b[z^1]) or h
make('gap',gap)
print('gap done',flush=True)
if not now:
 b,ids,r,k=state('now')
 make('hit',lambda x,y,z:b[x]&b[y]&b[z])
