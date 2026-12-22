"""Deterministic generator for metadata, cited-only BibTeX, and tables of
Topology by Example 4, Cardinal Functions of Topological Spaces.

Reads monograph.yaml and data/sources/index.yaml, emitting generated/meta.tex,
generated/references.bib (cited entries only, pure ASCII),
generated/property_table.tex, generated/proof_index.tex and generated/witness_tables.tex.
"""
from __future__ import annotations

import argparse
import datetime as dt
import re
import sys
from pathlib import Path

MONOGRAPH_DIR = Path(__file__).resolve().parent
ROOT = MONOGRAPH_DIR.parents[1]
sys.path.insert(0, str(ROOT / "src"))

from topology_by_example.classic_six import EXPORT, WITNESSES, Ledger, read_lists
from topology_by_example.monograph_bib import BibliographyError, cited_entries
from topology_by_example.yaml_load import safe_load_yaml

GEN_DIR = MONOGRAPH_DIR / "generated"

QTY_TEX = [
    r"\aleph_0",
    r"\cont",
    r"c(X)",
    r"d(X)",
    r"w(X)",
    r"L(X)",
    r"\chi(X)",
    r"\card{X}",
]

QTY_NAME = [
    "aleph0",
    "continuum",
    "cellularity",
    "density",
    "weight",
    "Lindelof degree",
    "character",
    "cardinality",
]


def bib_ascii(text: str) -> str:
    rep_map = {
        "\U0001d520": r"$\cont$",
        "\u2013": "--", "\u2014": "---", "\u2019": "'", "\u2018": "`", "\u201c": "``", "\u201d": "''",
        "\u00e9": r"{\'e}", "\u00e8": r"{\`e}", "\u00e1": r"{\'a}", "\u00ed": r"{\'\i}", "\u00f3": r"{\'o}",
        "\u00fa": r"{\'u}", "\u00fd": r"{\'y}", "\u00f6": r'{\"o}', "\u0151": r"{\H{o}}", "\u00fc": r'{\"u}',
        "\u00e4": r'{\"a}', "\u010d": r"{\v{c}}", "\u010c": r"{\v{C}}", "\u0107": r"{\'c}", "\u0142": r"{\l}",
        "\u015b": r"{\'s}", "\u0144": r"{\'n}", "\u017c": r"{\.z}", "\u00e3": r"{\~a}", "\u0161": r"{\v{s}}",
        "\u0160": r"{\v{S}}", "\u017e": r"{\v{z}}", "\u017d": r"{\v{Z}}", "\u0159": r"{\v{r}}",
        "\u011b": r"{\v{e}}", "\u016f": r"{\r{u}}", "\u00df": r"{\ss}", "\u00f8": r"{\o}", "\u00e5": r"{\aa}",
        "\u00f1": r"{\~n}", "\u00e7": r"{\c{c}}", "\u0141": r"{\L}", "\u00c1": r"{\'A}", "\u00c9": r"{\'E}",
        "\u00d6": r'{\"O}', "\u00dc": r'{\"U}', "\u00c4": r'{\"A}', "\u012d": r"{\u{\i}}",
        "\u03c0": r"$\pi$", "\u03b2": r"$\beta$", "\u03c9": r"$\omega$", "\u03ba": r"$\kappa$",
        "\u03b4": r"$\delta$", "\u03b1": r"$\alpha$", "\u03b3": r"$\gamma$", "\u03bb": r"$\lambda$",
        "\u03a9": r"$\Omega$", "\u00a7": r"\S", "\u2212": r"$-$",
        "\u2135": r"$\aleph$", "\u2115": r"$\mathbb{N}$", "\u211d": r"$\mathbb{R}$",
        "\u211a": r"$\mathbb{Q}$", "\u2124": r"$\mathbb{Z}$", "\u00d7": r"$\times$", "\u2216": r"$\setminus$",
        "\u2080": r"$_0$", "\u2081": r"$_1$", "\u2082": r"$_2$", "\u2083": r"$_3$", "\u00bd": r"$_{1/2}$",
        "\u03c3": r"$\sigma$", "\u039b": r"$\Lambda$", "\u03a8": r"$\Psi$", "\u25c7": r"$\diamondsuit$",
        "\u2264": r"$\le$", "\u2265": r"$\ge$", "\u2260": r"$\ne$", "\u2208": r"$\in$", "\u2282": r"$\subset$",
        "\u2286": r"$\subseteq$", "\u2205": r"$\emptyset$", "\u221e": r"$\infty$",
    }
    for u, rep in rep_map.items():
        text = text.replace(u, rep)
    assert text.isascii(), f"Non-ASCII remained in bib_ascii: {text!r}"
    return text


