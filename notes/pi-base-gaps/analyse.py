"""Run inside the snapshot: uv run python ../analyse.py  -> ../results.json"""
import json, tempfile, sys, yaml, collections
from pathlib import Path
from topology_by_example.content import (load_staged_spaces, space_row, STATUS_RANK, pibase_literal)
from topology_by_example.remaining import _load_with_staged_theory, CONTENT_DIR, STAGING_DIR
from topology_by_example.staging import staged_theory
from topology_by_example.frontier import load_sources
from topology_by_example.pibase import deduce

with tempfile.TemporaryDirectory() as tmp:
    c = _load_with_staged_theory(CONTENT_DIR, STAGING_DIR, Path(tmp))
    pb = load_sources().pibase
    content_ids = {p.parent.name for p in Path("content/spaces").glob("*/index.md")} | \
                  {p.stem for p in Path("content/spaces").glob("*.md")}
    staged = load_staged_spaces(c)
    staged = set(staged)
    th = staged_theory(STAGING_DIR, CONTENT_DIR)
    staged_theorems = th.theorems
    theorems = pb.theorem_list()
    R = {"published": [], "staged": []}
    # --- spaces
    rows = []
    for sid, sp in c.spaces.items():
        where = "staged" if sid in staged else "published"
        rows.append((sid, sp, where))
    out = {"counts": {"published": sum(1 for r in rows if r[2]=="published"), "staged": sum(1 for r in rows if r[2]=="staged")}}
    # property info
    props = {}
    for pid, p in c.properties.items():
        lit = p.pibase_literal
        props[pid] = {"name": p.name, "main": p.main, "pb": lit[0] if lit else None, "pb_neg": (lit and not lit[1]) or False,
                      "pb_name": pb.properties[lit[0]].name if lit and lit[0] in pb.properties else None}
    out["properties"] = props
    A, B, D, tolist = [], [], [], []
    for sid, sp, _w in rows:
        where = "staged" if sid in staged else "published"
        ids = [s for s in sp.pibase_ids if s in pb.spaces]
        if not ids:
            D.append({"space": sid, "name": sp.name, "where": where, "construction": (sp.operator and f"{sp.operator}({', '.join(sp.args)})"),
                      "family": sp.family, "pibase_declared": list(sp.pibase_ids), "book": list(sp.book_numbers)})
            continue
        row = space_row(c, sid)
        for s in ids:
            d = pb.deduce(s)
            asserted = pb.asserted(s)
            missing = {}  # pb prop -> pb-value we expect
            for pid, info in props.items():
                if info["pb"] is None or info["pb"] not in pb.properties: continue
                dv = row.derivations.get(pid)
                v = c.spaces[sid].values.get(pid)
                if dv is None or STATUS_RANK.get(dv.status, -1) < STATUS_RANK["lean"]: continue
                ours = bool(dv.value)
                pbv_expected = ours != info["pb_neg"]
                got = d.values.get(info["pb"])
                rec = {"space": sid, "pb_space": s, "pb_space_name": pb.spaces[s].name, "prop": pid, "main": info["main"],
                       "pb_prop": info["pb"], "pb_prop_name": info["pb_name"], "ours": ours, "status": dv.status}
                if got is None:
                    rec["pb_expected"] = pbv_expected
                    rec["where"] = where
                    A.append(rec); missing[info["pb"]] = pbv_expected
                elif got != pbv_expected:
                    rec["pb_value"] = (not got) if info["pb_neg"] else got
                    rec["pb_asserted"] = info["pb"] in asserted
                    rec["where"] = where
                    B.append(rec)
            # greedy traits to add
            if missing and d.ok:
                chosen = {}
                remaining = set(missing)
                while remaining:
                    best, bestn = None, 0
                    for q in sorted(remaining):
                        dd = deduce(theorems, {**asserted, **chosen, q: missing[q]})
                        if not dd.ok: continue
                        n = sum(1 for r in remaining if dd.values.get(r) == missing[r])
                        if n > bestn: best, bestn = q, n
                    if best is None:
                        best = sorted(remaining)[0]; chosen[best] = missing[best]; remaining.discard(best)
                        continue
                    chosen[best] = missing[best]
                    dd = deduce(theorems, {**asserted, **chosen})
                    remaining = {r for r in remaining if r not in chosen and dd.values.get(r) != missing[r]}
                # prune
                for q in list(chosen):
                    rest = {k: v for k, v in chosen.items() if k != q}
                    dd = deduce(theorems, {**asserted, **rest})
                    if dd.ok and all(dd.values.get(m) == missing[m] for m in missing):
                        chosen = rest
                dd = deduce(theorems, {**asserted, **chosen})
                tolist.append({"space": sid, "pb_space": s, "pb_space_name": pb.spaces[s].name, "where": where,
                               "missing": len(missing), "add": [[q, pb.properties[q].name, v] for q, v in chosen.items()],
                               "ok": dd.ok and all(dd.values.get(m) == missing[m] for m in missing)})
            elif missing:
                tolist.append({"space": sid, "pb_space": s, "where": where, "missing": len(missing), "add": None, "ok": False, "note": "pi-Base values contradictory"})
    out.update(A=A, B=B, D=D, traits_to_add=tolist)
    # --- C
    pb_vals = {s: pb.deduce(s) for s in pb.spaces}
    C = []
    tot = 0
    skipped = collections.Counter()
    for t in c.theorems.values():
        if t.kind != "implication": continue
        tot += 1
        where = "staged" if t.id in staged_theorems else "published"
        if t.cross_ids.get("pi-base"):
            skipped["has pi-base cross-id"] += 1; continue
        forb = t.forbidden()
        lits = {}
        ok = True
        for p, v in forb:
            lit = c.properties[p].pibase_literal if p in c.properties else None
            if lit is None: ok = False; break
            lits[lit[0]] = v if lit[1] else (not v)
        if not ok:
            skipped["property without pi-base id"] += 1; continue
        proof = pb.refute(lits)
        rec = {"id": t.id, "where": where, "axioms": list(t.axioms), "conditions": [list(x) for x in t.conditions],
               "hyp": [[p, v] for p, v in t.hypotheses], "concl": list(t.conclusion) if t.conclusion else None,
               "pb_lits": lits,
               "pb_statement": " & ".join(("" if v else "~") + pb.properties[q].name for q, v in lits.items() if (q, v) in [(k, lits[k]) for k in lits]),
               "follows": proof is not None}
        if proof is not None:
            rec["pb_theorems"] = list(proof.theorems)
        else:
            rec["counterexamples"] = [s for s, d in pb_vals.items() if d.ok and all(d.values.get(q) == v for q, v in lits.items())]
        C.append(rec)
    out["C"] = C; out["C_total"] = tot; out["C_skipped"] = dict(skipped)
    # --- E
    out["E"] = [{"id": p, **i} for p, i in props.items() if i["pb"] is None or i["pb"] not in pb.properties]
    json.dump(out, open("../results.json", "w"), indent=1, ensure_ascii=False, default=str)
    print({k: (len(v) if hasattr(v, "__len__") else v) for k, v in out.items()})
