from engine import e
import csv,json,sys
j=int(sys.argv[1])
f=open('rest'+str(j),'w')
for row in list(csv.DictReader(open('screen.csv')))[j::4]:
 if row['selection'] or row['outcome']!='clean' or row['additional construction']:continue
 q=row['query']
 d=e.run(q,max_depth=4,max_nodes=4096,max_candidates=1500,max_prover_nodes=12000,timeout_ms=8000,max_witnesses=1)
 print(json.dumps([0,q,d['status'],d.get('conditional_incomplete',False) or d.get('matches_incomplete',False) or d.get('impact',{}).get('incomplete',False),str(d.get('conditional',[]))[:180],d.get('proof',{}).get('english','')[:260]]),file=f,flush=True)
