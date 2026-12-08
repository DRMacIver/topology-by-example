"""Deterministic generator for metadata, cited-only BibTeX, and tables of
Topology by Example WIP: Cardinal Functions of Topological Spaces.

Reads monograph.yaml and data/sources/index.yaml, emitting generated/meta.tex,
generated/references.bib (cited entries only, pure ASCII),
generated/property_table.tex, and generated/witness_tables.tex.
"""
from __future__ import annotations

import argparse
import datetime as dt
import itertools
import sys
from pathlib import Path

MONOGRAPH_DIR = Path(__file__).resolve().parent
ROOT = MONOGRAPH_DIR.parents[2]
sys.path.insert(0, str(ROOT / "src"))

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
    return "\n".join([
        "% Auto-generated from monograph.yaml by generate.py",
        f"\\newcommand{{\\MonographSeriesHeader}}{{{series} --- Work in Progress}}",
        f"\\newcommand{{\\MonographFullTitle}}{{{series} (WIP): {title}}}",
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


def generate_witness_tables() -> str:
    # 1. Exact 16 singular-omega ZFC witnesses on
    #    singChain = [aleph_0, c, beth_2, beth_omega, beth_omega^{aleph_0}]
    sing_atoms_vec = {
        "baire": (3, 3, 3, 3, 0, 4),
        "sorgBaire": (3, 3, 4, 3, 0, 4),
        "treeBaire": (3, 3, 4, 4, 0, 4),
        "adBaire": (4, 4, 4, 3, 0, 4),
        "prBaire": (3, 4, 4, 4, 0, 4),
        "fort1": (1, 1, 1, 0, 1, 1),
        "fort2": (2, 2, 2, 0, 2, 2),
        "fort3": (3, 3, 3, 0, 3, 3),
    }
    sing_atom_tex = {
        "baire": r"\texttt{BaireSpace $\beth_\omega$}",
        "sorgBaire": r"\texttt{SorgenfreyBaire $\beth_\omega$}",
        "treeBaire": r"\texttt{TreeSpace $\beth_\omega$}",
        "adBaire": r"$\AD(\mathtt{BaireSpace}\;\beth_\omega)$",
        "prBaire": r"$\PR(\mathtt{BaireSpace}\;\beth_\omega) \oplus D(\beth_\omega)$",
        "fort1": r"\texttt{FortCard $\cont$}",
        "fort2": r"\texttt{FortCard $\beth_2$}",
        "fort3": r"\texttt{FortCard $\beth_\omega$}",
    }
    sing_recipes = [
        (["baire"],),
        (["baire", "fort1"],),
        (["sorgBaire"],),
        (["sorgBaire", "fort1"],),
        (["sorgBaire", "fort3"],),
        (["treeBaire"],),
        (["treeBaire", "fort1"],),
        (["prBaire"],),
        (["prBaire", "fort1"],),
        (["adBaire"],),
        (["adBaire", "fort1"],),
        (["baire", "fort2"],),
        (["sorgBaire", "fort2"],),
        (["treeBaire", "fort2"],),
        (["prBaire", "fort2"],),
        (["adBaire", "fort2"],),
    ]

    def dense_rank8(v6: tuple[int, ...], cont_idx: int = 1) -> tuple[int, ...]:
        vals = (0, cont_idx) + v6
        uniq = sorted(set(vals))
        return tuple(uniq.index(x) for x in vals)

    sing_rows = []
    for (atoms,) in sing_recipes:
        v6 = tuple(max(sing_atoms_vec[a][k] for a in atoms) for k in range(6))
        r8 = dense_rank8(v6, cont_idx=1)
        expr = r" $\oplus$ ".join(sing_atom_tex[a] for a in atoms)
        sing_rows.append((r8, expr))
    assert len({r for r, _ in sing_rows}) == 16

    # 2. Exact 12 gap-6 profiles (6 realised under aleph_omega <= c, 6 blocked by max(c,L,chi) < d)
    dense6 = []
    for c in range(7):
        for d in range(c, 7):
            for L in range(7):
                for chi in range(7):
                    for card in range(max(d, L), 7):
                        for w in range(max(d, L, chi), min(6, max(card, chi)) + 1):
                            vals = (0, c, d, w, L, chi, card)
                            if all(k in vals for k in range(max(vals) + 1)):
                                dense6.append((c, d, w, L, chi, card))
    gap6 = []
    for c, d, w, L, chi, card in dense6:
        m = max(0, c, d, w, L, chi, card)
        if m == 6:
            r = (0, 7, c, d, w, L, chi, card)
            if not (w == 0 and card > 7) and not (card == 0 and w > 7):
                gap6.append(r)
    assert len(gap6) == 12

    inv_sym = ["c", "d", "w", "L", r"\chi", r"\card{X}"]

    def fmt_chain(r: tuple[int, ...]) -> str:
        order = sorted(range(6), key=lambda k: r[k + 2])
        return r"$\aleph_0 < " + " < ".join(inv_sym[k] for k in order) + r" < \cont$"

    lines = [
        "% Auto-generated by generate.py -- Singular-omega witnesses and gap-6 stratum",
        r"\section{The Sixteen Singular-\texorpdfstring{$\omega$}{omega} \texorpdfstring{$\ZFC$}{ZFC} Witnesses}",
        r"\label{sec:app-singular}",
        "",
        r"On the singular-cofinality chain $\aleph_0 < \cont < \beth_2 < \beth_\omega < \beth_\omega^{\aleph_0}$",
        r"(\texttt{singChain}, strictly monotone in $\ZFC$ by \cref{thm:konig-and-pr}(1)),",
        r"the five $\beth_\omega$ Baire-family atoms of \cref{con:baire-family} together with",
        r"\texttt{FortCard} produce $16$ pairwise distinct $\ZFC$ profiles outside the reach of",
        r"our Beth-chain atoms (\cref{tab:sing-zfc}).  Under $\aleph_\omega \le \cont$, adjoining",
        r"\texttt{FortCard $\aleph_1$} to each of the five base atoms yields $5$ additional",
        r"gap-$1$ witnesses ($\chi = \aleph_1 \in (\aleph_0, \cont)$) refuted by $\CH$.",
        "",
        r"\begin{table}[ht]",
        r"\centering",
        r"\caption{All $16$ singular-$\omega$ $\ZFC$ witnesses verified in \texttt{ClassicSixWitnesses.lean} (each using at most two summands).}",
        r"\label{tab:sing-zfc}",
        r"\footnotesize",
        r"\begin{tabular}{@{}rll@{}}",
        r"\toprule",
        r"\# & Dense rank $(c, d, w, L, \chi, \card{X})$ & Lean~4 witness space \\",
        r"\midrule",
    ]
    for idx, (r8, expr) in enumerate(sing_rows, 1):
        c, d, w, L, chi, card = r8[2:]
        lines.append(f"{idx} & $({c},{d},{w},{L},{chi},{card})$ & {expr} \\\\")
    lines.extend([
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
        "",
        r"\section{Complete Anatomy of the Gap-6 Stratum}",
        r"\label{sec:app-gap6}",
        "",
        "A profile lies in the \\emph{gap-6 stratum} when all six Classic Six invariants are",
        "pairwise distinct and lie strictly between $\\aleph_0$ and $\\cont$. Since the six",
        "invariants must take six distinct values in $\\{1, 2, 3, 4, 5, 6\\}$ and satisfy",
        "$\\max(d, L, \\chi) \\le w \\le \\max(\\card{X}, \\chi)$, the strict inequality $\\chi < w$",
        "forces $w < \\card{X}$, so $\\card{X}$ must be the unique maximum (level~6) and $w$ must",
        "be the second largest (level~5). The remaining four invariants $(c, d, L, \\chi)$ may",
        "realise any linear extension of the single inequality $c < d$ on $\\{1, 2, 3, 4\\}$,",
        "yielding exactly $4!/2 = 12$ $\\ZFC$-valid gap-6 profiles.",
        "",
        "Under $\\aleph_\\omega \\le \\cont$, our tropical witness calculus resolves exactly half of",
        "the stratum: the $6$ profiles with $d < \\max(L, \\chi)$ are realised by explicit disjoint",
        "sums of at most five atoms (using \\texttt{SorgenfreySub}, \\texttt{NiemytzkiSub},",
        "\\texttt{SubspaceCantor}, \\texttt{CountableDenseCube}, \\texttt{AlexandroffDup},",
        "\\texttt{PixleyRoy}, and \\texttt{SigmaZero}), and every one of them is refuted under",
        "$\\CH$. The remaining $6$ profiles are precisely those with $d = 4$, i.e.,",
        "$\\max(c, L, \\chi) < d$, which is the higher Souslin/L-space obstruction discussed in",
        "\\cref{sec:frontier}.",
        "",
        "\\begin{table}[ht]",
        "\\centering",
        "\\caption{All 12 profiles of the gap-6 stratum ($\\aleph_0 < 1 < 2 < 3 < 4 < 5 < 6 < \\cont$).}",
        "\\label{tab:gap6-complete}",
        "\\small",
        "\\begin{tabular}{@{}rlll@{}}",
        "\\toprule",
        "\\# & Rank $(c,d,w,L,\\chi,\\card{X})$ & Strict chain & Status under $\\aleph_\\omega \\le \\cont$ \\\\",
        "\\midrule",
    ])
    for idx, r in enumerate(sorted(gap6), 1):
        _, _, c, d, w, L, chi, card = r
        blocked = max(c, L, chi) < d
        status = (
            r"Open ($c, L, \chi < d$: higher Souslin/L-space)"
            if blocked
            else r"\textbf{Realised} (Lean~4 verified; refuted under $\CH$)"
        )
        chain = fmt_chain(r)
        lines.append(f"{idx} & $({c},{d},{w},{L},{chi},{card})$ & {chain} & {status} \\\\")
    lines.extend([
        "\\bottomrule",
        "\\end{tabular}",
        "\\end{table}",
        "",
    ])
    return "\n".join(lines)


def build_all() -> dict[str, str]:
    outputs: dict[str, str] = {
        "meta.tex": generate_meta(),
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
