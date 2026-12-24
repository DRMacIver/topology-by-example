from choose import *
def getpool():
 a=data('now')
 names=set(json.load(open('laws.json'))[1]);b,ids,r,k=state('now')
 named=sum(1<<i for i,w in enumerate(k) if w in names)
 return names,b,k,named
def detail(a):
 x,y,z=a
 for i,j,l in ((x,y,z),(y,x,z),(z,x,y)):
  yield b[j]&b[l]&~b[i^1]&named
def measure(A,tag):
 freq=np.zeros((626,len(k)),dtype='i')
 hist=collections.Counter()
 for q in A:
  s=0
  for i,m in zip(q,detail(q)):
   s+=m.bit_count()
   while m:
    t=m&-m;m-=t;freq[i,t.bit_length()-1]+=1
  hist[s]+=1
 total=sum(hist.values());print(tag,total,hist[0],sum(hist[j] for j in range(1,6)),max(hist),int(freq.max()),np.count_nonzero(freq))
 with open(tag+'-leverage.csv','w') as f:
  o=csv.writer(f);o.writerow(['space','required_sign','questions'])
  for h in np.argsort(-freq.ravel())[:500]:
   i,j=map(int,divmod(h,len(k)))
   if not freq[i,j]:break
   o.writerow([k[j],'~'*(i%2)+master[i//2],freq[i,j]])
if __name__=='__main__':
 names,b,k,named=getpool()
 for file in sys.argv[1:]:
  measure([tuple(map(int,l.split())) for l in open(file)],file)
