exec(open('notes/grid-completion/properties/data/pairs.py').read().split("names=list(P)")[0])
mp=[k for k,v in pb.properties.items() if v.name in ('Has multiple points','Empty')]
print(mp)
P.update({'r0':'P000135','indiscrete':'P000129','countable':'P000057','hereditarily-lindelof':'P000131','frechet-urysohn':'P000080','baire':'P000064','subsingleton':'~'+[k for k in mp if pb.properties[k].name=='Has multiple points'][0]})
SP='notes/grid-completion/properties/data/'
vals={s:pb.deduce(s).values for s in pb.spaces}
def val(s,n):
    p=P[n]; neg=p.startswith('~'); p=p.lstrip('~'); v=vals[s].get(p)
    return None if v is None else (not v if neg else v)
for l in open(SP+'proposed.txt'):
    l=l.split('#')[0].strip()
    if not l: continue
    h,c=l.split('=>'); hs=[x.strip() for x in h.split('&')]; c=c.strip()
    def lv(s,x): 
        if x.startswith('~'): 
            v=val(s,x[1:]); return None if v is None else not v
        return val(s,x)
    bad=[s for s in vals if all(lv(s,x) is True for x in hs) and lv(s,c) is False]
    unk=[s for s in vals if all(lv(s,x) is True for x in hs) and lv(s,c) is None]
    if bad or unk: print(l,'| counterex:',[(s,pb.spaces[s].name) for s in bad][:4],'| unknown:',len(unk))
