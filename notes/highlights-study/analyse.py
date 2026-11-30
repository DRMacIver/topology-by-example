"""Sizing analysis for the highlights study (research note: research.md beside this script).

Run from the repository root:

    uv run python notes/highlights-study/analyse.py            # every property set
    uv run python notes/highlights-study/analyse.py main       # one of them

For each property set (VARIANTS: the recommended one and the alternatives) it

- projects all ZFC unconditional implications of content/, plus the planned theorems in EXTRA,
  onto the properties (SAT, as notes/merged-study/tables.py does), and separately pi-Base's theory
  (the package's enumerator), and compares the two;
- sets aside the open rows (Nyikos's combination, see OPEN), checks that the other consistent rows
  are closed under AND, and computes their base rows (meet-irreducibles plus the top row);
- matches each base row with a space of the existing content (rows derived by the package, ZFC
  only) or of the planned spaces in NEW (rows claimed by research.md, unverified), and lists what
  is still uncovered.

Reads content/ and data/ only. Writes <variant>/{rows.csv,base-rows.csv,clauses.txt}, grid-19.csv
and variants.csv beside this script, scratch JSON under work/highlights/.
"""

from __future__ import annotations

import csv
import json
import subprocess
import sys
from pathlib import Path

from topology_by_example.content import load_content, space_row
from topology_by_example.enumerate import project
from topology_by_example.pibase import And, Atom, Or, PiTheorem

HERE = Path(__file__).parent
WORK = Path("work/highlights")
WORK.mkdir(parents=True, exist_ok=True)

PIB = {"t0": "P1", "t1": "P2", "t2": "P3", "urysohn": "P4", "regular": "P11",
       "completely-regular": "P12", "normal": "P13", "completely-normal": "P14",
       "perfectly-normal": "P15", "first-countable": "P28", "second-countable": "P27",
       "separable": "P26", "lindelof": "P18", "compact": "P16", "countably-compact": "P19",
       "metrizable": "P53", "sequentially-compact": "P20", "sigma-compact": "P17",
       "weakly-locally-compact": "P23"}
SHORT = {"t0": "T0", "t1": "T1", "t2": "T2", "urysohn": "T2½", "regular": "reg",
         "completely-regular": "CR", "normal": "nor", "completely-normal": "CN",
         "perfectly-normal": "PN", "first-countable": "FC", "second-countable": "SC",
         "separable": "sep", "lindelof": "Lin", "compact": "cpt", "countably-compact": "cc",
         "metrizable": "met", "sequentially-compact": "sc", "sigma-compact": "σc",
         "weakly-locally-compact": "WLC"}

# the order of every 19-character row below (the merged study's eleven, then the separation nine)
ALL19 = ["first-countable", "second-countable", "separable", "lindelof", "metrizable", "t2",
         "compact", "sigma-compact", "countably-compact", "sequentially-compact",
         "weakly-locally-compact", "t0", "t1", "urysohn", "regular", "completely-regular", "normal",
         "completely-normal", "perfectly-normal"]

MAIN = ["t2", "regular", "completely-regular", "normal", "first-countable", "second-countable",
        "separable", "lindelof", "compact", "countably-compact", "metrizable"]
NO_CR = [p for p in MAIN if p != "completely-regular"]
VARIANTS = {
    "main": MAIN,                                                     # the brief's eleven
    "no-CR": NO_CR,                                                   # recommended (research.md §5)
    "no-CR-plus-sc": NO_CR + ["sequentially-compact"],                # CR swapped for sc
    "no-CR-plus-WLC": NO_CR + ["weakly-locally-compact"],
    "no-CR-plus-PN": NO_CR + ["perfectly-normal"],
    "plus-PN": MAIN + ["perfectly-normal"],
    "plus-T1": ["t1"] + MAIN,
    "plus-sc": MAIN + ["sequentially-compact"],
    "plus-WLC": MAIN + ["weakly-locally-compact"],
}

# Theorems the study would add (hypotheses, conclusion). Proof in research.md §1.3.
EXTRA = [
    ("first-countable-t2-countably-compact-implies-regular",
     (("first-countable", True), ("t2", True), ("countably-compact", True)), ("regular", True)),
]

