import json,struct,csv,numpy as np
m=json.load(open('1/meta.json'));s=open('1/closure_data.bin','rb').read()
n,co,r,o,pr,w=struct.unpack('<6I',s[:24])
B=[s[24+i*84:108+i*84] for i in range(r)]
fix='empty-space one-point-space sierpinski-space discrete-naturals cofinite-naturals rationals real-line unit-interval plane circle torus long-ray'.split()
print([x for x in fix if x not in m['base_spaces']])
R=[B[m['base_spaces'].index(x)] for x in fix if x in m['base_spaces']]
open('1/testbase','wb').write(struct.pack('<6I',n,co,len(R),o,pr,w)+b''.join(R)+s[24+84*r:])
q=np.load('1/q.npy');z=np.load('1/cl.npy')
indices=[int(i['reserve_index']) for i in csv.DictReader(open('sinkCap.csv'))]
with open('1/finalin','wb') as f:
 f.write(struct.pack('<III',len(indices),0,len(indices)));q[indices].tofile(f);z[indices].tofile(f)