def generate_meta() -> str:
    meta = safe_load_yaml((MONOGRAPH_DIR / "monograph.yaml").read_text(encoding="utf-8"))
    d = dt.date.fromisoformat(str(meta["date"]))
    human_date = f"{d.day} {d.strftime('%B %Y')}"
    series = bib_ascii(str(meta.get("series", "Topology by Example")))
    title = bib_ascii(str(meta["title"]))
    subtitle = bib_ascii(str(meta.get("subtitle", "")))
    version = str(meta["version"])
    volume = int(meta["volume"])
    return "\n".join([
        "% Auto-generated from monograph.yaml by generate.py",
        f"\\newcommand{{\\MonographSeriesHeader}}{{{series.upper()} \\textbullet\\ VOLUME {volume}}}",
        f"\\newcommand{{\\MonographFullTitle}}{{{series} {volume}: {title}}}",
        f"\\newcommand{{\\MonographTitle}}{{{title}}}",
        f"\\newcommand{{\\MonographSubtitle}}{{{subtitle}}}",
        f"\\newcommand{{\\MonographVersion}}{{{version}}}",
        f"\\newcommand{{\\MonographDate}}{{{human_date}}}",
        f"\\newcommand{{\\MonographYear}}{{{d.year}}}",
        "",
    ])


def load_source_index() -> list[dict]:
    return safe_load_yaml((ROOT / "data" / "sources" / "index.yaml").read_text(encoding="utf-8")) or []


def generate_bib(bib_entries: list[dict]) -> str:
    out = ["% Auto-generated from data/sources/index.yaml"]
    for e in bib_entries:
        eid = e["id"]
        authors = (
            " and ".join(e.get("authors", []))
            if isinstance(e.get("authors"), list)
            else str(e.get("authors", ""))
        )
        title = bib_ascii(str(e.get("title", "")))
        authors = bib_ascii(authors)
        year = str(e.get("year", ""))
        if e.get("publisher"):
            entry_type = "book"
        elif e.get("journal"):
            entry_type = "article"
        else:
            entry_type = "misc"
        fields = [
            f"  author = {{{authors}}}",
            f"  title = {{{{{title}}}}}",
            f"  year = {{{year}}}",
        ]
        if e.get("publisher"):
            fields.append(f"  publisher = {{{bib_ascii(str(e['publisher']))}}}")
        if e.get("journal"):
            fields.append(f"  journal = {{{bib_ascii(str(e['journal']))}}}")
        if e.get("volume"):
            fields.append(f"  volume = {{{bib_ascii(str(e['volume']))}}}")
        if e.get("pages"):
            fields.append(f"  pages = {{{bib_ascii(str(e['pages']))}}}")
        if e.get("edition"):
            fields.append(f"  edition = {{{bib_ascii(str(e['edition']))}}}")
        if e.get("url") and entry_type == "misc":
            fields.append(f"  howpublished = {{\\url{{{e['url']}}}}}")
        out.append(f"@{entry_type}{{{eid},\n" + ",\n".join(fields) + "\n}\n")
    return "\n".join(out)