# Planned spaces: rows on the 19 main properties (ALL19 order), '?' = not settled in ZFC.
# tier: E existing construction pattern / easy, M medium, H hard, R literature (construction to be
# read), C conditional. Claims of research.md §2; unverified until formalised.
NEW = {
    "left-ray-omega-one": ("1010000011110000110", "E"),        # pi-Base S000217
    "omega-one-plus-one": ("0001011111111111110", "E"),
    "one-point-compactification-discrete-reals": ("0001011111111111110", "E"),
    "niemytzki-plane": ("1010010000011111000", "M"),           # book #82, pi-Base S000067?
    "tychonoff-plank": ("0001011111111111100", "M"),           # book #86
    "deleted-tychonoff-plank": ("0000010000111111000", "M"),   # book #87
    "michael-line": ("1000010000011111110", "M"),
    "omega-one-times-omega-one-plus-one": ("0000010011111111000", "M"),   # pi-Base S000218
    "franklin-rajagopalan-omega-one": ("10100100??1111111?0", "M"),  # Y: cc, sc independent; CN open
    "franklin-rajagopalan-compactification": ("00110111111111111?0", "E"),  # OnePoint FR; CN open
    "franklin-rajagopalan-omega-one-plus-naturals": ("10100100001111111?0", "M"),  # Y + N, §2.3
    "franklin-rajagopalan-plus-point": ("0010010011011100000", "M"),  # separation note §4.3
    "franklin-rajagopalan-times-compactification": ("0010010011111111000", "H"),  # FR x FR+
    "vaughan-space": ("1000010011?1111?000", "R"),             # Vaughan 1979, PAMS 75; CR/WLC disputed (§3.4)
    "jones-niemytzki": ("1010010000011110000", "H"),           # Jones machine on Niemytzki
    "jones-fr-product": ("0010010011011110000", "H"),          # Jones machine on FR x FR+
    "jones-vaughan": ("1000010011011110000", "H"),             # Jones machine on Vaughan's space
}
PREFER = list(NEW)


def nyikos(v: dict[str, str]) -> bool:
    """Nyikos's combination, with the separation it forces: first countable, separable,
    countably compact, not compact, and regular (or Hausdorff when regular is not a column).
    Non-regular, non-Hausdorff rows are not set aside (left-ray-omega-one realises them)."""
    f = lambda p: v.get(p) == "1"  # noqa: E731
    sep_ok = f("regular") if "regular" in v else f("t2")
    return f("first-countable") and f("separable") and f("countably-compact") and \
        v.get("compact") == "0" and sep_ok


def enumerate_pibase(props: list[str], tag: str) -> dict:
    out = WORK / f"pb-{tag}.json"
    if not out.exists():
        subprocess.run(["uv", "run", "python", "-m", "topology_by_example.enumerate", "--properties",
                        ",".join(PIB[p] for p in props), "--format", "json", "-o", str(out)],
                       check=True, capture_output=True)
    return json.loads(out.read_text())


def code(r: int, n: int) -> str:
    return "".join("1" if r >> i & 1 else "0" for i in range(n))


def parse(s: str) -> int:
    return sum(1 << i for i, ch in enumerate(s) if ch == "1")


def dec(s: str, props: list[str]) -> str:
    return " ".join(("" if x == "1" else "¬") + SHORT[p] for p, x in zip(props, s))


def leq(a: int, b: int) -> bool:
    return a & b == a


def base_rows(rows: set[int], n: int) -> list[int]:
    top = (1 << n) - 1
    out = []
    for r in rows:
        m = top
        for s in rows:
            if s != r and leq(r, s):
                m &= s
        if r == top or m != r:
            out.append(r)
    return sorted(out, reverse=True)


def closure(rows) -> set[int]:
    s = set(rows)
    frontier = set(s)
    while frontier:
        new = {a & b for a in frontier for b in s} - s
        s |= new
        frontier = new
    return s


def theory(c):
    atom = lambda l: Atom(l[0], l[1])  # noqa: E731
    impls = [t for t in c.theorems.values() if t.kind == "implication" and t.zfc and t.unconditional]
    th = [PiTheorem(t.id, atom(t.hypotheses[0]) if len(t.hypotheses) == 1
                    else And(tuple(map(atom, t.hypotheses))),
                    Or(()) if t.conclusion is None else atom(t.conclusion), (), "") for t in impls]
    extra = [PiTheorem(tid, And(tuple(map(atom, hyp))), atom(con), (), "") for tid, hyp, con in EXTRA]
    return th, extra


