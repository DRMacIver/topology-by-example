"""Batch-2 planning analysis (one-off, untested; run from the repository root with
`uv run python notes/grid-completion/batch-2/data/rows.py [--no-cand] [--no-opext]`).

Loads the content, adds (synthetically, as planning records that exist only in memory):
  * the open extension operator (book Example 16) with the transfer theorems of research §3.1;
  * the candidate general theorems of research §2 (unless --no-cand);
then adds the batch's rows in waves (base rows with the asserted values chosen below, then the
constructed rows over them), derives every row with the content's own engine and compares each
cell with the sources' prediction. Writes table.md (the 44-column table) and rows.json beside
this file, and prints per row: unsettled cells, disagreements with the prediction, counts.
"""
import dataclasses
import json
import sys
from collections import Counter
from pathlib import Path

from topology_by_example import remaining as R
from topology_by_example.content import Theorem, load_content, space_row
from topology_by_example.frontier import load_sources

HERE = Path("notes/grid-completion/batch-2/data")
argv = sys.argv[1:]
c = load_content(Path("content"))
sources = load_sources()
ths = dict(c.theorems)


def lits(s):
    return tuple((x.lstrip("~"), not x.startswith("~")) for x in s.split())


def rl(x):
    neg = x.startswith("~")
    role, p = x.lstrip("~").split(".")
    return (role, p, not neg)


DROP = [a.split("=", 1)[1] for a in argv if a.startswith("drop=")]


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


# ---- the open extension (book Example 16): new point whose only neighbourhood is the whole space
ops = dict(c.operators)
if "--no-opext" not in argv:
    ops["open-extension"] = dataclasses.replace(c.operators["closed-extension"], id="open-extension",
                                                name="Open extension")
    ALWAYS = ("compact sigma-compact lindelof countably-compact sequentially-compact limit-point-compact "
              "pseudocompact weakly-locally-compact locally-relatively-compact sigma-locally-compact "
              "paracompact countably-paracompact connected path-connected ultraconnected "
              "strongly-connected normal").split()
    for p in ALWAYS:
        transfer(f"ox-{p}", "open-extension", [f"result.{p}"])
    IFF = ("t0 first-countable second-countable separable countable-chain-condition locally-connected "
           "locally-path-connected hyperconnected scattered completely-normal").split()
    for p in IFF:
        transfer(f"ox-iff-{p}", "open-extension", [f"~arg1.{p} result.{p}", f"~result.{p} arg1.{p}"])
    transfer("ox-2cat", "open-extension", ["~arg1.second-category result.second-category",
                                           "~result.second-category arg1.second-category"], ["arg1.nonempty"])
    transfer("ox-ed", "open-extension", ["~arg1.hyperconnected result.extremally-disconnected",
                                         "~result.extremally-disconnected arg1.hyperconnected"])
    NEVER = ("t1 t2 urysohn functionally-hausdorff regular completely-regular perfectly-normal metrizable "
             "completely-metrizable discrete totally-disconnected totally-separated zero-dimensional "
             "totally-path-disconnected").split()
    for p in NEVER:
        transfer(f"ox-not-{p}", "open-extension", [f"~result.{p}"], ["arg1.nonempty"])

# ---- candidate transfer theorems (research §2, parcel T2)
if "--no-tx" not in argv:
    # products with a discrete factor: X x D is the disjoint sum of |D| copies of X
    for p in ("normal completely-normal perfectly-normal semiregular extremally-disconnected paracompact "
              "countably-paracompact").split():
        transfer(f"tx-discrete-factor-{p}", "product",
                 [f"~arg2.discrete ~arg1.{p} result.{p}", f"~arg2.discrete ~result.{p} arg1.{p}"], ["arg2.nonempty"])
        transfer(f"tx-discrete-first-factor-{p}", "product",
                 [f"~arg1.discrete ~arg2.{p} result.{p}", f"~arg1.discrete ~result.{p} arg2.{p}"], ["arg1.nonempty"])
    # products with a nontrivial indiscrete factor: the open sets are the U x I
    for p in ("completely-normal",):
        transfer(f"tx-indiscrete-factor-{p}", "product",
                 [f"~arg2.indiscrete ~arg1.{p} result.{p}", f"~arg2.indiscrete ~result.{p} arg1.{p}"], ["arg2.nonempty"])
    # one-point compactification: countable iff; connected for a connected noncompact space; X embeds in X*
    transfer("tx-opc-countable", "one-point-compactification",
             ["~arg1.countable result.countable", "~result.countable arg1.countable"])
    transfer("tx-opc-connected", "one-point-compactification", ["arg1.compact ~arg1.connected result.connected"])
    transfer("tx-opc-tpd", "one-point-compactification", ["~result.totally-path-disconnected arg1.totally-path-disconnected"])

