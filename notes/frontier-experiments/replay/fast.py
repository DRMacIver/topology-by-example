from saturate import *
fn=ctypes.CDLL('./fast.dylib').invoke
fn.argtypes=[ctypes.c_int]*3+[ctypes.c_void_p]*3+[ctypes.c_int]+[ctypes.c_void_p]*2
def process(q,op,data,path):
 rules=ops[op][1];L=compress(data,rules,'arg1');R=compress(data,rules,'arg2');D=626
 mask=np.array([[x for x in i] for i in []])
 def matrix(z):
  return np.unpackbits(np.frombuffer(b''.join(x.to_bytes((len(z)+7)//8,'little') for x in pack(z)),dtype='u1').reshape(D,-1),axis=1,bitorder='little')[:,:len(z)]
 a=np.ascontiguousarray(matrix(L).T)
 width=(len(R)+63)//64
 b=np.frombuffer(b''.join(x.to_bytes(width*8,'little') for x in pack(R)),dtype=np.uint64)
 rr=[]
 for t,l in rules:
  rr.extend([t,len(l),*(i+{'arg1':2,'arg2':1,'result':0}[arg]*D for arg,i in l)])
 for t,l in base:rr.extend([t,len(l),*l])
 rr=np.array(rr+[-1],dtype='i')
 assert max(len(l) for _,l in rules+base)<64
 print(op,len(L),len(R),len(q),flush=True)
 with open(path+'.tmp','w') as f:
  for j in range(0,len(L),512):
   ans=np.full(len(q),-1,dtype='i')
   n=fn(len(a[j:j+512]),width,D,rr.ctypes.data,a[j:].ctypes.data,b.ctypes.data,len(q),q.ctypes.data,ans.ctypes.data)
   assert n>=0
   for i in np.flatnonzero(ans>=0):
    u,z=divmod(int(ans[i]),64*width)
    print(*q[i][q[i]>=0],op,op+'('+L[u+j]+','+R[z]+')',file=f)
   f.flush()
   q=q[ans<0]
   assert n==len(q)
   if j%2048==0:print(op,j,n,time.time(),flush=True)
 os.replace(path+'.tmp',path)
 return q
if __name__=='__main__':
 src,tag,*plan=sys.argv[1:]
 q=load(src)
 for op in plan:
  path=tag+'.'+op+'.hits'
  if os.path.exists(path):
   hits={tuple(map(int,l.split(op,1)[0].split())) for l in open(path)}
   q=q[[tuple(a[a>=0]) not in hits for a in q]]
  else:q=process(q,op,list(p),path)
 with open(tag+'.left','w') as f:
  for a in q:print(*a[a>=0],file=f)
