import yaml,glob,os,itertools,json,sys
from pysat.solvers import Minisat22
SP='notes/grid-completion/properties/data/'
# existing implications
TH=[]
for f in sorted(glob.glob('content/theorems/*.md')):
    d=yaml.safe_load(open(f).read().split('---')[1])
    if d['kind']=='implication' and not d.get('conditions'):
        TH.append((os.path.basename(f)[:-3],d['hypotheses'],d['conclusion']))
NEWTH=[l.split('#')[0].strip() for l in open(SP+'proposed.txt') if l.split('#')[0].strip()]
for i,l in enumerate(NEWTH):
    h,c=l.split('=>'); TH.append(('new%d'%i,[x.strip() for x in h.split('&')],c.strip()))
vars={}
def v(n):
    n=n.lstrip('~')
    if n not in vars: vars[n]=len(vars)+1
    return vars[n]
def L(s): return -v(s) if s.startswith('~') else v(s)
clauses=[]
for _,h,c in TH:
    cl=[-L(x) for x in h]
    if c!='false': cl.append(L(c))
    clauses.append(cl)
S=Minisat22(bootstrap_with=clauses)
lines=open(SP+'theory.txt').read().splitlines()
miss=[]
for ln in lines:
    if '=>' in ln and not ln.startswith('=='):
        a,b=[x.strip() for x in ln.split('=>')]
        lits=[a, b[1:] if b.startswith('~') else '~'+b]
    elif ln.endswith('impossible'):
        lits=[x.strip() for x in ln.replace('impossible','').split('&')]
    else: continue
    if S.solve(assumptions=[L(x) for x in lits]): miss.append(ln)
print(len(miss))
for m in miss: print(m)