# ---- candidate general theorems (research §2)
CANDS = {
    "c-t806": ("compact hereditarily-lindelof", "sequentially-compact"),
    "c-t439": ("compact countable", "sequentially-compact"),
    "c-t548": ("hyperconnected completely-normal", "hereditarily-connected"),
    "c-t671": ("almost-discrete ~semiregular", "extremally-disconnected"),
    "c-t557": ("t0 alexandrov second-countable", "countable"),
    "c-t523": ("linearly-orderable path-connected", "locally-path-connected"),
    "c-t522": ("linearly-orderable connected", "locally-connected"),
    "c-t643": ("t1 first-countable almost-discrete", "completely-metrizable"),
}
if "--no-cand" not in argv:
    for tid, (h, k) in CANDS.items():
        implication(tid, h, k)

from topology_by_example.content import SpaceCondition
_sp = dict(c.spaces)
# the Baire space has no recorded nonempty condition: the integrator adds it (research §5)
for _x in ("baire-space", "finite-discrete", "arens-fort-space"):
    _sp[_x] = dataclasses.replace(c.spaces[_x], conditions={**c.spaces[_x].conditions,
                                                            "nonempty": SpaceCondition("nonempty", "lean")})
c = dataclasses.replace(c, theorems=ths, operators=ops, spaces=_sp)
c.property_order = load_content(Path("content")).property_order
idx = R.SourceIndex.build(c, sources)
main = [p for p in c.property_order if c.properties[p].main]
transfer_ids = {t for t, th in ths.items() if th.kind == "transfer"}

