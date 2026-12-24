exec(open('sweep.py').read().split('with open(')[0])
import json
lib.group(N,P(ptr),P(v),P(g),7400)
bad={int(r['index']) for r in csv.DictReader(open('audit.csv')) if r['rating']!='-'}
full=np.loadtxt('shadow',dtype=int)[:,1]
q=[j for j in np.load('2-0-95-10.npy') if j not in bad]
u=set(q);count=np.array([np.bincount(row,minlength=N) for row in g[q].T])
for j in np.random.default_rng(202623).permutation(N):
 if len(q)==10000:break
 if j in u or j in bad or full[j] or cov[j]*100>=313*95:continue
 sl=(np.arange(4),g[j])
 if max(count[sl])>=10:continue
 count[sl]+=1;q.append(j);u.add(j)
assert len(set(q))==10000 and not set(q)&bad and count.max()<=10 and not full[q].any()
a=np.load('1a.npy');names=json.load(open('../now/pool.json'))[0]
with open('candidates.csv','w') as f:
 w=csv.writer(f);w.writerow(['reserve_index','maximum_compatible_coverage','query','bucket1','bucket2','bucket3','bucket4'])
 for j in q:w.writerow([j,cov[j],'exists(x, '+' & '.join('~'*(x%2)+names[x//2]+'(x)' for x in a[j])+')',*g[j]])