def is_hasse_forced_true(i: int, j: int) -> bool:
    return (
        i == j
        or i == 0
        or (i == 2 and j in (3, 4, 7))
        or (i == 3 and j in (4, 7))
        or (i == 5 and j in (4, 7))
        or (i == 6 and j == 4)
    )


def is_hasse_forced_false(i: int, j: int) -> bool:
    return i == 1 and j == 0


def pair_category(i: int, j: int) -> str:
    if j == 0:
        return r"$\aleph_0$ benchmark"
    if i == 1 or j == 1:
        return r"$\cont$ benchmark"
    if is_hasse_forced_true(j, i):
        return "Reverse Hasse (collapse)"
    return "Incomparable pair"


def generate_property_table() -> str:
    pairs = [
        (i, j)
        for i in range(8)
        for j in range(8)
        if not (is_hasse_forced_true(i, j) or is_hasse_forced_false(i, j))
    ]
    assert len(pairs) == 40
    lines = [
        "% Auto-generated by generate.py -- exact 40 binary properties of ClassicSix.lean",
        "The forty binary properties \\texttt{classicSixProp k} ($k \\in \\{0, \\dots, 39\\}$)",
        "are all ordered pairs $(i, j) \\in \\{0, \\dots, 7\\}^2$ not resolved by the $\\ZFC$",
        "Hasse poset (15 forced-true inequalities plus reflexivity and the single forced-false",
        "pair $\\cont \\le \\aleph_0$). They partition into 6 comparisons against $\\aleph_0$,",
        "12 comparisons against $\\cont$, 8 reverse-Hasse collapse tests, and 14 directional",
        "comparisons across the 7 incomparable pairs of invariants.",
        "",
        "\\begin{longtable}{@{}rllp{4.8cm}@{}}",
        "\\caption{The forty binary $a \\le b$ properties in \\texttt{classicSixPairs}.}",
        "\\label{tab:forty-properties}\\\\",
        "\\toprule",
        "$k$ & Pair $(i,j)$ & Binary property & Role \\\\",
        "\\midrule",
        "\\endfirsthead",
        "\\toprule",
        "$k$ & Pair $(i,j)$ & Binary property & Role \\\\",
        "\\midrule",
        "\\endhead",
        "\\bottomrule",
        "\\endfoot",
    ]
    special_notes = {
        (2, 0): r"ccc ($c(X) = \aleph_0$)",
        (3, 0): r"separable ($d(X) = \aleph_0$)",
        (4, 0): r"second countable ($w(X) = \aleph_0$)",
        (5, 0): r"Lindel{\"o}f ($L(X) = \aleph_0$)",
        (6, 0): r"first countable ($\chi(X) = \aleph_0$)",
        (7, 0): r"countable ($\card{X} = \aleph_0$)",
    }
    for k, (i, j) in enumerate(pairs):
        role = special_notes.get((i, j), pair_category(i, j))
        prop_tex = f"${QTY_TEX[i]} \\le {QTY_TEX[j]}$"
        lines.append(f"{k} & $({i}, {j})$ & {prop_tex} & {role} \\\\")
    lines.append("\\end{longtable}")
    lines.append("")
    return "\n".join(lines)


# Codes distinguish constructions with the same arithmetic hypothesis.
GROUPS = {
    "zfcWitnessRanks": "Z1",
    "[BranchCube.apexRank, branchFortRank]": "Z2",
    "RankedCube.ranks": "Z3",
    "[Coverage.firstCountable]": "Z4",
    "IndependentCube.ranks": "Z5",
    "[Coverage.high]": "Z6",
    "bucketBRanksLit": "Z7",
    "[walkRank]": "Z8",
    "[Coverage.smallDegree]": "G",
    "condWitnessRanks": "A1",
    "gapSums": "A2",
    "RankedCube.gaps": "A3",
    "branchGaps": "A4",
    "successorGaps": "A5",
    "IndependentCube.gaps": "A6",
    "topGaps": "A7",
    "largePowerRanks": "P",
    "mixedPowerRanks": "M",
    "plateauChRanks": "T1",
    "plateauGapRanks": "T2",
    "peakChRanks": "T3",
    "peakGapRanks": "T4",
    "peakApexRanks": "U",
    "peakConeRanks": "V",
    "Coverage.singularGaps": "B",
    "Coverage.singleSuccObstructions": "B1",
    "Coverage.doubleSuccObstructions": "B2",
}