# ---- the batch: id -> (π-Base ids, book numbers, construction, asserted values)
# Asserted values: main and secondary literals, the minimal set the research chose (§1.3).
BASE = {
    # elementary topologies on R, N and finite sets
    "compact-complement": (["S000019"], [22], None,
                           "t1 compact hyperconnected second-countable locally-path-connected ~normal ~second-category"),
    "fortissimo-uncountable": (["S000022", "S000155", "S000157"], [25], None,
                               "almost-discrete anticompact lindelof zero-dimensional ~countable-chain-condition ~extremally-disconnected ~countable"),
    "modified-fort": (["S000024"], [27], None,
                      "compact totally-disconnected scattered frechet-urysohn ~first-countable ~countable-chain-condition ~semiregular ~extremally-disconnected"),
    "overlapping-interval": (["S000045"], [53], None,
                             "t0 ~r0 compact hyperconnected second-countable locally-path-connected ~normal ~countable baire"),
    "interlocking-interval": (["S000046"], [54], None,
                              "hyperconnected alexandrov second-countable ~t0 ~countably-compact limit-point-compact ~normal ~second-category"),
    "divisor-topology": (["S000049"], [57], None,
                         "alexandrov ultraconnected second-countable scattered ~hyperconnected ~completely-normal ~semiregular ~paracompact ~locally-relatively-compact"),
    "khalimsky-line": (["S000051"], [], None,
                       "alexandrov second-countable strongly-connected scattered semiregular paracompact locally-relatively-compact ~limit-point-compact"),
    "appert-space": (["S000096"], [98], None,
                     "almost-discrete anticompact countable totally-separated ~extremally-disconnected"),
    "single-ultrafilter": (["S000111"], [114], None,
                           "almost-discrete countable totally-separated extremally-disconnected ~weakly-locally-compact"),
    "free-ultrafilter-topology": (["S000145"], [], None,
                                  "hyperconnected sequentially-discrete countable ~weakly-locally-compact"),
    "pseudocircle": (["S000213"], [], None, "finite alexandrov t0 path-connected ~hyperconnected ~normal ~semiregular"),
    "poset-two-zeros": (["S000152"], [], None,
                        "alexandrov compact hyperconnected scattered second-countable normal ~completely-normal"),
    # lines with several origins
    "line-two-origins": (["S000083"], [], None,
                         "t1 second-countable path-connected locally-path-connected paracompact locally-relatively-compact baire ~pseudocompact ~semiregular"),
    "line-countably-many-origins": (["S000084"], [], None,
                                    "t1 second-countable path-connected locally-path-connected sigma-locally-compact baire ~pseudocompact ~semiregular ~locally-relatively-compact ~countably-paracompact"),
    "line-uncountably-many-origins": (["S000085"], [], None,
                                      "t1 separable first-countable path-connected locally-path-connected locally-compact baire ~pseudocompact ~semiregular ~locally-relatively-compact ~countably-paracompact ~countable-extent"),
    "circle-two-origins": (["S000209"], [], None,
                           "t1 compact second-countable path-connected locally-path-connected baire ~semiregular ~strongly-connected"),
    # fans
    "metric-fan": (["S000202"], [], None, "metrizable countable almost-discrete ~weakly-locally-compact"),
    "sequential-fan": (["S000131"], [], None, "countable almost-discrete totally-separated frechet-urysohn ~first-countable"),
    "arens-space": (["S000156"], [], None,
                    "countable scattered totally-separated paracompact ~frechet-urysohn ~sequentially-discrete"),
    # long rays
    "long-ray": (["S000038"], [45], None,
                 "linearly-orderable first-countable path-connected weakly-locally-compact sequentially-compact ~paracompact ~countable-chain-condition ~perfectly-normal"),
    "open-long-ray": (["S000153"], [], None,
                      "linearly-orderable first-countable path-connected weakly-locally-compact countably-paracompact ~countably-compact ~paracompact ~countable-chain-condition ~perfectly-normal"),
    "long-line": (["S000149"], [], None,
                  "linearly-orderable first-countable path-connected weakly-locally-compact sequentially-compact ~paracompact ~countable-chain-condition ~perfectly-normal"),
    # the three classics
    "niemytzki-plane": (["S000074"], [82], None,
                        "completely-regular functionally-hausdorff separable first-countable path-connected locally-path-connected baire ~normal ~weakly-locally-compact ~countably-paracompact ~pseudocompact"),
    "michael-line": (["S000063"], [71], None,
                     "first-countable paracompact completely-normal zero-dimensional totally-separated baire ~perfectly-normal ~weakly-locally-compact ~scattered ~countable-extent"),
    "deleted-tychonoff-plank": (["S000079"], [87], None,
                                "totally-separated weakly-locally-compact scattered pseudocompact ~countably-paracompact ~countable-chain-condition ~sequential ~sequentially-discrete"),
    # continua in the plane
    "topologists-sine-curve": (["S000113"], [116], None,
                               "completely-metrizable sigma-compact connected ~path-connected ~locally-connected ~weakly-locally-compact ~totally-path-disconnected"),
    "closed-topologists-sine-curve": (["S000114"], [117], None,
                                      "completely-metrizable compact connected ~path-connected ~locally-connected ~totally-path-disconnected"),
    "extended-topologists-sine-curve": (["S000115"], [118], None,
                                        "completely-metrizable compact path-connected ~locally-connected"),
    "infinite-broom": (["S000116"], [119], None,
                       "completely-metrizable sigma-compact connected ~path-connected ~locally-connected ~totally-path-disconnected ~locally-compact"),
    "closed-infinite-broom": (["S000117"], [120], None, "completely-metrizable compact path-connected ~locally-connected"),
    "warsaw-circle": (["S000205"], [], None, "completely-metrizable compact path-connected ~locally-connected"),
    "hawaiian-earring": (["S000201"], [], None, "completely-metrizable compact path-connected locally-path-connected ~finite"),
}
CONS = {
    "either-or": (["S000014"], [17], "sum(excluded-point-uncountable, finite-discrete)", ""),
    "nested-interval": (["S000044"], [52], "product(right-order-reverse-naturals, indiscrete-pair)", ""),
    "deleted-integer": (["S000006"], [7], "product(discrete-naturals, indiscrete-pair)", ""),
    "countable-sum-sierpinski": (["S000047"], [55], "product(discrete-naturals, sierpinski-space)", ""),
    "double-pointed-reals": (["S000054"], [62], "product(real-line, indiscrete-pair)", ""),
    "opc-rationals-square": (["S000031"], [], "product(opc-rationals, opc-rationals)", ""),
    "point-plus-indiscrete-pair": (["S000164"], [], "sum(one-point-space, indiscrete-pair)", ""),
    "two-indiscrete-pairs": (["S000184"], [], "sum(indiscrete-pair, indiscrete-pair)", ""),
    "point-plus-sierpinski": (["S000188"], [], "sum(one-point-space, sierpinski-space)", ""),
    "real-line-plus-point": (["S000198"], [], "sum(real-line, one-point-space)", ""),
    "real-line-times-naturals": (["S000227"], [], "product(real-line, discrete-naturals)", ""),
    "rationals-times-discrete-reals": (["S000182"], [], "product(rationals, discrete-reals)", ""),
    "right-order-reals-times-discrete-reals": (["S000082"], [], "product(right-order-reals, discrete-reals)", ""),
    "opc-arens-fort": (["S000165"], [], "one-point-compactification(arens-fort-space)", ""),
    "sierpinski-square": (["S000144"], [], "product(sierpinski-space, sierpinski-space)", ""),
    "prime-ideal-topology": (["S000048"], [56], "closed-extension(cofinite-naturals)", ""),
    "indiscrete-pair-closed-extension": (["S000203"], [], "closed-extension(indiscrete-pair)", ""),
    "rationals-open-extension": (["S000050"], [], "open-extension(rationals)", ""),
    "indiscrete-pair-open-extension": (["S000204"], [], "open-extension(indiscrete-pair)", ""),
    "michael-line-times-irrationals": (["S000077"], [85], "product(michael-line, baire-space)", ""),
    "closed-long-ray": (["S000039"], [46], "one-point-compactification(long-ray)", ""),
    "opc-metric-fan": (["S000185"], [], "one-point-compactification(metric-fan)", ""),
    "opc-sequential-fan": (["S000097"], [99], "one-point-compactification(sequential-fan)", ""),
}
# direct values on constructed rows, found necessary by a first run (research §1.3)
CONS_DIRECT = {
    "countable-sum-sierpinski": "~limit-point-compact",
    "right-order-reals-times-discrete-reals": "limit-point-compact",
    "opc-rationals-square": "~semiregular",
    "sierpinski-square": "~completely-normal",
    "indiscrete-pair-closed-extension": "hereditarily-connected",
    "opc-arens-fort": "~semiregular ~extremally-disconnected",
    "opc-sequential-fan": "semiregular ~extremally-disconnected",
    "opc-metric-fan": "second-countable semiregular ~extremally-disconnected",
    "closed-long-ray": "linearly-orderable ~first-countable ~path-connected",
    "michael-line-times-irrationals": "~normal second-category countably-paracompact",
    "rationals-open-extension": "semiregular",
    "indiscrete-pair-open-extension": "~semiregular",
}
for k, v in CONS_DIRECT.items():
    if "--bare" not in argv:
        p, b, e, _ = CONS[k]
        CONS[k] = (p, b, e, v)