def analyse(tag: str, props: list[str], c, existing: dict[str, str]) -> dict:
    n = len(props)
    idx = [ALL19.index(p) for p in props]
    th, extra = theory(c)
    proj0 = project(th, [Atom(p, True) for p in props])
    proj = project(th + extra, [Atom(p, True) for p in props])
    ours, ours0 = set(proj.consistent), set(proj0.consistent)
    pb = enumerate_pibase(props, tag)
    assert [col["token"] for col in pb["columns"]] == [PIB[p] for p in props]
    theirs = {parse(r["row"]) for r in pb["rows"]}
    pbwit = {parse(r["row"]): r["chosen"] for r in pb["rows"] if r["chosen"]}

    def restrict(s19: str) -> str:
        return "".join(s19[i] for i in idx)

    lib: dict[str, int] = {}
    for sid, r in list(existing.items()) + [(k, v[0]) for k, v in NEW.items()]:
        s = restrict(r)
        if "?" not in s:
            lib[sid] = parse(s)
            assert lib[sid] in ours, (tag, sid, dec(s, props))
    openr = {r for r in ours if nyikos(dict(zip(props, code(r, n))))}
    rest = ours - openr
    assert closure(rest) == rest, "not closed under AND"
    br = base_rows(rest, n)
    chosen = {}
    for b in br:
        exact = [k for k, v in lib.items() if v == b]
        exact.sort(key=lambda k: (k in NEW, PREFER.index(k) if k in NEW else 0, k))
        chosen[b] = exact[0] if exact else None
    covered = closure(v for v in lib.values()) & ours
    existing_only = closure(v for k, v in lib.items() if k not in NEW) & ours
    new_used = sorted({v for v in chosen.values() if v in NEW}, key=PREFER.index)
    res = dict(tag=tag, n=n, consistent=len(ours), consistent_without_extra=len(ours0),
               pibase=len(theirs), differs_from_pibase=len(ours ^ theirs),
               clauses=len(proj.clauses), open=len(openr), base=len(br),
               base_unwitnessed=sum(1 for b in br if chosen[b] is None),
               witnessed_by_existing=len(existing_only - openr),
               witnessed_with_new=len(covered - openr), pibase_witnessed=len(pbwit),
               new_spaces=" ".join(f"{k}[{NEW[k][1]}]" for k in new_used))
    d = HERE / tag
    d.mkdir(exist_ok=True)
    hdr = "row (" + " ".join(SHORT[p] for p in props) + ")"
    with open(d / "rows.csv", "w", newline="") as fh:
        w = csv.writer(fh)
        w.writerow([hdr, "values", "result", "witness (canonical sum of base spaces)", "pi-Base witness"])
        for r in sorted(ours, reverse=True):
            s = code(r, n)
            if r in openr:
                w.writerow([s, dec(s, props), "open (Nyikos)", "", pbwit.get(r, "")])
                continue
            above = [b for b in br if leq(r, b) and b != (1 << n) - 1]
            ok = all(chosen[b] for b in above)
            wit = "one-point-space" if r == (1 << n) - 1 else " + ".join(chosen[b] or "?" for b in above)
            w.writerow([s, dec(s, props), "witness" if ok else "UNWITNESSED", wit, pbwit.get(r, "")])
    with open(d / "base-rows.csv", "w", newline="") as fh:
        w = csv.writer(fh)
        w.writerow([hdr, "values", "space", "tier", "other spaces with this row"])
        for b in br:
            others = [k for k, v in lib.items() if v == b and k != chosen[b]]
            w.writerow([code(b, n), dec(code(b, n), props), chosen[b] or "NONE",
                        NEW[chosen[b]][1] if chosen[b] in NEW else ("existing" if chosen[b] else ""),
                        " ".join(others)])
    with open(d / "clauses.txt", "w") as fh:
        fh.write("# irredundant clauses of content's projection (with EXTRA)\n")
        for cl in sorted(proj.clauses, key=lambda c_: (len(c_.literals), str(c_.literals))):
            fh.write("forbid " + ", ".join(("" if v else "~") + props[i] for i, v in cl.literals)
                     + "   [" + ", ".join(cl.theorems) + "]\n")
        fh.write("\n# pi-Base clauses\n")
        for cl in pb["clauses"]:
            fh.write(cl["text"] + "   [" + ", ".join(cl["theorems"]) + "]\n")
        for title, rows in (("content (with EXTRA) but not pi-Base", ours - theirs),
                            ("pi-Base but not content (with EXTRA)", theirs - ours),
                            ("content without EXTRA but not with it", ours0 - ours)):
            fh.write(f"\n# rows consistent for {title}\n")
            for r in sorted(rows, reverse=True):
                fh.write(code(r, n) + "  " + dec(code(r, n), props) + "\n")
    return res


def main() -> None:
    c = load_content()
    existing = {}
    for sid in c.spaces:
        row = space_row(c, sid)
        existing[sid] = "".join("?" if row.get(p) is None else "1" if row.get(p) else "0" for p in ALL19)
    with open(HERE / "grid-19.csv", "w", newline="") as fh:
        w = csv.writer(fh)
        w.writerow(["space", "row (" + " ".join(SHORT[p] for p in ALL19) + ")", "source"])
        for sid, r in sorted(existing.items()):
            w.writerow([sid, r, "content (ZFC derivation)"])
        for sid, (r, tier) in NEW.items():
            w.writerow([sid, r, f"planned, tier {tier} (research.md claims)"])
    tags = sys.argv[1:] or list(VARIANTS)
    results = [analyse(t, VARIANTS[t], c, existing) for t in tags]
    if not sys.argv[1:]:
        with open(HERE / "variants.csv", "w", newline="") as fh:
            w = csv.DictWriter(fh, fieldnames=list(results[0]))
            w.writeheader()
            w.writerows(results)
    for r in results:
        print(r)


if __name__ == "__main__":
    main()
