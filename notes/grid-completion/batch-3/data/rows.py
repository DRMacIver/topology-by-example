"""Batch-3 planning analysis (one-off, untested; run from the repository root with
`uv run python notes/grid-completion/batch-3/data/rows.py [--no-cand] [drop=<prefix>] [--write]`).

Loads the content and adds, as planning records that exist only in memory:
  * two secondary properties (submetrizable; has a closed discrete subset of size continuum);
  * the candidate theorems of research §2 (unless --no-cand; `drop=<id prefix>` removes some);
then the batch's rows in waves (base rows with the asserted values chosen in research §1.3, then
the constructed rows over them), derives every row with the content's own engine and compares
each cell with the sources' prediction. With --write it writes table.md (the 44-column table) and
rows.json beside this file; it always prints, per row, the cells by kind and any problem
(unsettled cell, disagreement with the sources, cell no source predicts).
"""
import dataclasses
import json
import sys
from collections import Counter
from pathlib import Path

from topology_by_example import remaining as R
from topology_by_example.content import Theorem, load_content, space_row
from topology_by_example.frontier import load_sources

HERE = Path("notes/grid-completion/batch-3/data")
argv = sys.argv[1:]
c = load_content(Path("content"))
sources = load_sources()
ths = dict(c.theorems)
props = dict(c.properties)
DROP = [a.split("=", 1)[1] for a in argv if a.startswith("drop=")]


def lits(s):
    return tuple((x.lstrip("~"), not x.startswith("~")) for x in s.split())


def rl(x):
    neg = x.startswith("~")
    role, p = x.lstrip("~").split(".")
    return (role, p, not neg)


def transfer(tid, op, clauses, conds=()):
    if any(tid.startswith(d) for d in DROP):
        return
    ths[tid] = Theorem(tid, tid, "transfer", (), "lean", "x", None, {}, (), "", Path(tid),
                       operator=op, clauses=tuple(tuple(rl(x) for x in cl.split()) for cl in clauses),
                       conditions=tuple(tuple(x.split(".")) for x in conds))


def implication(tid, hyps, concl):
    if any(tid.startswith(d) for d in DROP):
        return
    ths[tid] = Theorem(tid, tid, "implication", (), "lean", "x", None, {}, (), "", Path(tid),
                       hypotheses=lits(hyps), conclusion=(lits(concl)[0] if concl else None))


# ---- new secondary properties (planning copies of an existing secondary record)
for pid in ("submetrizable", "closed-discrete-continuum"):
    props[pid] = dataclasses.replace(c.properties["countable-extent"], id=pid, name=pid, cross_ids={})

# ---- candidate theorems (research §2)
CANDS = {
    # T1: submetrizable spaces (a coarser metrizable topology) are functionally Hausdorff (π-Base T410 chain)
    "c-submetrizable-fh": ("submetrizable", "functionally-hausdorff"),
    # T2: Jones's lemma as implications through the new secondary property (π-Base T836, T838)
    "c-jones-normal": ("separable closed-discrete-continuum", "~normal"),
    "c-jones-cpa": ("separable closed-discrete-continuum", "~countably-paracompact"),
    "c-cdc-extent": ("closed-discrete-continuum", "~countable-extent"),
    # T3: Dowker: perfectly normal spaces are countably paracompact (the single missing implication)
    "c-dowker": ("perfectly-normal", "countably-paracompact"),
    # T3: a countably compact linearly orderable space is sequentially compact (π-Base T488)
    "c-lots-cc-sk": ("linearly-orderable countably-compact", "sequentially-compact"),
}
if "--no-cand" not in argv:
    for tid, (h, k) in CANDS.items():
        implication(tid, h, k)
# candidate transfer theorems (research §2, parcel T2): products
TX = ["tx-product-lindelof-compact", "tx-product-lindelof-factors", "tx-product-ed-factors"]
if "--no-tx" not in argv:
    transfer("tx-product-lindelof-compact", "product",
             ["~arg1.lindelof ~arg2.compact result.lindelof", "~arg1.compact ~arg2.lindelof result.lindelof"])
    transfer("tx-product-lindelof-factors", "product",
             ["~result.lindelof arg1.lindelof", "~result.lindelof arg2.lindelof"], ["arg1.nonempty", "arg2.nonempty"])
    transfer("tx-product-ed-factors", "product",
             ["~result.extremally-disconnected arg1.extremally-disconnected",
              "~result.extremally-disconnected arg2.extremally-disconnected"], ["arg1.nonempty", "arg2.nonempty"])

