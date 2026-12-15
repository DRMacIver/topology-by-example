"""How many candidate combinations of an earlier report does the ledger now settle?"""
import json, sys
sys.path.insert(0, "work/sat-sampling")
from pysat.solvers import Solver
import sample
S = sample.Setup()
sol = Solver(name="g4", bootstrap_with=S.clauses)
led = sample.ledger()
opens = [e["literals"].items() for e in led if e["kind"] == "open"]
for name in sys.argv[1:]:
    r = json.load(open(f"work/sat-sampling/{name}/report.json"))["ranked"]
    for label, sel in (("pairs", [x for x in r if x["size"] == 2 and x["gap_spaces"] <= 3 and x["min_support"] >= 40]),
                       ("triples", [x for x in r if x["size"] == 3 and x["gap_spaces"] == 0 and x["min_support"] >= 120])):
        c = {"witnessed": 0, "impossible": 0, "open/independent": 0, "unresolved": 0}
        for x in sel:
            comb = [(p, v) for p, v in x["literals"]]
            m = -1
            for l in comb:
                m &= S.W.get(l, 0)
            if m:
                c["witnessed"] += 1
            elif any(o <= dict(comb).items() for o in opens):
                c["open/independent"] += 1
            elif not sol.solve(assumptions=[S.lit(p, v) for p, v in comb]):
                c["impossible"] += 1
            else:
                c["unresolved"] += 1
        print(name, label, len(sel), c)
