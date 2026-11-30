import itertools, json, sys
sys.path.insert(0,'notes/grid-completion/properties/data')
exec(open('notes/grid-completion/properties/data/pairs.py').read().split("names=list(P)")[0])
names=list(P)
pairs={tuple(map(tuple,x)) for x in json.load(open(sys.argv[1]))}
def pr(x,y): return (x,y) in pairs or (y,x) in pairs
# implications
def s(l): return ('' if l[1] else '~')+l[0]
print("== 2-clauses involving new (as implications A => B)")
for (x,y) in sorted(pairs):
    if x[0] in NEW or y[0] in NEW:
        print(f"{s(x)} => {s((y[0],not y[1]))}")
tri=[]
for a,b,c in itertools.combinations(names,3):
    if not ({a,b,c}&NEW): continue
    for va,vb,vc in itertools.product((True,False),repeat=3):
        L=[(a,va),(b,vb),(c,vc)]
        if any(pr(x,y) for x,y in itertools.combinations(L,2)): continue
        if refuted(L): tri.append(L)
print("== minimal 3-clauses involving new:",len(tri))
for L in tri: print(' & '.join(s(l) for l in L), ' impossible')