def generate_witness_tables() -> str:
    """Typeset every checked order, with its construction and exclusions."""
    ledger = Ledger(ROOT)
    lists = read_lists(ROOT / EXPORT)
    if GROUPS.keys() != WITNESSES.keys():
        raise ValueError("Supply a printed code for each construction")
    code = {rank: label for name, label in GROUPS.items() for rank in lists[name]}
    out = [
        r"\section*{Key to the constructions}",
        r"The digit positions are $\aleph_0,\cont,c,d,w,L,\chi,|X|$.",
        r"Read down each column before moving to the next.",
        r"Each code links to its order in the \href{https://topologybyexample.com/cardinals/classic-six.html}{web companion}.",
        r"The letter gives the sufficient hypothesis on the next page.",
        r"Numbers distinguish different constructions or parts of a list.",
        r"\begin{center}\small\begin{tabular}{@{}llrrr@{}}\toprule",
        r"Key & Construction & Total & CH & GCH\\\midrule",
    ]
    for name, label in GROUPS.items():
        rows = lists[name]
        item = WITNESSES[name]
        out.append(
            rf"\textsf{{{label}}} & {bib_ascii(item.construction)} & {len(rows)} & "
            rf"{len(rows & lists['chCandidates'])} & {len(rows & lists['gchCandidates'])} \\"
        )
    out += [
        rf"\midrule & All orders & {len(ledger.rows)} & {ledger.n_ch} & {ledger.n_gch}\\",
        r"\bottomrule\end{tabular}\end{center}",
        r"The last two columns count orders passing the respective arithmetic tests.",
        r"Passing a test does not assert that the construction works under that hypothesis.",
        r"\clearpage\input{chapters/app_key}",
    ]

    def entry(row):
        ex = {"ch": "C", "gch": "G", None: ""}[row.excluded] + ("S" if row.excluded_sch else "")
        label = rf"\textsf{{{code[row.rank]}}}"
        if row.problem:
            slug = row.problem.lower()
            label = rf"\href{{https://topologybyexample.com/problems/{slug}.html}}{{{label}}}"
        return (
            rf"\href{{https://topologybyexample.com/cardinals/classic-six.html\#rank-{row.rank}}}"
            rf"{{\texttt{{{row.rank}}}}} & {label} & \textsf{{{ex}}}"
        )

    per_col, columns = 39, 4
    step = per_col * columns
    for i in range(0, len(ledger.rows), step):
        rows = ledger.rows[i:i + step]
        height = (len(rows) + columns - 1) // columns
        out += [
            r"\clearpage\begingroup",
            rf"\noindent\textbf{{Orders {i+1}--{i+len(rows)}}}\hfill"
            rf"\texttt{{{rows[0].rank}}} to \texttt{{{rows[-1].rank}}}\par\medskip",
            r"\small\setlength{\tabcolsep}{2.5pt}\renewcommand{\arraystretch}{1.18}",
            r"\noindent\begin{tabular*}{\linewidth}{@{\extracolsep{\fill}}*{4}{lll}@{}}\toprule",
            " & ".join([r"Order & Key & Ex."] * columns) + r"\\\midrule",
        ]
        for j in range(height):
            items = [entry(rows[k]) if k < len(rows) else " & & "
                     for k in range(j, j + columns * height, height)]
            out.append(" & ".join(items) + r"\\")
        out += [
            r"\bottomrule\end{tabular*}",
            r"\par\smallskip\noindent C excludes under CH, G under GCH, S under SCH."
            r" \hyperref[app:witnesses]{Construction key}.",
            r"\endgroup",
        ]
    return "\n".join(out) + "\n"


