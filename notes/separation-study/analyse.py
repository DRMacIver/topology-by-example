"""Reproduce the counts in research.md (separation-axiom study).

Run from the repository root:

    uv run python notes/separation-study/analyse.py

It calls the package's enumerator (pi-Base's theory projected onto the properties), applies the
one theorem pi-Base lacks (countably compact + perfectly normal => first countable, with no T1
hypothesis), and writes the CSV files beside this script. Scratch JSON goes to work/separation-study/.
Nothing here is verified: the witness rows below are the research note's claims, flagged there.
"""

from __future__ import annotations

import csv
import json
import subprocess
from collections import Counter
from pathlib import Path

HERE = Path(__file__).parent
WORK = Path("work/separation-study")
WORK.mkdir(parents=True, exist_ok=True)

ELEVEN = "P28,P27,P26,P18,P53,P3,P16,P17,P19,P20,P23".split(",")
SEP9 = "P1,P2,P3,P4,P11,P12,P13,P14,P15".split(",")
MERGED = ELEVEN + "P1,P2,P4,P11,P12,P13,P14,P15".split(",")
NAME = dict(P28="FC", P27="SC", P26="sep", P18="Lin", P53="met", P3="T2", P16="cpt", P17="σc",
            P19="cc", P20="sc", P23="WLC", P1="T0", P2="T1", P4="T2½", P11="reg", P12="CR",
            P13="nor", P14="CN", P15="PN")


def enumerate_rows(cols: list[str], tag: str) -> dict:
    out = WORK / f"{tag}.json"
    subprocess.run(["uv", "run", "python", "-m", "topology_by_example.enumerate", "--properties",
                    ",".join(cols), "--format", "json", "-o", str(out)], check=True, capture_output=True)
    return json.loads(out.read_text())


def AND(a: str, b: str) -> str:
    return "".join("1" if x == "1" and y == "1" else "0" for x, y in zip(a, b))


def leq(a: str, b: str) -> bool:
    return all(x <= y for x, y in zip(a, b))


def base_rows(rows: set[str]) -> list[str]:
    """Meet-irreducible rows plus the top row (rows not the AND of the rows strictly above)."""
    out = []
    for r in rows:
        above = [s for s in rows if s != r and leq(r, s)]
        m = None
        for s in above:
            m = s if m is None else AND(m, s)
        if m != r:
            out.append(r)
    return sorted(out)


def closure(rows) -> set[str]:
    s = set(rows)
    while True:
        new = {AND(a, b) for a in s for b in s} - s
        if not new:
            return s
        s |= new


def dec(r: str, cols: list[str]) -> str:
    return " ".join(("" if x == "1" else "¬") + NAME[c] for c, x in zip(cols, r))


# Rows (merged order: FC SC sep Lin met T2 cpt σc cc sc WLC | T0 T1 T2½ reg CR nor CN PN) of spaces
# with ZFC values. Existing spaces' eleven-property rows are from `content grid` and
# notes/merged-study/plan.md; the separation values are this note's (see research.md section 3).
ZFC_WITNESSES = {
    # the 23 spaces of the merged study (FR and FR^N omitted: first countability independent)
    "one-point-space": "11111111111" + "11111111",
    "sierpinski-space": "11110011111" + "10000110",
    "discrete-reals": "10001100001" + "11111111",
    "k-topology": "11110101000" + "11100000",
    "sorgenfrey-line": "10110100000" + "11111111",
    "sorgenfrey-plane": "10100100000" + "11111000",
    "lexicographic-square": "10010111111" + "11111110",
    "arens-fort-space": "00110101000" + "11111111",
    "discrete-naturals": "11111101001" + "11111111",
    "rationals": "11111101000" + "11111111",
    "stone-cech-naturals": "00110111101" + "11111100",
    "omega-one": "10000100111" + "11111110",
    "omega-one-power": "10000100110" + "11111100",  # normal: literature, Lean hard
    "baire-space": "11111100000" + "11111111",
    "double-arrow": "10110111111" + "11111111",
    "rational-sequence-topology": "10100100001" + "11111000",
    "rational-sequence-compactification": "00110111111" + "11111100",
    "omega-one-open-extension": "10100000111" + "10000000",
    "omega-one-power-open-extension": "10100000110" + "10000000",
    "franklin-rajagopalan-plus-compactification": "00100100111" + "11111100",  # FR normal [own]
    "franklin-rajagopalan-power-plus-compactification": "00100100110" + "11111000",  # FR^N normality UNKNOWN; non-normal row assumed
    # new spaces proposed for the separation study
    "cofinite-naturals": "11110011111" + "11000000",
    "indiscrete-pair": "11110011111" + "00011111",
    "non-urysohn-countable-space": "11110101000" + "11000000",
    "mysior-space": "00000100000" + "11110000",
    # further ZFC spaces used only for the merged analysis
    "finite-diamond-poset": "11110011111" + "10000100",
    "double-arrow-square": "10110111111" + "11111100",
    "fr-one-point-on-integers": "00100100110" + "11100000",  # [own] T2½, not regular
    "fr-two-points-on-integers": "00100100110" + "11000000",  # [own] T2, not T2½
    "omega-one-plus-one": "00010111111" + "11111110",
    "tychonoff-plank": "00010111111" + "11111100",
    "deleted-tychonoff-plank": "00000100001" + "11111000",
    "omega-one-times-omega-one-plus-one": "00000100111" + "11111000",
}


