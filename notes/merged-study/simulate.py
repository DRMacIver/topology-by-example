"""Check that the planned new spaces of the merged study get their full 11-property rows by the content's
unit propagation, from the planned facts, existing implications and planned transfer theorems."""
from topology_by_example.content import load_content, space_row, propagate, Derivation, _implication_ground
c = load_content()
P = ["first-countable","second-countable","separable","lindelof","metrizable","t2",
     "compact","sigma-compact","countably-compact","sequentially-compact","weakly-locally-compact"]
impl = [t for t in c.theorems.values() if t.kind == "implication" and t.zfc and t.unconditional]
existing_transfer = {op: [t for t in c.theorems.values() if t.kind=="transfer" and t.operator==op] for op in c.operators}
def iff(p): return [(("arg1",p,False),("result",p,True)), (("result",p,False),("arg1",p,True))]
def up(p): return [(("arg1",p,False),("result",p,True))]
def down(p): return [(("result",p,False),("arg1",p,True))]
NEW = {
 # countable power: new transfer theorems (planned)
 "countable-power": [("countable-power-second-countable", up("second-countable")),
                     ("countable-power-separable", up("separable")),
                     ("countable-power-metrizable", up("metrizable")),
                     ("countable-power-sequentially-compact", up("sequentially-compact")),
                     ("countable-power-sigma-compact", [(("result","sigma-compact",False),("arg1","compact",True))])],
 # open extension (planned operator); t2 clause needs arg1 nonempty
 "open-extension": [("open-extension-first-countable", iff("first-countable")),
                    ("open-extension-second-countable", iff("second-countable")),
                    ("open-extension-separable", [(("result","separable",True),)]),
                    ("open-extension-lindelof", iff("lindelof")),
                    ("open-extension-compact", iff("compact")),
                    ("open-extension-sigma-compact", iff("sigma-compact")),
                    ("open-extension-countably-compact", iff("countably-compact")),
                    ("open-extension-sequentially-compact", iff("sequentially-compact")),
                    ("open-extension-weakly-locally-compact", iff("weakly-locally-compact")),
                    ("open-extension-not-t2", [(("result","t2",False),)])],
 # one-point compactification (planned operator)
 "one-point-compactification": [("opc-compact", [(("result","compact",True),)]),
                    ("opc-t2", [(("arg1","t2",False),("arg1","weakly-locally-compact",False),("result","t2",True))]),
                    ("opc-separable", [(("arg1","separable",False),("arg1","compact",True),("result","separable",True))])],
 "sum": [],
}
def clauses_for(subject, op, args):
    out = []
    for t in existing_transfer.get(op, []):
        for cl in t.clauses:
            lits = []
            for role, p, v in cl:
                lits.append((subject if role=="result" else args[int(role[3:])-1], p, v))
            out.append((t.id, "lean", tuple(lits)))
    for tid, cls in NEW.get(op, []):
        for cl in cls:
            out.append((tid, "claimed", tuple((subject if r=="result" else args[int(r[3:])-1], p, v) for r,p,v in cl)))
    return out
rows = {}
def row_of(sid):
    if sid in rows: return rows[sid]
    if sid in c.spaces:
        r = space_row(c, sid); rows[sid] = {p: d for p, d in r.derivations.items()}; return rows[sid]
    raise KeyError(sid)
def plan(sid, facts=None, op=None, args=()):
    facts = facts or {}
    known = {}
    for a in args:
        for p, d in row_of(a).items(): known[(a,p)] = d
    for p, v in facts.items(): known[(sid,p)] = Derivation(v, "claimed", recorded=True)
    cls = _implication_ground(impl, sid, c) + clauses_for(sid, op, list(args)) if op else _implication_ground(impl, sid, c)
    k, probs = propagate(known, cls)
    rows[sid] = {p: d for (s,p), d in k.items() if s == sid}
    vals = "".join("?" if p not in rows[sid] else ("1" if rows[sid][p].value else "0") for p in P)
    print(f"{sid:38s} {vals}  {'PROBLEMS '+str(probs) if probs else ''}")
    return vals
print("planned rows (merged order FC SC sep Lind metr T2 cpt sigc cc sc wlc)")
plan("baire-space", op="countable-power", args=["discrete-naturals"])
plan("double-arrow", {"complete-linearly-orderable": True, "first-countable": True, "separable": True, "second-countable": False})
plan("rational-sequence-topology", {"first-countable": True, "separable": True, "t2": True, "weakly-locally-compact": True, "countable-extent": False})
plan("rational-sequence-compactification", {"sequentially-compact": True, "first-countable": False}, op="one-point-compactification", args=["rational-sequence-topology"])
plan("rational-sequence-compactification(as a base space)", {"compact": True, "t2": True, "separable": True, "sequentially-compact": True, "first-countable": False})
plan("omega-one-open-extension", op="open-extension", args=["omega-one"])
plan("omega-one-power-open-extension", op="open-extension", args=["omega-one-power"])
# FR (ZFC; FC unknown): facts
plan("franklin-rajagopalan-space", {"separable": True, "t2": True, "weakly-locally-compact": True, "sequentially-compact": True, "compact": False})
plan("franklin-rajagopalan-power", op="countable-power", args=["franklin-rajagopalan-space"])
plan("franklin-rajagopalan-plus-compactification", op="sum", args=["franklin-rajagopalan-space", "rational-sequence-compactification"])
plan("franklin-rajagopalan-power-plus-compactification", op="sum", args=["franklin-rajagopalan-power", "rational-sequence-compactification"])
print("under t = aleph_1 (FC asserted true):")
plan("franklin-rajagopalan-space[t=w1]", {"separable": True, "t2": True, "weakly-locally-compact": True, "sequentially-compact": True, "compact": False, "first-countable": True})
plan("franklin-rajagopalan-power[t=w1]", op="countable-power", args=["franklin-rajagopalan-space[t=w1]"])