c = dataclasses.replace(c, theorems=ths, properties=props)
c.property_order = load_content(Path("content")).property_order
idx = R.SourceIndex.build(c, sources)
main = [p for p in c.property_order if c.properties[p].main]
transfer_ids = {t for t, th in ths.items() if th.kind == "transfer"}

# ---- the batch: id -> (π-Base ids, book numbers, construction, asserted values)
# Asserted: main and secondary literals, the set research §1.3 chose (edited from `remaining`'s greedy).
BASE = {
    # P-planks
    "deleted-dieudonne-plank": (["S000087"], [89], None,
                                "zero-dimensional scattered ~weakly-locally-compact ~countable-chain-condition ~sequential ~sequentially-discrete ~normal ~countably-paracompact ~pseudocompact"),
    "thomas-plank": (["S000091"], [93], None,
                     "totally-separated weakly-locally-compact scattered frechet-urysohn ~first-countable ~countable-chain-condition ~normal ~countably-paracompact ~pseudocompact"),
    "alexandroff-plank": (["S000081"], [88], None,
                          "functionally-hausdorff semiregular second-category ~regular ~lindelof ~countably-compact ~connected ~locally-connected ~totally-path-disconnected ~countable-chain-condition ~first-countable ~countably-paracompact pseudocompact"),
    # refinements of the real line
    "countable-complement-extension": (["S000055"], [63], None,
                                       "submetrizable lindelof connected locally-connected anticompact countable-chain-condition ~separable ~semiregular ~pseudocompact baire"),
    "indiscrete-rational-extension": (["S000058"], [66], None,
                                      "submetrizable second-countable connected totally-path-disconnected ~second-category ~sigma-compact ~locally-connected ~semiregular ~pseudocompact"),
    "indiscrete-irrational-extension": (["S000059"], [67], None,
                                        "submetrizable second-countable connected totally-path-disconnected baire ~sigma-compact ~locally-connected ~semiregular ~pseudocompact"),
    "pointed-rational-extension": (["S000060"], [68], None,
                                   "submetrizable closed-discrete-continuum first-countable separable connected totally-path-disconnected ~second-category ~locally-connected ~semiregular ~pseudocompact"),
    "pointed-irrational-extension": (["S000061"], [69], None,
                                     "submetrizable second-countable connected totally-path-disconnected baire ~sigma-compact ~locally-connected ~semiregular ~pseudocompact"),
    "discrete-rational-extension": (["S000062"], [70], None,
                                    "completely-metrizable zero-dimensional second-countable ~sigma-compact"),
    "deleted-sequence-of-intervals": (["S000206"], [], None,
                                      "submetrizable second-countable connected baire sigma-compact semiregular ~path-connected ~locally-connected ~countably-paracompact ~pseudocompact ~totally-path-disconnected"),
    "reals-cocountable-point": (["S000140"], [], None,
                                "t1 ~t2 strongly-connected separable sigma-compact locally-connected baire ~path-connected ~hyperconnected ~totally-path-disconnected ~semiregular ~weakly-locally-compact ~sequential ~countably-paracompact"),
    # doubled points
    "telophase": (["S000065"], [73], None,
                  "t1 compact second-countable path-connected locally-path-connected baire ~semiregular ~strongly-connected"),
    "modified-telophase": (["S000192"], [], None,
                           "t1 compact second-countable connected baire ~path-connected ~locally-connected ~semiregular ~strongly-connected ~totally-path-disconnected"),
    "omega-one-plus-one-doubled-endpoint": (["S000037"], [], None,
                                            "compact totally-disconnected scattered sequentially-compact ~sequential ~countable-chain-condition ~semiregular ~extremally-disconnected"),
    "everywhere-doubled-line": (["S000086"], [], None,
                                "t1 separable first-countable path-connected locally-path-connected locally-compact baire closed-discrete-continuum ~pseudocompact ~semiregular ~locally-relatively-compact"),
    "double-origin-plane": (["S000066"], [74], None,
                            "t2 second-countable path-connected locally-path-connected sigma-compact baire semiregular ~urysohn ~pseudocompact"),
    # topologies on the plane with special neighbourhoods
    "deleted-diameter": (["S000068"], [76], None,
                         "submetrizable closed-discrete-continuum separable first-countable path-connected locally-path-connected baire ~semiregular ~pseudocompact"),
    "deleted-radius": (["S000069"], [77], None,
                       "submetrizable hereditarily-lindelof separable first-countable path-connected locally-path-connected baire ~second-countable ~sigma-compact ~semiregular ~pseudocompact"),
    "half-disc": (["S000070"], [78], None,
                  "submetrizable closed-discrete-continuum separable first-countable path-connected locally-path-connected baire ~semiregular ~pseudocompact"),
    "rational-tangent-disc": (["S000075"], [83], None,
                              "completely-metrizable sigma-compact path-connected locally-path-connected ~weakly-locally-compact"),
    "butterfly-space": (["S000143"], [], None,
                        "perfectly-normal functionally-hausdorff separable first-countable sigma-compact path-connected locally-path-connected baire ~metrizable ~weakly-locally-compact"),
    "radial-plane": (["S000175"], [], None,
                     "submetrizable closed-discrete-continuum separable path-connected locally-path-connected baire ~frechet-urysohn ~semiregular ~pseudocompact"),
    "rational-extension-plane": (["S000064"], [72], None,
                                 "submetrizable closed-discrete-continuum separable first-countable scattered ~totally-separated ~semiregular ~pseudocompact"),
    # Arens squares and other countable non-regular Hausdorff spaces
    "irregular-lattice": (["S000071"], [79], None,
                          "totally-separated second-countable scattered countable ~semiregular ~pseudocompact"),
    "arens-square": (["S000072"], [80], None,
                     "t2 ~urysohn totally-disconnected second-countable countable semiregular ~second-category ~pseudocompact"),
    "simplified-arens-square": (["S000073"], [81], None,
                                "t2 ~urysohn second-countable path-connected locally-path-connected sigma-compact semiregular second-category ~pseudocompact"),
    "scott-arens-square": (["S000080"], [], None,
                           "urysohn ~functionally-hausdorff totally-disconnected second-countable countable semiregular ~second-category ~pseudocompact"),
    "minimal-hausdorff": (["S000098"], [100], None,
                          "t2 ~urysohn second-countable countable scattered ~connected second-category semiregular pseudocompact"),
    # hedgehogs and wedges
    "post-office-metric": (["S000133"], [139], None,
                           "completely-metrizable zero-dimensional almost-discrete ~countable-extent ~weakly-locally-compact"),
    "radial-metric": (["S000134"], [140], None,
                      "completely-metrizable path-connected locally-path-connected ~countable-extent ~weakly-locally-compact"),
    "radial-interval": (["S000135"], [141], None,
                        "functionally-hausdorff perfectly-normal paracompact path-connected locally-path-connected baire ~first-countable ~countable-extent"),
    "wheel-without-hub": (["S000129"], [132], None,
                          "completely-metrizable path-connected locally-path-connected ~countable-extent ~weakly-locally-compact"),
    "countable-bouquet-of-circles": (["S000139"], [], None,
                                     "functionally-hausdorff perfectly-normal paracompact path-connected locally-path-connected sigma-compact separable baire ~first-countable ~pseudocompact"),
    # plane and space continua
    "nested-rectangles": (["S000112"], [115], None,
                          "completely-metrizable sigma-compact weakly-locally-compact ~compact ~connected ~locally-connected ~totally-path-disconnected"),
    "nested-angles": (["S000119"], [122], None,
                      "completely-metrizable sigma-compact connected ~locally-compact ~locally-connected ~path-connected ~totally-path-disconnected"),
    "infinite-cage": (["S000120"], [123], None,
                      "completely-metrizable sigma-compact connected ~locally-compact ~locally-connected ~path-connected ~totally-path-disconnected"),
    "wheel-detached-spokes": (["S000228"], [], None,
                              "metrizable sigma-compact connected ~locally-connected ~path-connected ~second-category ~totally-path-disconnected"),
    "knaster-kuratowski-fan": (["S000125"], [128], None,
                               "metrizable second-countable connected totally-path-disconnected baire ~completely-metrizable ~locally-connected ~sigma-compact"),
    "punctured-knaster-kuratowski-fan": (["S000126"], [129], None,
                                         "metrizable second-countable totally-disconnected baire ~totally-separated ~completely-metrizable ~sigma-compact"),
    # manifolds and long spaces
    "real-projective-plane": (["S000168"], [], None,
                              "completely-metrizable compact path-connected locally-path-connected ~finite"),
    "altered-long-ray": (["S000040"], [47], None,
                         "functionally-hausdorff sequentially-compact connected second-category ~regular ~semiregular ~path-connected ~countable-chain-condition ~locally-connected ~totally-path-disconnected"),
    # compact non-metrizable squares and two-line spaces
    "alexandroff-square": (["S000099"], [101], None,
                           "compact t2 path-connected sequentially-compact ~countable-chain-condition ~locally-connected ~completely-normal ~first-countable"),
    "concentric-circles": (["S000095"], [97], None,
                           "compact t2 first-countable completely-normal ~connected ~locally-connected ~countable-chain-condition ~totally-path-disconnected"),
    "strong-parallel-line": (["S000094"], [96], None,
                             "totally-separated lindelof first-countable separable pseudocompact ~second-countable ~sigma-compact ~semiregular ~scattered baire"),
    # orders
    "omega-one-plus-one-plus-reverse-omega": (["S000141"], [], None,
                                             "linearly-orderable compact scattered ~countable-chain-condition ~sequential"),
    "closed-ray-bounded-rationals": (["S000150"], [], None,
                                     "t0 hereditarily-connected compact second-countable baire ~scattered"),
    "closed-ray-omega-one": (["S000220"], [], None,
                             "t0 alexandrov hereditarily-connected compact baire ~separable"),
    "cofinite-left-ray-omega-one": (["S000195"], [], None,
                                    "totally-disconnected ~t2 sequentially-compact separable scattered first-countable weakly-locally-compact ~semiregular ~locally-relatively-compact ~extremally-disconnected"),
    # countable connected Hausdorff spaces
    "golomb-space": (["S000052"], [60], None,
                     "t2 ~urysohn second-countable strongly-connected countable ~second-category ~locally-connected semiregular"),
    "kirch-space": (["S000053"], [61], None,
                    "t2 ~urysohn second-countable strongly-connected countable ~second-category locally-connected ~semiregular"),
    "irrational-slope": (["S000067"], [75], None,
                         "t2 ~urysohn second-countable strongly-connected countable ~second-category ~locally-connected ~semiregular"),
    # ultrafilters and βℕ
    "strong-ultrafilter": (["S000110"], [113], None,
                           "totally-separated extremally-disconnected scattered separable closed-discrete-continuum pseudocompact ~semiregular"),
    "katetov-subspace": (["S000216"], [], None,
                         "totally-separated zero-dimensional extremally-disconnected separable closed-discrete-continuum baire scattered ~weakly-locally-compact ~pseudocompact"),
    # small non-Hausdorff spaces
    "two-limit-lattice": (["S000185"], [], None,
                          "compact ~normal totally-disconnected second-countable scattered semiregular"),
    "fortissimo-sierpinski": (["S000226"], [], None,
                              "~r0 almost-discrete lindelof semiregular paracompact ~sigma-compact ~connected ~locally-connected ~sequential ~limit-point-compact"),
    "integer-broom": (["S000118"], [121], None,
                      "t0 compact ultraconnected countable first-countable completely-normal ~semiregular ~locally-connected ~second-category"),
    "converging-sequence-non-hausdorff": (["S000186"], [], None,
                                          "compact totally-disconnected countable scattered semiregular ~first-countable"),
}
CONS = {
    "dieudonne-plank": (["S000191"], [], "product(fortissimo-uncountable, countable-successor-ordinal)", ""),
    "long-circle": (["S000196"], [], "one-point-compactification(open-long-ray)", ""),
}
# an intermediate row no source lists (integer broom: research §1.1, alternative B)
MID = {} if "--broom-construction" not in argv else {
    "right-order-naturals-times-convergent-sequence": ([], [], "product(right-order-naturals, countable-successor-ordinal)", ""),
}
# direct values on constructed rows, found necessary by a first run (research §1.3)
CONS_DIRECT = {
    "dieudonne-plank": "~completely-normal",
    "long-circle": "completely-normal ~locally-path-connected ~first-countable path-connected locally-connected",
}
for k, v in CONS_DIRECT.items():
    if "--bare" not in argv:
        for d in (CONS, MID):
            if k in d:
                p, b, e, _ = d[k]
                d[k] = (p, b, e, v)