COND = ["nonempty"]


def target(sid, spec):
    pbs, books, cons, ass = spec
    return R.Target(sid, sid, "new", tuple(pbs), tuple(books), R.parse_expr(cons) if cons else None,
                    dict(lits(ass)))


a1 = R.augment(c, [target(s, v) for s, v in BASE.items()], COND)
a2 = R.augment(a1, [target(s, v) for s, v in CONS.items()], COND)
ALL = {**BASE, **CONS}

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
per = {}
report = {}
for sid, spec in ALL.items():
    row = space_row(a2, sid)
    t = target(sid, spec)
    rep = R.analyse(a2, idx, dataclasses.replace(t, construction=None) if False else t)
    cells = []
    bad = []
    kinds = Counter()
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
        if pr is None:
            cl = rep.cells[p]
            srcs = [f"{x['space']}={x['value']}" for x in cl.pibase or []] + [f"#{x['number']}={x['value']}" for x in cl.book or []]
            bad.append(f"no prediction {p} ({cl.note or 'sources silent'}: {' '.join(srcs)}): ours {d.value}")
        if not d.asserted and d.theorem in CANDS:
            report.setdefault("_cand_uses", []).append((sid, p, d.theorem))
    if row.contradictions:
        bad.append(f"CONTRADICTION {row.contradictions}")
    out.append(f"| {sid} | " + " | ".join(cells) + " |")
    tot.update(kinds)
    asserted_sec = [x for x in spec[3].split() if not c.properties[x.lstrip('~')].main]
    report[sid] = {"pibase": spec[0], "book": spec[1], "construction": spec[2], "asserted": spec[3].split(),
                   "secondary_facts": asserted_sec, "kinds": dict(kinds), "problems": bad}
    print(sid.ljust(40), dict(kinds), "OK" if not bad else bad)

if not argv and __name__ == "__main__":  # only the full configuration writes the outputs
    (HERE / "table.md").write_text("\n".join(out) + "\n")
    (HERE / "rows.json").write_text(json.dumps({"totals": dict(tot), "rows": report}, indent=1, ensure_ascii=False))
print("totals", dict(tot), "rows", len(ALL))
print("candidate uses:", report.get("_cand_uses"))
