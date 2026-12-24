import csv,collections
groups={
'alternating lines':'5.1 5.3 5.6 5.7 8.6 10.10',
'finite subsets':'6.5 7.9 10.6 12.1 12.5 12.7 13.2 13.8 14.7',
'finite subsets with metric level':'8.9 11.10 14.5',
'large vector space with line tests':'8.2 11.2 11.3 13.1 13.5 14.10',
'support levels':'11.9 12.8',
'compact tail':'13.10 14.2',
'multiple poles':'6.3 8.10 9.8'}
lookup={x:k for k,v in groups.items() for x in v.split()}
seen=set()
with open('effort.csv') as f,open('families.csv','w') as out:
 w=csv.writer(out);w.writerow(['id','effort','family','repeat'])
 counts=collections.Counter()
 for a in csv.DictReader(f):
  x=a['round']+'.'+a['draw'];l=a['effort']
  k=lookup.get(x,x);repeat=k in seen
  w.writerow([x,l,k,repeat]);seen.add(k)
  counts[l,repeat]+=1
 print(counts)