MODULES = {
    "Z1": "ClassicSixWitnesses", "Z2": "CoreCoverage", "Z3": "RankedCubeWitness",
    "Z4": "CoreCoverage", "Z5": "IndependentSums", "Z6": "LargePowerTree",
    "Z7": "LargePowerCore", "Z8": "LargePowerCore", "G": "LargePowerBranchClassification",
    "A1": "ClassicSixWitnesses", "A2": "GapSums", "A3": "GapUnion",
    "A4": "BranchSums", "A5": "GapUnion", "A6": "IndependentSums", "A7": "LargeContinuumWitness",
    "P": "LargePowerRecipes", "M": "LargePowerMixedRecipes",
    "T1": "LargePowerPlateauRecipes", "T2": "LargePowerPlateauRecipes",
    "T3": "LargePowerPeak", "T4": "LargePowerPeak",
    "U": "LargePowerPeakApex", "V": "LargePowerPeakCone", "B": "LargePowerSingularRecipes",
    "B1": "LargePowerSingularObstructions", "B2": "LargePowerSingularObstructions",
}


def _find_cardinals_source(module: str) -> str:
    cardinals_dir = ROOT / "lean" / "TopologyByExample" / "Cardinals"
    direct = cardinals_dir / f"{module}.lean"
    if direct.exists():
        return direct.read_text(encoding="utf-8")
    marker = f"-- Source: TopologyByExample.Cardinals.{module}\n"
    for path in sorted(cardinals_dir.glob("*.lean")):
        text = path.read_text(encoding="utf-8")
        if marker in text:
            return text
    raise FileNotFoundError(direct)


def generate_proof_index() -> str:
    """Keep the proof references and the electronic index in agreement."""
    rows = []
    for name, code in GROUPS.items():
        module = MODULES[code]
        text = _find_cardinals_source(module)
        declaration = WITNESSES[name].theorem
        short = declaration.split(".")[-1]
        if not re.search(rf"^theorem (?:[\w.]+\.)?{short}\b", text, re.M):
            raise ValueError(f"Missing theorem {declaration} in {module}")
        tex = declaration.replace("_", r"\_")
        rows.append(rf"\textsf{{{code}}} & \cmod{{{module}}} & \texttt{{{tex}}}\\")
    return r"""\begin{tabular}{@{}lll@{}}
\toprule
Key & Module & Declaration\\
\midrule
""" + "\n".join(rows) + r"""
\bottomrule
\end{tabular}
"""


def build_all() -> dict[str, str]:
    outputs: dict[str, str] = {
        "meta.tex": generate_meta(),
        "proof_index.tex": generate_proof_index(),
        "property_table.tex": generate_property_table(),
        "witness_tables.tex": generate_witness_tables(),
    }
    outputs["references.bib"] = generate_bib(
        cited_entries(
            MONOGRAPH_DIR.name,
            MONOGRAPH_DIR,
            ROOT / "monographs" / "preamble.tex",
            outputs,
            load_source_index(),
        )
    )
    return outputs


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="Verify generated files are up to date")
    args = parser.parse_args()

    try:
        outputs = build_all()
    except BibliographyError as exc:
        print(exc, file=sys.stderr)
        sys.exit(1)

    if args.check:
        stale = []
        for name, content in outputs.items():
            p = GEN_DIR / name
            if not p.is_file() or p.read_text(encoding="utf-8") != content:
                stale.append(name)
        if stale:
            print(f"Stale generated files in {GEN_DIR}: {', '.join(stale)}", file=sys.stderr)
            sys.exit(1)
        return

    GEN_DIR.mkdir(parents=True, exist_ok=True)
    for name, content in outputs.items():
        (GEN_DIR / name).write_text(content, encoding="utf-8")
    print(f"Generated {len(outputs)} files in {GEN_DIR}")


if __name__ == "__main__":
    main()
