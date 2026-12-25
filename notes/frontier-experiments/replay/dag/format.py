import sys,numpy as np,json,struct,os
d=sys.argv[1];p='1' if d=='1' else '0'
a=np.load('../caps/'+p+'a.npy');m=json.load(open(d+'/meta.json'));names=json.load(open('../now/pool.json'))[0];props=m['props']
assert set(props)<=set(names)
idx=np.array([2*props.index(x)+s if x in props else -1 for x in names for s in range(2)])
v=np.sort(idx[a],axis=1);assert v.min()>=0
z=np.empty((len(a),80),'u1')
for j in range(1 if p=='1' else 5):
 z[j::(1 if p=='1' else 5)]=np.fromfile(p+'cl'+str(j),'u1').reshape(-1,80)
b=np.unpackbits(z,axis=1,bitorder='little')
assert np.all(b[np.arange(len(a))[:,None],a])
b[:,:2*len(props)]=b[:,np.argsort(idx)[-2*len(props):]];b[:,2*len(props):]=0
z=np.packbits(b,axis=1,bitorder='little')
np.save(d+'/cl',z);np.save(d+'/q',v.astype('u2'))
s=open(d+'/closure_data.bin','rb').read();n,co,r,o,pr,w=struct.unpack('<6I',s[:24])
B=[s[24+i*84:108+i*84] for i in range(r)]
fix='empty-space one-point-space discrete-naturals cofinite-naturals rationals real-line unit-interval'.split()
R=[B[m['base_spaces'].index(x)] for x in fix]
open(d+'/small','wb').write(struct.pack('<6I',n,co,len(R),o,pr,w)+b''.join(R)+s[24+84*r:])
def write(name,q,x):
 f=open(d+'/'+name,'wb');f.write(struct.pack('<III',len(q),0,len(q)));q.astype('<u2').tofile(f);x.tofile(f);f.close()
write('bench',v[:500],z[:500]);write('bench2',v[:5000],z[:5000])
print(len(a),len(np.unique(z.view('V80'))),flush=True)
