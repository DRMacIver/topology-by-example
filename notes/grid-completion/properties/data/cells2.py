import json,re
exec(open('notes/grid-completion/properties/data/cells.py').read().split("out={}")[0])
facts={}
for l in open(SP+'facts.txt'):
    if l.startswith('#') or ':' not in l: continue
    s,rest=l.split(':',1); facts[s.strip()]=[x for x in rest.split()]
ab=['limit-point-compact','countable-chain-condition','discrete','functionally-hausdorff','semiregular','pseudocompact','strongly-locally-compact','sigma-locally-compact','paracompact','countably-paracompact','hyperconnected','ultraconnected','totally-path-disconnected','extremally-disconnected','scattered','completely-metrizable','second-category','strongly-connected']
res={}
for sid,sp in sorted(c.spaces.items()):
    row=space_row(c,sid).values
    assum=[L(('' if b else '~')+p) for p,b in row.items()]
    fl=facts.get(sid,[])
    kinds={}
    for f in fl:
        k,lit=f.split(':'); assum.append(L(lit)); kinds[lit.lstrip('~')]=(k,not lit.startswith('~'))
    if not S.solve(assumptions=assum): print('CONTRADICTION',sid); continue
    r={}
    for p in ab:
        if p in row: r[p]=(row[p],'have')
        elif p in kinds: r[p]=(kinds[p][1],kinds[p][0])
        else:
            t=not S.solve(assumptions=assum+[-v(p)]); f=not S.solve(assumptions=assum+[v(p)])
            r[p]=(True,'T') if t else (False,'T') if f else (None,'?')
    res[sid]=r
json.dump(res,open(SP+'cells2.json','w'))
for sid,r in res.items():
    print(sid[:40].ljust(40),' '.join((({True:'+',False:'-',None:'?'}[r[p][0]])+r[p][1][0]).rjust(3) for p in ab))