COND = ["nonempty"]


def target(sid, spec):
    pbs, books, cons, ass = spec
    return R.Target(sid, sid, "new", tuple(pbs), tuple(books), R.parse_expr(cons) if cons else None,
                    dict(lits(ass)))


a1 = R.augment(c, [target(s, v) for s, v in {**BASE, **MID}.items()], COND)
a2 = R.augment(a1, [target(s, v) for s, v in CONS.items()], COND)
ALL = {**BASE, **MID, **CONS}

AB = {'t0': 'T₀', 't1': 'T₁', 't2': 'T₂', 'urysohn': 'T₂½', 'functionally-hausdorff': 'FH', 'regular': 'Reg',
      'semiregular': 'SR', 'completely-regular': 'CR', 'normal': 'Nor', 'completely-normal': 'CN',
      'perfectly-normal': 'PN', 'first-countable': '1C', 'second-countable': '2C', 'separable': 'Sep',
      'countable-chain-condition': 'ccc', 'lindelof': 'Lin', 'paracompact': 'Pa', 'countably-paracompact': 'CPa',
      'metrizable': 'Met', 'completely-metrizable': 'CM', 'second-category': '2Ca', 'compact': 'K',
      'sigma-compact': 'σK', 'countably-compact': 'CC', 'sequentially-compact': 'SK', 'limit-point-compact': 'LPC',
      'pseudocompact': 'PsK', 'weakly-locally-compact': 'WLC', 'locally-relatively-compact': 'LRC',
      'sigma-locally-compact': 'σLC', 'connected': 'Con', 'path-connected': 'PC', 'locally-connected': 'LC',
      'locally-path-connected': 'LPC₁', 'hyperconnected': 'HC', 'ultraconnected': 'UC',
      'strongly-connected': 'SC', 'totally-disconnected': 'TD', 'totally-separated': 'TS',
      'zero-dimensional': 'ZD', 'totally-path-disconnected': 'TPD', 'scattered': 'Sc',
      'extremally-disconnected': 'ED', 'discrete': 'Dis'}

