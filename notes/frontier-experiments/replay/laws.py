from topology_by_example.content import load_content
from topology_by_example.profile_dag import SIDE_CONDITION_LITERAL
import json
c=load_content()
v={p:i for i,p in enumerate(sorted(c.properties))}
def transfers(c, v, op):
    for t in c.transfers(op):
        if t.status != "lean":
            continue
        for cl in t.clauses:
            item = list(cl)
            if any(cond not in SIDE_CONDITION_LITERAL for _,cond in t.clause_conditions(cl)):continue
            for arg, cond in t.clause_conditions(cl):
                p, x = SIDE_CONDITION_LITERAL[cond]
                item.append((arg, p, not x))
            for i, (arg, p, x) in enumerate(item):
                if arg == "result":
                    yield (
                        2 * v[p] + (not x),
                        [(role, 2 * v[q] + val) for role, q, val in item[:i] + item[i + 1 :]],
                    )


laws={op:(o.arity,list(transfers(c,v,op))) for op,o in c.operators.items() if not o.stub}
json.dump([laws,sorted(c.spaces)],open('laws.json','w'))
