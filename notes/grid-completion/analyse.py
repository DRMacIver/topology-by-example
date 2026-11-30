# /// script
# requires-python = ">=3.11"
# ///
"""Sizing aid for the grid-completion plan (notes/grid-completion/plan.md).

One-off analysis script (not tooling, not tested). Run from the repository root:

    uv run python notes/grid-completion/analyse.py

Writes, beside this file:
  cells-pibase.csv   per pi-Base space: first-pass cells known to pi-Base (asserted / deduced /
                     unknown), and two proxies for how many cells need a direct proof
  cells-book.csv     per book example: first-pass cells the book's charts settle
and prints the summary counts quoted in the plan. The space list (spaces.csv) is hand-made
(classification by judgement) and is only read here, to aggregate.
"""
from __future__ import annotations

import csv
import random
from collections import Counter, defaultdict
from pathlib import Path

from topology_by_example.content import load_content
from topology_by_example.crosswalk import load_crosswalk
from topology_by_example.merged import merged_view
from topology_by_example.pibase import deduce, load_pibase
from topology_by_example.sources import load_source

HERE = Path(__file__).parent

# First-pass properties: (our id, pi-Base property, book chart id or None). Our ids are those of
# content/ where we have the property, else a proposed id. Unbundled readings throughout.
FIRST_PASS = [
    ("t0", "P000001", "t0"), ("t1", "P000002", "t1"), ("t2", "P000003", "t2"),
    ("urysohn", "P000004", "t2-half"), ("functionally-hausdorff", "P000009", "urysohn"),
    ("semiregular", "P000010", "semiregular"), ("regular", "P000011", "t3"),
    ("completely-regular", "P000012", "t3-half"), ("normal", "P000013", "t4"),
    ("completely-normal", "P000014", "t5"), ("perfectly-normal", "P000015", None),
    ("compact", "P000016", "compact"), ("sigma-compact", "P000017", "sigma-compact"),
    ("lindelof", "P000018", "lindelof"), ("countably-compact", "P000019", "countably-compact"),
    ("sequentially-compact", "P000020", "sequentially-compact"),
    ("limit-point-compact", "P000021", "weakly-countably-compact"),
    ("pseudocompact", "P000022", "pseudocompact"),
    ("weakly-locally-compact", "P000023", "locally-compact"),
    ("locally-relatively-compact", "P000024", "strongly-locally-compact"),
    ("sigma-locally-compact", "P000025", "sigma-locally-compact"),
    ("separable", "P000026", "separable"), ("second-countable", "P000027", "second-countable"),
    ("first-countable", "P000028", "first-countable"),
    ("countable-chain-condition", "P000029", "countable-chain-condition"),
    ("paracompact", "P000030", "paracompact"),
    ("countably-paracompact", "P000032", "countably-paracompact"),
    ("connected", "P000036", "connected"), ("path-connected", "P000037", "path-connected"),
    ("hyperconnected", "P000039", "hyperconnected"), ("ultraconnected", "P000040", "ultraconnected"),
    ("locally-connected", "P000041", "locally-connected"),
    ("locally-path-connected", "P000042", "locally-path-connected"),
    ("totally-path-disconnected", "P000046", "totally-path-disconnected"),
    ("totally-disconnected", "P000047", "totally-disconnected"),
    ("totally-separated", "P000048", "totally-separated"),
    ("extremally-disconnected", "P000049", "extremally-disconnected"),
    ("zero-dimensional", "P000050", "zero-dimensional"), ("scattered", "P000051", "scattered"),
    ("discrete", "P000052", "discrete"), ("metrizable", "P000053", "metrizable"),
    ("completely-metrizable", "P000055", "topologically-complete"),
    ("second-category", "~P000056", "second-category"),
    ("strongly-connected", "P000060", "strongly-connected"),
]
# Book columns whose print bundles T2 into the property: a 0 settles the unbundled
# property only where the book also marks the space T2.
BOOK_BUNDLES_T2 = {"semiregular", "extremally-disconnected"}


def lit(pid: str) -> tuple[str, bool]:
    return (pid[1:], False) if pid.startswith("~") else (pid, True)


def pb_value(values: dict[str, bool], pid: str) -> bool | None:
    p, pos = lit(pid)
    v = values.get(p)
    return None if v is None else (v if pos else not v)


