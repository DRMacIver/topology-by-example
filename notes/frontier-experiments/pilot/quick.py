from topology_by_example import pair_coverage as pc, REPO_ROOT
from topology_by_example.content import load_content
import json
c=load_content()
v,r=pc.canonical_rules(c)
p=dict(pc.named_profiles(c))
g=pc.supplemental_rules(v,p,REPO_ROOT/'notes/forbidden-triples')
r.extend(g[''])
pc.catalogue_evidence(c,v,p,r)
t=pc._joint_theory(c,v,r,g)
print(len(p),len(t.rules))
from reduce import reduce
t=pc.Theory(v,list(enumerate(reduce(t.rules))))
print(len(t.rules))
p.update(pc.constructions(c,t,p,pc.recipes(c)[()]))
print(len(p))
rows={}
for k in sorted(p,key=lambda x:(len(x),x)):
 a=tuple(sorted(t.encode(t.consequences(p[k],k))))
 rows.setdefault(a,k)
print(len(rows))
json.dump([sorted(c.properties),v,list(t.rules),{k:a for a,k in rows.items()}],open('work/pilot/quick.json','w'))
