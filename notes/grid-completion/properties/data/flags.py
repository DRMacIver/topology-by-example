import json, collections
SP='notes/grid-completion/properties/data/'
a=json.load(open(SP+'cells.json')); b=json.load(open(SP+'cells2.json'))
cnt=collections.Counter(); flags=[]
for s in a:
    for p,x in a[s]['cells'].items():
        val,how=b[s][p]
        if s=='mysior-space' and p=='countably-paracompact': val,how=False,'D'
        if s=='franklin-rajagopalan-initial' and p in ('limit-point-compact','pseudocompact'): val,how='indep','I'
        cnt[how]+=1
        pv=x['pibase']; bk=[bb.split('.')[-1].lower() for bb in x['book']]
        msgs=[]
        if a[s]['pibase'] and pv is None: msgs.append('piB unknown')
        elif pv is not None and val!='indep' and pv!=val: msgs.append(f'piB={pv}')
        for bb in bk:
            if bb in ('has','lacks'):
                bv= bb=='has'
                if val!='indep' and bv!=val: msgs.append(f'book={bb}')
            elif bb not in ('none',): msgs.append(f'book={bb}')
        if msgs: flags.append((s,p,val,how,msgs))
print(cnt)
for f in flags: print(f)
