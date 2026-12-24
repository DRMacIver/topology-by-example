from topology_by_example.content import load_content
from topology_by_example.reconstruction import generated_targets
from topology_by_example import REPO_ROOT
import json
c=load_content()
p=json.load(open(REPO_ROOT/'notes/open-problems-survey/catalogue.json'))['problems']
rows,cells,_=generated_targets(c,p)
print(len(rows),len(cells))
json.dump({k:sorted(v) for k,v in rows.items()},open('known.json','w'))
