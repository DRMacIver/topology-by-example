import json,sys,yaml,glob,os
from pysat.solvers import Minisat22
from topology_by_example.content import load_content, space_row
from topology_by_example.pibase import load_pibase
from topology_by_example.sources import load_source
from topology_by_example.merged import merged_view
SP='notes/grid-completion/properties/data/'
c=load_content('content'); pb=load_pibase('data/sources/pi-base'); src=load_source('data/sources/steen-seebach-2e')
book={}
for m in merged_view(src): book[(m.space,m.property)]=m.status
NEW18={'limit-point-compact':('P000021','weakly-countably-compact'),'countable-chain-condition':('P000029','countable-chain-condition'),'discrete':('P000052','discrete'),
'functionally-hausdorff':('P000009','urysohn'),'semiregular':('P000010','semiregular'),'pseudocompact':('P000022','pseudocompact'),'strongly-locally-compact':('P000024','strongly-locally-compact'),
'sigma-locally-compact':('P000025','sigma-locally-compact'),'paracompact':('P000030','paracompact'),'countably-paracompact':('P000032','countably-paracompact'),'hyperconnected':('P000039','hyperconnected'),
'ultraconnected':('P000040','ultraconnected'),'totally-path-disconnected':('P000046','totally-path-disconnected'),'extremally-disconnected':('P000049','extremally-disconnected'),
'scattered':('P000051','scattered'),'completely-metrizable':('P000055','topologically-complete'),'second-category':('~P000056','second-category'),'strongly-connected':('P000060','strongly-connected')}
# theory
TH=[]
for t in c.theorems.values():
    if t.kind=='implication' and not t.conditions and not t.axioms:
        TH.append(([( ('~' if not l[1] else '')+l[0]) if isinstance(l,tuple) else str(l) for l in t.hypotheses], None if t.conclusion is None else (('~' if not t.conclusion[1] else '')+t.conclusion[0] if isinstance(t.conclusion,tuple) else str(t.conclusion))))
for l in open(SP+'proposed.txt'):
    l=l.split('#')[0].strip()
    if l: h,cc=l.split('=>'); TH.append(([x.strip() for x in h.split('&')],cc.strip()))
vars={}
def v(n):
    n=n.lstrip('~'); 
    if n not in vars: vars[n]=len(vars)+1
    return vars[n]
def L(s): return -v(s) if s.startswith('~') else v(s)
cls=[[-L(x) for x in h]+([] if cc in (None,'false') else [L(cc)]) for h,cc in TH]
S=Minisat22(bootstrap_with=cls)
out={}
for sid,sp in sorted(c.spaces.items()):
    row=space_row(c,sid).values
    assum=[L(('' if b else '~')+p) for p,b in row.items() if p in vars or True]
    rec={'construction': (sp.operator, sp.args), 'pibase': sp.cross_ids.get('pi-base'), 'book': sp.cross_ids.get('steen-seebach'), 'cells':{}}
    pbv=pb.deduce(sp.cross_ids['pi-base']).values if sp.cross_ids.get('pi-base') else {}
    for p,(pid,bid) in NEW18.items():
        cur=row.get(p)
        if not S.solve(assumptions=assum): der='CONTRA'
        else:
            t=not S.solve(assumptions=assum+[-v(p)]); f=not S.solve(assumptions=assum+[v(p)])
            der= 'T' if t else 'F' if f else '?'
        neg=pid.startswith('~'); pv=pbv.get(pid.lstrip('~'))
        if pv is not None and neg: pv= not pv
        bks=[]
        for n in (rec['book'] or []):
            s=book.get((n,bid)); bks.append(str(s) if s else 'none')
        rec['cells'][p]={'current':cur,'derived':der,'pibase':pv,'book':bks}
    out[sid]=rec
json.dump(out,open(SP+'cells.json','w'),indent=1,default=str)
# print table
ab={'limit-point-compact':'LPC','countable-chain-condition':'ccc','discrete':'D','functionally-hausdorff':'FH','semiregular':'SR','pseudocompact':'PC','strongly-locally-compact':'SLC','sigma-locally-compact':'sLC','paracompact':'Pa','countably-paracompact':'CP','hyperconnected':'HC','ultraconnected':'UC','totally-path-disconnected':'TPD','extremally-disconnected':'ED','scattered':'Sc','completely-metrizable':'CM','second-category':'2C','strongly-connected':'SC'}
print('space'.ljust(46),' '.join(a.rjust(4) for a in ab.values()))
for sid,rec in out.items():
    cells=[]
    for p in ab:
        x=rec['cells'][p]
        cur={True:'t',False:'f',None:''}[x['current']]
        d=x['derived'] if x['derived']!='?' else '.'
        pv={True:'1',False:'0',None:'-'}[x['pibase']] if rec['pibase'] else ' '
        bk=''.join({'has':'1','lacks':'0','inapplicable':'d','unknown':'u','conflict':'X','none':' '}.get(b.split('.')[-1].lower(),b[:1]) for b in x['book'])
        cells.append((cur or d)+pv+(bk[:1] if bk else ' '))
    print(sid[:46].ljust(46),' '.join(s.rjust(4) for s in cells))
