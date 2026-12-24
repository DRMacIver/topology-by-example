"""Isolated scratch layer. Never return Lean suggestions for these queries."""
import json,csv,sys,hashlib
from pathlib import Path
R=Path(__file__).resolve().parent
BASE=R.parent/'replay'
ideas=json.loads((R/'ideas.json').read_text())
def literals(s):
 return [(p.lstrip('~'),not p.startswith('~')) for p in s.split()]
def load(selection,extended=True):
 for i in selection:
  idea=ideas[i]
  for j,r in enumerate(idea.get('rules',[])):
   left,right=r.split(' > ')
   yield i,'rule',str(j),literals(left),literals(right)[0]
  if 'facts' in idea:
   yield i,'space','0',literals(idea['facts']+' '+(idea.get('extra','') if extended else '')),None
def build(selection,extended=True):
 import topology_by_example
 topology_by_example.__path__.append(str(BASE))
 from topology_by_example.query import QueryEngine
 kb=json.loads((BASE/'kb.json').read_text())
 assert kb['fingerprint']=='3ab54a95f1fae125'
 if not selection:return QueryEngine(json.dumps(kb))
 idx={p['id']:j for j,p in enumerate(kb['properties'])}
 for i,kind,j,f,c in load(selection,extended):
  tag='shadow-'+i+'-'+j;label='[UNVERIFIED] '+ideas[i]['name']
  if kind=='rule':
   kb['implications'].append(dict(id=tag,name=label,hypotheses=f,conclusion=c))
  else:
   kb['spaces'].append(dict(id=tag,name=label,subject=label,facts=[dict(property=p,value=v,direct=True) for p,v in f],conditions=[],pos_props=[idx[p] for p,v in f if v],neg_props=[idx[p] for p,v in f if not v],simplicity_rank=1))
 kb['fingerprint']=hashlib.sha256(json.dumps(kb).encode()).hexdigest()[:16]
 e=QueryEngine(json.dumps(kb))
 e.shadow_selection=tuple(selection)
 e.shadow_extended=extended
 return e
def ask(e,q):
 # Interpret only the unqualified single-space fragment in the scratch layer.
 from measure import config,base,v,query,names
 from pysat.solvers import Solver
 ast=e.parse_ast(q)
 obj=ast['formula']['data']
 if ast['axioms'] or ast['card_assumptions'] or obj.get('quant')!='exists' or obj['var']!='x':
  raise ValueError('Expected exists(x, signed conjunction)')
 body=obj['body']
 signs=[]
 for item in (body['data'] if body['kind']=='and' else [body]):
  neg=item['kind']=='not'
  node=item['data'] if neg else item
  if node['kind']!='atom' or node['data']['kind']!='prop' or node['data']['space']!={'kind':'var','name':'x'}:
   raise ValueError('Use only property literals')
  signs.append(2*names.index(node['data']['prop'])+neg)
 rules,spaces=config(e.shadow_selection,e.shadow_extended)
 required=[v[names[i//2]]*(-1 if i%2 else 1) for i in signs]
 with Solver(name='m22',bootstrap_with=base+rules) as sat:
  if not sat.solve(assumptions=required):return 'no','SAT exclusion in the experimental theory'
  for key,facts in spaces.items():
   if not sat.solve(assumptions=facts):raise ValueError('Inconsistent '+key)
   if all(not sat.solve(assumptions=facts+[-x]) for x in required):
    return 'yes',key
 if tuple(e.shadow_selection)==tuple(ideas) and e.shadow_extended and len(signs)==3:
  if (R/'stamp').exists() and (R/'stamp').read_text()==hashlib.sha256((R/'ideas.json').read_bytes()).hexdigest():
   q0=query(sorted(signs))
   for row in csv.DictReader(open(R/'eliminations.csv')):
    if row['query']==q0:return row['outcome'],row['recipe']
 d=e.run(q,max_witnesses=1,timeout_ms=5000)
 return d['status'],d.get('proof',{}).get('english','')[:320]
def seeds():
 return {str(i):r['query'] for i,r in enumerate(csv.DictReader(open(BASE/'vibe80.csv')),1)}
if __name__=='__main__':
 e=build(list(ideas))
 if sys.argv[1:]:
  for q in sys.argv[1:]:print('[SHADOW ONLY]',*ask(e,q))
 else:
  for i,q in seeds().items():print(i,"[SHADOW ONLY]",*ask(e,q))
