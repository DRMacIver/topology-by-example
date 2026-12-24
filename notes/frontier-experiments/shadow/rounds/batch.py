from game import *
start,end=map(int,sys.argv[1:])
states={}
for i in range(4,end+1):
 s,row=init(i)
 if i>=start:states[i]=(row,s,*masks(row))
def classify(t):
 # A profile already above threshold and still compatible at the end certifies every intermediate state.
 row,s,b,k,h=states[end]
 pos=h;hit=-1
 for x in t:
  l=ids[x];pos&=~b[-l];hit&=b[l]
 if hit or not pos:return False
 u=(pos&-pos).bit_length()-1
 return k[u] in stable and s.solve(assumptions=row[k[u]]+[ids[x] for x in t])
old=states[start]
stable={k for i,k in enumerate(old[3]) if old[4]>>i&1}
files={i:open(f'r{i}.80','w') for i in states}
birth={t:i for i in range(start+1,end+1) for t in read(f"r{i}.added")}
for t in population(end):
 if classify(t):continue
 for i in states:
  if i<birth.get(t,start):continue
  y=check(t,*states[i])
  if y in ('yes','no'):break
  if y=='eligible':print(*t,file=files[i])
