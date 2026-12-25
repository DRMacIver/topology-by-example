import struct
for d in ('1','h'):
 a=open(d+'/closure_data.bin','rb');n,m,b,o,p,w=struct.unpack('<6I',a.read(24))
 z=b''.join(a.read(w*8+4)[:w*8] for _ in range(500))
 open(d+'/test','wb').write(struct.pack('<3I',500,0,500)+struct.pack('3H',0,2,4)*500+z)
