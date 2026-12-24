from choose import *
ct=collections.Counter()
with open('isolated','w') as f,open('isolated.csv','w') as g:
 w=csv.writer(g);w.writerow(['query','profiles_tested'])
 for l,r in zip(open('survivors'),csv.DictReader(open('all-distance.csv')),strict=True):
  if r['minimum_missing']=='none':
   a=list(map(int,l.split()));ct.update(a);w.writerow([query(a),r['SAT_checks']]);f.write(l)
print([(master[i//2],i%2,c) for i,c in ct.most_common(10)])