def basis_size(theorems, row: dict[str, bool], rng: random.Random, tries: int = 4) -> int:
    """Size of the smallest irredundant subset of ``row`` (pi-Base literals) found by greedy
    removal in a few orders, from which ``theorems`` deduce the whole of ``row``."""
    best = len(row)
    keys = sorted(row)
    for t in range(tries):
        order = keys[:] if t == 0 else rng.sample(keys, len(keys))
        kept = dict(row)
        for k in order:
            trial = {p: v for p, v in kept.items() if p != k}
            d = deduce(theorems, trial)
            if d.ok and all(d.values.get(p) == v for p, v in row.items()):
                kept = trial
        best = min(best, len(kept))
    return best


def main() -> None:
    pb = load_pibase("data/sources/pi-base")
    cw = load_crosswalk()
    book = load_source("data/sources/steen-seebach-2e")
    c = load_content()
    rng = random.Random(0)
    fp_props = {lit(pid)[0] for _, pid, _ in FIRST_PASS}
    full = pb.theorem_list()

    def props_of(f):
        from topology_by_example.pibase import formula_properties
        return set(formula_properties(f))

    restricted = [t for t in full if props_of(t.when) | props_of(t.then) <= fp_props]
    print(f"pi-Base theorems: {len(full)}; among first-pass properties only: {len(restricted)}")

    ours_pb = {}
    for s in c.spaces.values():
        p = s.cross_ids.get("pi-base")
        for x in ([p] if isinstance(p, str) else (p or [])):
            ours_pb[x] = s.id

    rows = []
    tot = Counter()
    for uid in sorted(pb.spaces):
        asserted = pb.asserted(uid)
        d = pb.deduce(uid)
        known = {}
        a = de = un = 0
        for _, pid, _ in FIRST_PASS:
            p, _pos = lit(pid)
            v = d.values.get(p)
            if v is None:
                un += 1
            else:
                known[p] = v
                if p in asserted:
                    a += 1
                else:
                    de += 1
        b_full = basis_size(full, known, rng)
        b_restr = basis_size(restricted, known, rng)
        rows.append({
            "pibase": uid, "name": pb.spaces[uid].name, "ours": ours_pb.get(uid, ""),
            "asserted_all": len(asserted), "fp_asserted": a, "fp_deduced": de, "fp_unknown": un,
            "basis_full_theory": b_full, "basis_fp_theory": b_restr,
        })
        tot["asserted"] += a
        tot["deduced"] += de
        tot["unknown"] += un
        tot["basis_full"] += b_full
        tot["basis_fp"] += b_restr
        if uid not in ours_pb:
            tot["new_spaces"] += 1
            tot["new_asserted"] += a
            tot["new_deduced"] += de
            tot["new_unknown"] += un
            tot["new_basis_full"] += b_full
            tot["new_basis_fp"] += b_restr
    with open(HERE / "cells-pibase.csv", "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0]))
        w.writeheader()
        w.writerows(rows)
    n = len(FIRST_PASS)
    print(f"first-pass properties: {n}")
    print(f"pi-Base: {len(rows)} spaces x {n} = {len(rows) * n} cells: {dict(tot)}")

    # Book cells.
    col = {b: ours for ours, _pid, b in FIRST_PASS if b}
    claims = defaultdict(dict)
    for cl in merged_view(book):
        claims[cl.space][cl.property] = cl.status.value
    brows = []
    btot = Counter()
    for sp in book.spaces:
        cs = claims.get(sp.number, {})
        settled = unset = conflict = 0
        for b in col:
            st = cs.get(b, "unknown")
            if b in BOOK_BUNDLES_T2 and st == "lacks" and cs.get("t2") != "has":
                st = "unknown"
            if st in ("has", "lacks", "inapplicable"):
                settled += 1
            elif st == "conflict":
                conflict += 1
            else:
                unset += 1
        m = cw.spaces.get(sp.number)
        brows.append({"book": sp.number, "name": sp.name, "pibase": " ".join(m.pibase) if m else "",
                      "correspondence": m.correspondence if m else "", "settled": settled,
                      "conflict": conflict, "unsettled": unset})
        btot["settled"] += settled
        btot["conflict"] += conflict
        btot["unsettled"] += unset
    with open(HERE / "cells-book.csv", "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(brows[0]))
        w.writeheader()
        w.writerows(brows)
    print(f"book: {len(brows)} examples x {len(col)} chart columns = {len(brows) * len(col)}: {dict(btot)}")

    # Pinned book / pi-Base disagreements on first-pass columns.
    import yaml
    dis = yaml.safe_load(open("data/crosswalks/steen-seebach--pi-base/disagreements.yaml"))
    fp_book = set(col)
    kinds = Counter((e["kind"], e["property"] in fp_book) for e in dis)
    print("pinned disagreements (kind, first-pass?):", dict(kinds))
    print("  first-pass ones:", sorted({(e["example"], e["property"]) for e in dis if e["property"] in fp_book}))

    # Existing spaces on the new columns.
    new_cols = [(o, pid) for o, pid, _ in FIRST_PASS if o not in {p.id for p in c.properties.values() if p.main}]
    ex = Counter()
    for uid, sid in ours_pb.items():
        d = pb.deduce(uid)
        for o, pid in new_cols:
            ex["known" if pb_value(d.values, pid) is not None else "unknown"] += 1
    print(f"new columns: {len(new_cols)} {[o for o, _ in new_cols]}")
    print(f"existing spaces: {len(c.spaces)} x {len(new_cols)} = {len(c.spaces) * len(new_cols)} new cells;"
          f" of the {len(ours_pb)} with a pi-Base id: {dict(ex)}")

    # Aggregate the hand-made space list (spaces-hand.csv) into spaces.csv.
    import json
    import os
    frontier = {}
    fj = os.environ.get("FRONTIER_JSON")
    if fj and Path(fj).exists():
        for s in json.load(open(fj))["spaces_to_import"]:
            frontier[s["pibase"] or s["unit"]] = s["resolves"]
    with open(HERE / "spaces-hand.csv") as f:
        pages = list(csv.DictReader(f))
    seen = Counter(u for p in pages for u in p["pibase"].split())
    missing = sorted(set(pb.spaces) - set(seen))
    dup = sorted(u for u, k in seen.items() if k > 1)
    books = Counter(int(b) for p in pages for b in p["book"].split())
    print(f"pages: {len(pages)}; pi-Base spaces not on a page: {missing}; on two pages: {dup};"
          f" book examples on a page: {len(books)}; not: {sorted(set(range(1, 144)) - set(books))}")
    brow = {r["book"]: r for r in brows}
    out = []
    for p in pages:
        uids = p["pibase"].split()
        sig = set()
        unknown = 0
        for u in uids:
            d = pb.deduce(u)
            vals = tuple(pb_value(d.values, pid) for _, pid, _ in FIRST_PASS)
            sig.add(vals)
            unknown += sum(v is None for v in vals)
        p["pibase_instances"] = len(uids)
        p["pibase_distinct_rows"] = len(sig) if uids else ""
        p["pibase_unknown_cells"] = unknown if uids else ""
        p["book_unsettled_cells"] = sum(int(brow[int(b)]["unsettled"]) for b in p["book"].split()
                                        if int(b) in brow) if p["book"] else ""
        p["frontier"] = max([frontier.get(u, 0) for u in uids] + [0]) or ""
        out.append(p)
    with open(HERE / "spaces.csv", "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(out[0]))
        w.writeheader()
        w.writerows(out)
    new = [p for p in out if p["have"] == "no"]
    print("  by status:", dict(Counter(p["have"] for p in out)))
    print("  to add, by class:", dict(Counter(p["class"] for p in new)))
    print("  to add, by batch and class:", sorted(Counter((p["batch"], p["class"]) for p in new).items()))
    print("  to add, by construction:", dict(Counter(p["construction"].split(":")[0] for p in new)))
    print("  families (several instances):", [(p["page"], p["pibase_distinct_rows"]) for p in out
                                               if int(p["pibase_instances"] or 0) > 1])
    print("  pi-Base instances on new pages:", sum(int(p["pibase_instances"] or 0) for p in new),
          "distinct rows:", sum(int(p["pibase_distinct_rows"] or 0) for p in new))

    sample = ["S000025", "S000026", "S000032", "S000017", "S000009", "S000014", "S000063", "S000113",
              "S000074", "S000038", "S000105", "S000021", "S000125"]
    print("sample (pibase, name, fp_asserted, fp_deduced, fp_unknown, basis_full, basis_fp):")
    for r in rows:
        if r["pibase"] in sample:
            print("  ", r["pibase"], r["name"], r["fp_asserted"], r["fp_deduced"], r["fp_unknown"],
                  r["basis_full_theory"], r["basis_fp_theory"])


if __name__ == "__main__":
    main()
