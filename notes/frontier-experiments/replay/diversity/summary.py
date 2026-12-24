import csv,glob,collections,statistics
D=collections.defaultdict(list)
for file in glob.glob('*[0-7]*.csv'):
 if not file.endswith(('out.csv','extra.csv','extended.csv')):continue
 for r in csv.DictReader(open(file)):
  a=[float(r[k]) for k in 'hits sat distinct collateral firstmax effective max shared'.split()]
  n=a[0];a.extend([100*a[3]/max(n,1),200*a[7]/max(1,n*(n-1)),float(r.get('satgroups',0)),float(r.get('satmax',0))])
  D[file[0]+('L' if 'extended' in file else ''),int(r['size']),r['method']].append(a)
with open('means.csv','w') as f:
 w=csv.writer(f);w.writerow('window size method hits sat distinct collateral firstmax effective max shared redundant_pct pair_pct satgroups satmax'.split())
 for k,g in sorted(D.items()):
  assert len(g)==5,k
  w.writerow([*k,*[round(statistics.mean(t),3) for t in zip(*g)]])