out = ["| row | " + " | ".join(AB[p] for p in main) + " |", "|---|" + "---|" * len(main)]
tot = Counter()
report = {}
cand_uses = []
for sid, spec in ALL.items():
    row = space_row(a2, sid)
    t = target(sid, spec)
    rep = R.analyse(a2, idx, t)
    cells, bad, kinds = [], [], Counter()
    for p in main:
        d = row.derivations.get(p)
        pr = rep.cells[p].prediction
        if d is None:
            cells.append("?")
            bad.append(f"UNSETTLED {p} (pred {pr})")
            kinds["?"] += 1
            continue
        k = "a" if d.asserted else ("x" if d.theorem in transfer_ids else ("c" if d.theorem in CANDS else ""))
        kinds[k or "d"] += 1
        cells.append(("+" if d.value else "−") + k)
        if pr is not None and d.value != pr:
            bad.append(f"DISAGREE {p}: ours {d.value}, sources {pr}")
        if pr is None and (spec[0] or spec[1]):
            cl = rep.cells[p]
            srcs = [f"{x['space']}={x['value']}" for x in cl.pibase or []] + [f"#{x['number']}={x['value']}" for x in cl.book or []]
            bad.append(f"no prediction {p} ({cl.note or 'sources silent'}: {' '.join(srcs)}): ours {d.value}")
        if not d.asserted and d.theorem in CANDS:
            cand_uses.append((sid, p, d.theorem))
    if row.contradictions:
        bad.append(f"CONTRADICTION {row.contradictions}")
    out.append(f"| {sid} | " + " | ".join(cells) + " |")
    tot.update(kinds)
    asserted = spec[3].split()
    report[sid] = {"pibase": spec[0], "book": spec[1], "construction": spec[2], "asserted": asserted,
                   "asserted_main": [x for x in asserted if c.properties[x.lstrip('~')].main],
                   "secondary_facts": [x for x in asserted if not c.properties[x.lstrip('~')].main],
                   "kinds": dict(kinds), "problems": bad}
    print(sid.ljust(46), dict(kinds), "OK" if not bad else bad)

if "--write" in argv:
    (HERE / "table.md").write_text("\n".join(out) + "\n")
    (HERE / "rows.json").write_text(json.dumps({"totals": dict(tot), "rows": report, "candidate_uses": cand_uses},
                                               indent=1, ensure_ascii=False))
print("totals", dict(tot), "rows", len(ALL))
print("candidate uses:", Counter(x[2] for x in cand_uses), cand_uses)
