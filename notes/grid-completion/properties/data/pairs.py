import itertools, time, json, sys
from topology_by_example.pibase import load_pibase
pb = load_pibase('data/sources/pi-base')
P = {'t0':'P000001','t1':'P000002','t2':'P000003','urysohn':'P000004','regular':'P000011','completely-regular':'P000012','normal':'P000013','completely-normal':'P000014','perfectly-normal':'P000015',
'first-countable':'P000028','second-countable':'P000027','separable':'P000026','lindelof':'P000018','metrizable':'P000053',
'compact':'P000016','sigma-compact':'P000017','countably-compact':'P000019','sequentially-compact':'P000020','weakly-locally-compact':'P000023',
'connected':'P000036','path-connected':'P000037','locally-connected':'P000041','locally-path-connected':'P000042','totally-disconnected':'P000047','totally-separated':'P000048','zero-dimensional':'P000050',
'limit-point-compact':'P000021','countable-chain-condition':'P000029','discrete':'P000052',
'functionally-hausdorff':'P000009','semiregular':'P000010','pseudocompact':'P000022','strongly-locally-compact':'P000024','sigma-locally-compact':'P000025','paracompact':'P000030','countably-paracompact':'P000032','hyperconnected':'P000039','ultraconnected':'P000040','totally-path-disconnected':'P000046','extremally-disconnected':'P000049','scattered':'P000051','completely-metrizable':'P000055','second-category':'~P000056','strongly-connected':'P000060'}
NEW=set(list(P)[26:])
def lit(name,val):
    p=P[name]
    if p.startswith('~'): return (p[1:], not val)
    return (p,val)
def refuted(assign):
    d={}
    for n,v in assign:
        p,vv=lit(n,v)
        if p in d and d[p]!=vv: return True
        d[p]=vv
    return pb.refute(d) is not None
names=list(P)
t=time.time()
pairs=set()
for a,b in itertools.combinations(names,2):
    for va in (True,False):
        for vb in (True,False):
            if refuted([(a,va),(b,vb)]): pairs.add(((a,va),(b,vb)))
print('pairs time',time.time()-t, len(pairs), file=sys.stderr)
json.dump([list(map(list,x)) for x in pairs], open(sys.argv[1],'w'))