def merged_classes(r: str, idx: dict[str, int]) -> list[str]:
    f = lambda c: r[idx[c]] == "1"  # noqa: E731
    out = []
    if f("P15") and f("P19") and not f("P16"):
        out.append("O: perfectly normal, countably compact, not compact")
    if f("P15") and f("P18") and not f("P26"):
        out.append("L: Lindelöf perfectly normal non-separable (L-space)"
                   + (" locally compact" if f("P23") else " first countable" if f("P28") else ""))
    if f("P14") and not f("P15") and f("P16") and f("P26"):
        out.append("C5: compact separable hereditarily normal, not perfectly normal")
    if f("P14") and f("P19") and not f("P20"):
        out.append("S: hereditarily normal, countably compact, not sequentially compact")
    if f("P28") and f("P26") and f("P19") and not f("P16"):
        out.append("N: Nyikos (first countable, separable, countably compact, not compact)")
    if f("P13") and f("P28") and f("P26") and not f("P18") and not out:
        out.append("SN: separable, first countable, normal, not Lindelöf")
    return out or ["?: no witness in the library, no family identified"]


def main() -> None:
    # standalone
    d9 = enumerate_rows(SEP9, "sep9")
    rows9 = {r["row"]: r for r in d9["rows"]}
    b9 = base_rows(set(rows9))
    with open(HERE / "standalone-rows.csv", "w", newline="") as fh:
        w = csv.writer(fh)
        w.writerow(["row (T0 T1 T2 T2½ reg CR nor CN PN)", "base", "values", "pi-base witness"])
        for r in sorted(rows9, reverse=True):
            w.writerow([r, "yes" if r in b9 else "", dec(r, SEP9), rows9[r]["chosen"] or ""])
    print("standalone:", len(rows9), "rows,", len(d9["clauses"]), "clauses,", len(b9), "base rows")

    # merged
    dm = enumerate_rows(MERGED, "merged20")
    cols = [c["token"] for c in dm["columns"]]
    assert cols == MERGED
    idx = {c: i for i, c in enumerate(cols)}
    pib = {r["row"] for r in dm["rows"]}
    good = {r for r in pib if not (r[idx["P15"]] == "1" and r[idx["P19"]] == "1" and r[idx["P28"]] == "0")}
    for k, r in ZFC_WITNESSES.items():
        assert r in good, (k, dec(r, cols))
    cov = closure(ZFC_WITNESSES.values()) & good
    unw = sorted(good - cov)
    bm = base_rows(good)
    print("merged: pi-Base", len(pib), "rows; corrected", len(good), "; base rows", len(bm),
          "; ZFC-covered", len(cov), "; unwitnessed", len(unw))
    cnt = Counter()
    with open(HERE / "merged-unwitnessed.csv", "w", newline="") as fh:
        w = csv.writer(fh)
        w.writerow(["row (FC SC sep Lin met T2 cpt σc cc sc WLC T0 T1 T2½ reg CR nor CN PN)",
                    "values", "families"])
        for r in unw:
            cl = merged_classes(r, idx)
            cnt[" + ".join(c.split(":")[0] for c in cl)] += 1
            w.writerow([r, dec(r, cols), " | ".join(cl)])
    for k, n in cnt.most_common():
        print(f"  {n:4d} {k}")
    with open(HERE / "merged-base-rows.csv", "w", newline="") as fh:
        w = csv.writer(fh)
        w.writerow(["row", "values", "ZFC-covered by the library"])
        for r in bm:
            w.writerow([r, dec(r, cols), "yes" if r in cov else "no"])


if __name__ == "__main__":
    main()
