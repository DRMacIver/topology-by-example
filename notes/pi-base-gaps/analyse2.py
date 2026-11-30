import json, tempfile
from pathlib import Path
from pysat.solvers import Glucose4
from topology_by_example.content import load_staged_spaces, space_row
from topology_by_example.remaining import _load_with_staged_theory, CONTENT_DIR, STAGING_DIR, _cnf
from topology_by_example.frontier import load_sources
from topology_by_example.pibase import Or, negate
r = json.load(open("../results.json"))
pb = load_sources().pibase
var = {p: i + 1 for i, p in enumerate(sorted(pb.properties))}
cls = []
for t in pb.theorem_list():
    for cl in _cnf(Or((negate(t.when), t.then))):
        cls.append([var[q] if v else -var[q] for q, v in cl])
s = Glucose4(bootstrap_with=cls)
print("pi-Base theory satisfiable:", s.solve())
for rec in r["C"]:
    assum = [var[q] if v else -var[q] for q, v in rec["pb_lits"].items()]
    rec["sat"] = s.solve(assumptions=assum)   # True: the forbidden combination is consistent with pi-Base's theorems
    print(rec["id"], "follows(prop)" if rec["follows"] else "-", "SAT-consistent" if rec["sat"] else "SAT-refuted", rec.get("counterexamples"))
# our unknown/independent cells where pi-Base has a value
with tempfile.TemporaryDirectory() as tmp:
    c = _load_with_staged_theory(CONTENT_DIR, STAGING_DIR, Path(tmp))
    staged = set(load_staged_spaces(c))
    X = []
    for sid, sp in c.spaces.items():
        for s_ in sp.pibase_ids:
            if s_ not in pb.spaces: continue
            d = pb.deduce(s_)
            row = space_row(c, sid)
            for pid, p in c.properties.items():
                lit = p.pibase_literal
                if not lit or lit[0] not in pb.properties: continue
                dv = row.derivations.get(pid)
                if dv is not None: continue
                v = d.values.get(lit[0])
                if v is None: continue
                val = sp.values.get(pid)
                X.append({"space": sid, "where": "staged" if sid in staged else "published", "pb_space": s_, "prop": pid, "main": p.main,
                          "ours": val.value if val else "no value", "pb_value": (v if lit[1] else not v)})
    r["X"] = X
    print("X", len(X))
json.dump(r, open("../results.json", "w"), indent=1, ensure_ascii=False)
