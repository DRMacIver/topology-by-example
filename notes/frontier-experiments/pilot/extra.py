import json
def extra():
 cols=[bytearray(60000) for _ in range(626)]
 keys=[]
 import os,pickle
 if os.path.exists("cols.bin"):return pickle.load(open("cols.bin","rb"))
 for file in ('expanded.json','binary.json'):
  for a,k in json.load(open(file)):
   idx=len(keys);keys.append(k)
   while a:
    n=a&-a
    cols[n.bit_length()-1][idx//8]|=1<<(idx%8)
    a-=n
 cols=[int.from_bytes(x,"little") for x in cols]
 pickle.dump((cols,keys),open("cols.bin","wb"))
 return cols,keys
def lookup():
 cols,keys=extra()
 def hit(x):
  m=cols[x[0]]
  for i in x[1:]:m &= cols[i]
  return keys[(m&-m).bit_length()-1] if m else ''
 return hit
