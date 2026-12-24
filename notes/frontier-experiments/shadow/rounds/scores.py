from game import *
stats=collections.defaultdict(list)
f=csv.writer(open('effort.csv','w'));f.writerow(['round','draw','arity','effort','answer','new_last','question'])
g=csv.writer(open('changes.csv','w'));g.writerow('round before T A pass yes no compat new other after'.split())
seen=set()
for i in range(5,15):
 s,row=init(i);args=row,s,*masks(row)
 prev=set(read(f'r{i-1}.80'));cur=set(read(f'r{i}.80'));new=set(read(f'r{i}.added'))
 diff=collections.Counter(check(t,*args) for t in prev-cur)
 assert not diff['eligible']
 labels=open(f'r{i}.labels').read().split()
 last=set(read(f'r{i-1}.added'))
 for j,(t,l) in enumerate(zip(read(f'r{i}.draw'),labels,strict=True)):
  y=check(t,*args)
  assert t in prev and t not in seen and (y in ('eligible','compatible'))==(l=='-'),(i,j,t,l,y)
  seen.add(t)
  f.writerow([i,j+1,len(t),l,y,t in last,query(t)])
  for k in [str(len(t)),str(t in last)]+[lit(x) for x in t]:stats[k].append((l,i))
 line=[i,len(prev),*(labels.count(k) for k in 'TA-'),*(diff[k] for k in ['yes','no','compatible']),len(cur&new),len(cur-prev-new),len(cur)]
 print(*line,flush=True);g.writerow(line)
with open('signals.csv','w') as o:
 w=csv.writer(o);w.writerow(['feature','n','rounds','T','A','pass'])
 for k,a in sorted(stats.items(),key=lambda kv:-len(kv[1])):
  w.writerow([k,len(a),len(set(i for l,i in a)),*(sum(l==v for l,i in a) for v in 'TA-')])
