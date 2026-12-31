"""Deterministic generator for data-backed LaTeX tables, diagrams, and appendices
of Topology by Example WIP: Compact Connected CW-Complexes.

Reads canonical data from content/, data/sources/index.yaml, and
content/certificates/compact-connected-cw-complexes/witnesses.json.
"""
from __future__ import annotations

import argparse
import datetime as dt
import re
import sys
from pathlib import Path

MONOGRAPH_DIR = Path(__file__).resolve().parent
ROOT = MONOGRAPH_DIR.parents[2]
sys.path.insert(0, str(ROOT / "src"))

from topology_by_example.content import chain_resolvent, load_content, parse_expr, space_requirements
from topology_by_example.monograph_bib import BibliographyError, cited_entries
from topology_by_example.yaml_load import safe_load_yaml

STUDY_ID = "compact-connected-cw-complexes"
GEN_DIR = MONOGRAPH_DIR / "generated"

PROP_SHORT = {
    # Group 1: Homotopy and fundamental group (8)
    "contractible": r"$\mathrm{Ctr}$",
    "simply-connected": r"$\pi_1{=}0$",
    "abelian-fundamental-group": r"$\mathrm{Ab}\pi_1$",
    "finite-fundamental-group": r"$\mathrm{Fin}\pi_1$",
    "finitely-generated-fundamental-group": r"$\mathrm{FG}\pi_1$",
    "torsion-free-fundamental-group": r"$\mathrm{TF}\pi_1$",
    "aspherical": r"$\mathrm{Asph}$",
    "h-space": r"$\mathrm{HSp}$",
    # Group 2: Homology, Euler characteristic, and fixed points (7)
    "acyclic": r"$\mathrm{Acyc}$",
    "rationally-acyclic": r"$\mathbb{Q}\mathrm{Ac}$",
    "trivial-first-homology": r"$H_1{=}0$",
    "torsion-free-homology": r"$\mathrm{TF}H_*$",
    "finitely-generated-homology": r"$\mathrm{FG}H_*$",
    "euler-characteristic-zero": r"$\chi{=}0$",
    "fixed-point-property": r"$\mathrm{FPP}$",
    # Group 3: CW geometry, compactness, and dimension (6)
    "subsingleton": r"$|X|\le 1$",
    "compact": r"$\mathrm{Cmp}$",
    "locally-compact": r"$\mathrm{LCmp}$",
    "separable": r"$\mathrm{Sep}$",
    "finite-dimensional": r"$\mathrm{FDim}$",
    "dim-at-most-one": r"$\dim\le 1$",
    # Group 4: Homeomorphism groups and symmetry (7)
    "homogeneous": r"$\mathrm{Hom}$",
    "admits-topological-group-structure": r"$\mathrm{Grp}$",
    "strongly-locally-homogeneous": r"$\mathrm{SLH}$",
    "compact-open-homeo-group": r"$\mathrm{COGrp}$",
    "finitely-many-orbits": r"$\mathrm{FinO}$",
    "rigid": r"$\mathrm{Rig}$",
    "homeomorphism-fixed-point-property": r"$\mathrm{HFPP}$",
    # Ambient / auxiliary
    "cw-complex": r"$\mathrm{CW}$",
    "connected": r"$\mathrm{C}$",
}

PROP_GROUPS = [
    ("Homotopy and fundamental group", [
        "contractible", "simply-connected", "abelian-fundamental-group",
        "finite-fundamental-group", "torsion-free-fundamental-group",
        "aspherical", "h-space",
    ]),
    ("Homology, Euler characteristic, and fixed points", [
        "acyclic", "rationally-acyclic", "trivial-first-homology",
        "torsion-free-homology", "euler-characteristic-zero",
        "fixed-point-property",
    ]),
    ("Dimension and homeomorphism symmetry", [
        "subsingleton", "dim-at-most-one", "homogeneous",
        "admits-topological-group-structure", "finitely-many-orbits",
        "homeomorphism-fixed-point-property",
    ]),
]

OP_DISPLAY = {
    "sum": r"\oplus",
    "product": r"\times",
    "wedge": r"\vee",
    "countable-power": r"(-)^{\omega}",
    "closed-extension": r"\mathrm{Ext}_{\mathrm{cl}}",
    "open-extension": r"\mathrm{Ext}_{\mathrm{op}}",
    "one-point-compactification": r"\alpha",
}


_TEX_MATH_SPLIT_RE = re.compile(r"(\$[^$]+\$)")
_TEX_UNICODE_MAP = {
        "\u2013": "--",
        "\u2014": "---",
        "\u2019": "'",
        "\u2018": "`",
        "\u201c": "``",
        "\u201d": "''",
        "\u00e9": r"\'e",
        "\u00e8": r"\`e",
        "\u00e1": r"\'a",
        "\u00ed": r"\'\i{}",
        "\u00f3": r"\'o",
        "\u00fa": r"\'u",
        "\u00fd": r"\'y",
        "\u00f6": r'\"o',
        "\u0151": r"\H{o}",
        "\u00fc": r'\"u',
        "\u00e4": r'\"a',
        "\u010d": r"\v{c}",
        "\u010c": r"\v{C}",
        "\u0107": r"\'c",
        "\u0142": r"\l{}",
        "\u015b": r"\'s",
        "\u0144": r"\'n",
        "\u017c": r"\.z",
        "\u00e3": r"\~a",
        "\u0161": r"\v{s}",
        "\u0160": r"\v{S}",
        "\u017e": r"\v{z}",
        "\u017d": r"\v{Z}",
        "\u0159": r"\v{r}",
        "\u011b": r"\v{e}",
        "\u016f": r"\r{u}",
        "\u00df": r"\ss{}",
        "\u00f8": r"\o{}",
        "\u00e5": r"\aa{}",
        "\u00f1": r"\~n",
        "\u00e7": r"\c{c}",
        "\u012d": r"\u{\i}",
        "\u012c": r"\u{I}",
        "\u03c0": r"$\pi$",
        "\u03b2": r"$\beta$",
        "\u03c9": r"$\omega$",
        "\u03ba": r"$\kappa$",
        "\u03b4": r"$\delta$",
        "\u03b1": r"$\alpha$",
        "\u03b3": r"$\gamma$",
        "\u03bb": r"$\lambda$",
        "\u03a9": r"$\Omega$",
        "\u03c3": r"$\sigma$",
        "\u03c7": r"$\chi$",
        "\u00a7": r"\S",
        "\u2212": r"$-$",
        "\u2135": r"$\aleph$",
        "\u2115": r"$\mathbb{N}$",
        "\u211d": r"$\mathbb{R}$",
        "\u211a": r"$\mathbb{Q}$",
        "\u2124": r"$\mathbb{Z}$",
        "\u00d7": r"$\times$",
        "\u2216": r"$\setminus$",
        "\u2080": r"$_0$",
        "\u2081": r"$_1$",
        "\u2082": r"$_2$",
        "\u2083": r"$_3$",
        "\u2084": r"$_4$",
        "\u2085": r"$_5$",
        "\u2086": r"$_6$",
        "\u00bd": r"$_{\frac{1}{2}}$",
        "\u2264": r"$\le$",
        "\u2265": r"$\ge$",
        "\u2260": r"$\ne$",
        "\u2208": r"$\in$",
        "\u2282": r"$\subset$",
        "\u2286": r"$\subseteq$",
        "\u2205": r"$\emptyset$",
        "\u221e": r"$\infty$",
        "\u2192": r"$\to$",
        "\u2194": r"$\leftrightarrow$",
        "\u21a6": r"$\mapsto$",
        "\u2295": r"$\oplus$",
        "\u2227": r"$\land$",
        "\u2228": r"$\lor$",
        "\u00ac": r"$\neg$",
        "\u2200": r"$\forall$",
        "\u2203": r"$\exists$",
        "\u2209": r"$\notin$",
        "\u2229": r"$\cap$",
        "\u222a": r"$\cup$",
        "\u02e2": r"$^s$",
        "\u2070": r"$^0$",
        "\u00b9": r"$^1$",
        "\u00b2": r"$^2$",
        "\u00b3": r"$^3$",
        "\u1d48": r"$^d$",
        "\u1d52": r"$^o$",
        "\u1d9c": r"$^c$",
        "\u27e8": r"$\langle$",
        "\u27e9": r"$\rangle$",
        "\U0001d520": r"$\mathfrak{c}$",
        "\U0001d51f": r"$\mathfrak{b}$",
        "\U0001d531": r"$\mathfrak{t}$",
        "\u25c7": r"$\diamondsuit$",
    }
_TEX_TEXT_TRANS = str.maketrans({
    "\\": r"\textbackslash\{\}",
    "&": r"\&", "%": r"\%", "#": r"\#", "_": r"\_",
    "{": r"\{", "}": r"\}", "~": r"\textasciitilde{}", "^": r"\textasciicircum{}",
    **_TEX_UNICODE_MAP,
})
_TEX_MATH_TRANS = str.maketrans({u: rep.strip("$") for u, rep in _TEX_UNICODE_MAP.items()})


def tex_escape(text: str) -> str:
    if "$" not in text:
        res = text.translate(_TEX_TEXT_TRANS)
    else:
        parts = _TEX_MATH_SPLIT_RE.split(text)
        res = "".join(
            part.translate(_TEX_MATH_TRANS if i & 1 else _TEX_TEXT_TRANS)
            for i, part in enumerate(parts)
        )
    assert res.isascii(), f"Non-ASCII remained in tex_escape: {res!r}"
    return res


def lean_code_tex(text: str) -> str:
    s = tex_escape(text)
    s = s.replace(".", r".\allowbreak{}")
    s = s.replace(r"\_", r"\_\allowbreak{}")
    s = re.sub(r"([a-z])([A-Z])", r"\1\\allowbreak{}\2", s)
    return r"\texttt{" + s + "}"


def extract_spaces(expr) -> set[str]:
    if isinstance(expr, str):
        return {expr}
    if expr[0] == "solution":
        return set()
    _, args = expr
    out: set[str] = set()
    for a in args:
        out.update(extract_spaces(a))
    return out


def format_expr_tex(expr, space_names: dict[str, str], top: bool = True) -> str:
    if isinstance(expr, str):
        return tex_escape(space_names.get(expr, expr))
    op, args = expr
    if op == "solution":
        return f"Witness for {tex_escape(args[0].upper())}"
    if op == "sum":
        inner = format_expr_tex(args[0], space_names, False) + r" $\oplus$ " + format_expr_tex(args[1], space_names, False)
        return inner if top else "(" + inner + ")"
    if op == "product":
        inner = format_expr_tex(args[0], space_names, False) + r" $\times$ " + format_expr_tex(args[1], space_names, False)
        return inner if top else "(" + inner + ")"
    if op == "wedge":
        inner = format_expr_tex(args[0], space_names, False) + r" $\vee$ " + format_expr_tex(args[1], space_names, False)
        return inner if top else "(" + inner + ")"
    sym = OP_DISPLAY.get(op, tex_escape(op))
    inner = ", ".join(format_expr_tex(a, space_names, True) for a in args)
    return f"${sym}$({inner})"


def generate_meta(m: dict) -> str:
    meta = safe_load_yaml((MONOGRAPH_DIR / "monograph.yaml").read_text(encoding="utf-8"))
    date_obj = dt.date.fromisoformat(str(meta["date"]))
    date_fmt = date_obj.strftime("%d %B %Y").lstrip("0")
    series = tex_escape(str(meta["series"]))
    title = tex_escape(str(meta["title"]))
    subtitle = tex_escape(str(meta["subtitle"]))
    version = tex_escape(str(meta["version"]))
    n_cands = len(m["candidate_patterns"])
    n_zfc = len(m["witnesses"])
    n_unres = n_cands - n_zfc
    return "\n".join([
        "% Auto-generated from monograph.yaml and the sparse study",
        f"\\newcommand{{\\MonographSeriesHeader}}{{{series} --- Work in Progress}}",
        f"\\newcommand{{\\MonographFullTitle}}{{{series} (WIP): {title}}}",
        f"\\newcommand{{\\MonographTitle}}{{{title}}}",
        f"\\newcommand{{\\MonographSubtitle}}{{{subtitle}}}",
        f"\\newcommand{{\\MonographVersion}}{{{version}}}",
        f"\\newcommand{{\\MonographDate}}{{{date_fmt}}}",
        f"\\newcommand{{\\MonographYear}}{{{date_obj.year}}}",
        f"\\newcommand{{\\CwCandCount}}{{{n_cands:,}}}",
        f"\\newcommand{{\\CwExcludedCount}}{{{2 ** len(m['properties']) - n_cands:,}}}",
        f"\\newcommand{{\\CwZfcCount}}{{{n_zfc:,}}}",
        f"\\newcommand{{\\CwUnresCount}}{{{n_unres:,}}}",
        "",
    ])


def generate_summary_tables(c, m) -> str:
    props = m["properties"]
    cands = m["candidate_patterns"]
    zfc_set = {w["pattern"] for w in m["witnesses"]}
    n_cands = len(cands)
    n_zfc = len(zfc_set)
    n_unres = n_cands - n_zfc

    lines = [
        "% Auto-generated summary and per-property coverage tables",
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{Current status of the 19-property compact connected CW-complexes classification (ambient hypothesis: compact connected CW-complex; total Boolean space $2^{19} = 524{,}288$ truth assignments).}",
        r"\label{tab:cw-status}",
        r"\begin{tabular}{@{}lrr@{}}",
        r"\toprule",
        r"Category & Profiles & Share of candidates \\",
        r"\midrule",
        f"Candidate cover (after $\\ZFC$ exclusion theorems) & {n_cands:,} & 100.0\\% \\\\",
        f"Realised in $\\ZFC$ by examples & {n_zfc:,} & {100.0 * n_zfc / n_cands:.2f}\\% \\\\",
        f"Remaining unresolved candidates & {n_unres:,} & {100.0 * n_unres / n_cands:.2f}\\% \\\\",
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
        "",
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{Per-property distribution across the " + f"{n_cands:,}" + r" candidates and " + f"{n_zfc:,}" + r" verified $\ZFC$ witnesses.}",
        r"\label{tab:cw-property-coverage}",
        r"\scriptsize",
        r"\begin{tabular}{@{}l c r r r r@{}}",
        r"\toprule",
        r"Property & Sym. & Cand.\ T & Cand.\ F & $\ZFC$ T & $\ZFC$ F \\",
        r"\midrule",
    ]
    idx = {p: i for i, p in enumerate(props)}
    for gi, (gname, plist) in enumerate(PROP_GROUPS):
        if gi > 0:
            lines.append(r"\midrule")
        for p in plist:
            i = idx[p]
            ct = sum(1 for pat in cands if pat[i] == "1")
            cf = n_cands - ct
            zt = sum(1 for pat in zfc_set if pat[i] == "1")
            zf = n_zfc - zt
            pname = tex_escape(c.properties[p].name)
            lines.append(
                f"{pname} & {PROP_SHORT[p]} & {ct:,} & {cf:,} & {zt} & {zf} \\\\"
            )
    lines += [
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
        "",
    ]
    return "\n".join(lines)


def generate_hasse_diagram() -> str:
    return "\n".join([
        "% Auto-generated implication Hasse diagram for compact connected CW-complex properties",
        r"\begin{figure}[htbp]",
        r"\centering",
        r"\begin{tikzpicture}[",
        r"  node distance=0.82cm and 1.05cm,",
        r"  prop/.style={draw=linknavy!65, fill=boxbg, rounded corners=2pt, inner sep=3.2pt, font=\scriptsize\sffamily, align=center},",
        r"  arr/.style={-{Stealth[length=2.1mm]}, thick, linknavy!80}",
        r"]",
        r"  % Row 1: Homotopy & pi_1",
        r"  \node[prop] (ctr) {$\mathrm{Ctr}$};",
        r"  \node[prop, right=of ctr] (sc) {$\pi_1{=}0$};",
        r"  \node[prop, right=of sc] (finpi) {$\mathrm{Fin}\pi_1$};",
        r"  \node[prop, above=0.68cm of finpi] (abpi) {$\mathrm{Ab}\pi_1$};",
        r"  \node[prop, below=0.68cm of finpi] (tfpi) {$\mathrm{TF}\pi_1$};",
        r"  \node[prop, above=0.68cm of sc] (asph) {$\mathrm{Asph}$};",
        r"  \node[prop, above=0.68cm of ctr] (hsp) {$\mathrm{HSp}$};",
        r"  % Row 2: Homology & FPP",
        r"  \node[prop, below=1.65cm of ctr] (acyc) {$\mathrm{Acyc}$};",
        r"  \node[prop, right=of acyc] (qac) {$\mathbb{Q}\mathrm{Ac}$};",
        r"  \node[prop, right=of qac] (h1) {$H_1{=}0$};",
        r"  \node[prop, below=0.68cm of acyc] (tfh) {$\mathrm{TF}H_*$};",
        r"  \node[prop, right=of h1] (fpp) {$\mathrm{FPP}$};",
        r"  \node[prop, right=of fpp] (hfpp) {$\mathrm{HFPP}$};",
        r"  % Row 3: Dimension & Symmetry",
        r"  \node[prop, below=1.65cm of tfh] (dim1) {$\dim\le 1$};",
        r"  \node[prop, right=of dim1] (grp) {$\mathrm{Grp}$};",
        r"  \node[prop, right=of grp] (hom) {$\mathrm{Hom}$};",
        r"  \node[prop, right=of hom] (fino) {$\mathrm{FinO}$};",
        r"  \draw[arr] (ctr) -- (sc);",
        r"  \draw[arr] (ctr) -- (asph);",
        r"  \draw[arr] (ctr) -- (hsp);",
        r"  \draw[arr] (sc) -- (finpi);",
        r"  \draw[arr] (sc) -- (abpi);",
        r"  \draw[arr] (sc) -- (tfpi);",
        r"  \draw[arr] (hsp) to[bend left=14] (abpi);",
        r"  \draw[arr] (ctr) -- (acyc);",
        r"  \draw[arr] (acyc) -- (qac);",
        r"  \draw[arr] (acyc) -- (tfh);",
        r"  \draw[arr] (acyc) to[bend left=18] (h1);",
        r"  \draw[arr] (sc) to[bend left=12] (h1);",
        r"  \draw[arr] (fpp) -- (hfpp);",
        r"  \draw[arr] (grp) -- (hom);",
        r"  \draw[arr] (hom) -- (fino);",
        r"  \draw[arr] (dim1) to[bend right=18] (fino);",
        r"  \draw[arr] (dim1) -- (tfh);",
        r"  \draw[arr] (grp) to[bend left=22] (hsp);",
        r"\end{tikzpicture}",
        r"\caption{Selected principal implications among the nineteen homotopy, homology, dimensional, and symmetry properties under the ambient compact connected CW-complex hypothesis (conditional interactions such as the finite-graph classification, Hurewicz collapses, and $\chi{=}0$ obstructions are discussed in \Cref{chap:exclusions}).}",
        r"\label{fig:cw-hasse}",
        r"\end{figure}",
        "",
    ])


def generate_bucket_tables(c, m) -> str:
    props = m["properties"]
    idx = {p: i for i, p in enumerate(props)}
    cands = m["candidate_patterns"]
    wits = [w["pattern"] for w in m["witnesses"]]

    def render_table(caption: str, label: str, rows: list[tuple[str, object]]) -> list[str]:
        out = [
            r"\begin{table}[htbp]",
            r"\centering",
            f"\\caption{{{caption}}}",
            f"\\label{{{label}}}",
            r"\footnotesize",
            r"\begin{tabular}{@{}l r r r r@{}}",
            r"\toprule",
            r"Stratum & Candidates & $\ZFC$ witnesses & Unresolved & Share realised \\",
            r"\midrule",
        ]
        if any(sum(bool(fn(p)) for _, fn in rows) != 1 for p in cands):
            raise ValueError(f"{label} is not a partition of the candidate cover")
        tot_c = tot_w = 0
        for name, fn in rows:
            nc = sum(1 for p in cands if fn(p))
            nw = sum(1 for p in wits if fn(p))
            tot_c += nc
            tot_w += nw
            pct = f"{100.0 * nw / nc:.1f}\\%" if nc else "---"
            out.append(f"{name} & {nc:,} & {nw:,} & {nc - nw:,} & {pct} \\\\")
        pct_tot = f"{100.0 * tot_w / tot_c:.2f}\\%" if tot_c else "---"
        out += [
            r"\midrule",
            f"Total & {tot_c:,} & {tot_w:,} & {tot_c - tot_w:,} & {pct_tot} \\\\",
            r"\bottomrule",
            r"\end{tabular}",
            r"\end{table}",
            "",
        ]
        return out

    homotopy_rows = [
        (r"Contractible ($\mathrm{Ctr}$)", lambda p: p[idx["contractible"]] == "1"),
        (r"Simply connected, non-contractible ($\pi_1{=}0 \land \neg\mathrm{Ctr}$)", lambda p: p[idx["simply-connected"]] == "1" and p[idx["contractible"]] == "0"),
        (r"Empty complex", lambda p: p[idx["subsingleton"]] == "1" and p[idx["contractible"]] == "0"),
        (r"Non-trivial finite $\pi_1$", lambda p: p[idx["finite-fundamental-group"]] == "1"
         and p[idx["simply-connected"]] == "0" and p[idx["subsingleton"]] == "0"),
        (r"Infinite abelian $\pi_1$ ($\mathrm{Ab}\pi_1 \land \neg\mathrm{Fin}\pi_1$)", lambda p: p[idx["abelian-fundamental-group"]] == "1" and p[idx["finite-fundamental-group"]] == "0"),
        (r"Infinite non-abelian $\pi_1$ ($\neg\mathrm{Ab}\pi_1 \land \neg\mathrm{Fin}\pi_1$)", lambda p: p[idx["abelian-fundamental-group"]] == "0" and p[idx["finite-fundamental-group"]] == "0"),
    ]
    geom_rows = [
        (r"Subsingleton ($|X| \le 1$)", lambda p: p[idx["subsingleton"]] == "1"),
        (r"Non-subsingleton, $\dim \le 1$ ($|X| > 1 \land \dim\le 1$)", lambda p: p[idx["subsingleton"]] == "0" and p[idx["dim-at-most-one"]] == "1"),
        (r"Higher-dimensional, $\mathrm{FPP}$ ($\neg(\dim\le 1) \land \mathrm{FPP}$)", lambda p: p[idx["dim-at-most-one"]] == "0" and p[idx["fixed-point-property"]] == "1"),
        (r"Higher-dimensional, $\neg\mathrm{FPP} \land \mathrm{HFPP}$", lambda p: p[idx["dim-at-most-one"]] == "0" and p[idx["fixed-point-property"]] == "0" and p[idx["homeomorphism-fixed-point-property"]] == "1"),
        (r"Higher-dimensional, $\neg\mathrm{HFPP}$", lambda p: p[idx["dim-at-most-one"]] == "0" and p[idx["homeomorphism-fixed-point-property"]] == "0"),
    ]
    sym_rows = [
        (r"Topological group ($\mathrm{Grp}$)", lambda p: p[idx["admits-topological-group-structure"]] == "1"),
        (r"Homogeneous, non-group ($\mathrm{Hom} \land \neg\mathrm{Grp}$)", lambda p: p[idx["homogeneous"]] == "1" and p[idx["admits-topological-group-structure"]] == "0"),
        (r"Non-homogeneous, finitely many orbits ($\neg\mathrm{Hom} \land \mathrm{FinO}$)", lambda p: p[idx["homogeneous"]] == "0" and p[idx["finitely-many-orbits"]] == "1"),
        (r"Infinitely many orbits ($\neg\mathrm{FinO}$)", lambda p: p[idx["finitely-many-orbits"]] == "0"),
    ]

    lines = ["% Auto-generated structural stratum tables"]
    lines += render_table(
        "Partition of the candidate cover and verified $\\ZFC$ witnesses by fundamental-group and contractibility stratum.",
        "tab:cw-homotopy-strata",
        homotopy_rows,
    )
    lines += render_table(
        "Partition of the candidate cover and verified $\\ZFC$ witnesses by dimension and fixed-point stratum.",
        "tab:cw-geom-strata",
        geom_rows,
    )
    lines += render_table(
        "Partition of the candidate cover and verified $\\ZFC$ witnesses by homeomorphism symmetry.",
        "tab:cw-sym-strata",
        sym_rows,
    )
    return "\n".join(lines)


def generate_frontier_triage(c, m) -> str:
    """Partition the residual set and print every missing pattern once."""
    realised = {w["pattern"] for w in m["witnesses"]}
    missing = set(m["candidate_patterns"]) - realised
    idx = {p: i for i, p in enumerate(m["properties"])}

    if len(missing) == 1:
        # With a single profile, give the nineteen answers without an encoding.
        pattern, = missing
        lines = [
            "% Auto-generated index of the last unresolved candidate",
            r"\begin{table}[htbp]",
            r"\centering\small",
            r"\caption{The one unresolved profile.}",
            r"\label{tab:cw-frontier-triage}",
            r"\begin{tabular}{@{}lcl@{}}",
            r"\toprule",
            r"Property & Symbol & Required \\",
            r"\midrule",
        ]
        for i, p in enumerate(m["properties"]):
            if i in (7, 13):
                lines.append(r"\midrule")
            answer = "Yes" if pattern[i] == "1" else "No"
            lines.append(rf"{tex_escape(c.properties[p].name)} & {PROP_SHORT[p]} & {answer} \\")
        lines.extend([r"\bottomrule", r"\end{tabular}", r"\end{table}", ""])
        return "\n".join(lines)

    def matches(pattern, properties):
        return all(pattern[idx[p]] == "1" for p in properties)

    sectors = [
        (r"Homogeneous, $\chi=0$, HFPP",
         ("homogeneous", "euler-characteristic-zero", "homeomorphism-fixed-point-property")),
        ("Homogeneous aspherical H-spaces", ("homogeneous", "aspherical", "h-space")),
        ("Homogeneous aspherical complexes with FPP",
         ("homogeneous", "aspherical", "fixed-point-property")),
        ("Homogeneous aspherical complexes with HFPP",
         ("homogeneous", "aspherical", "homeomorphism-fixed-point-property")),
        ("Other homogeneous aspherical complexes", ("homogeneous", "aspherical")),
        ("Remaining complexes", ()),
    ]
    lines = [
        "% Auto-generated partition and complete index of unresolved candidates",
        r"\begin{table}[htbp]",
        r"\centering\small",
        r"\caption{Unresolved profiles, counted at the first applicable line.}",
        r"\label{tab:cw-frontier-triage}",
        r"\begin{tabular}{@{}lr@{}}",
        r"\toprule",
        r"Condition & Profiles \\",
        r"\midrule",
    ]
    remaining = missing.copy()
    for name, conditions in sectors:
        subset = {p for p in remaining if matches(p, conditions)}
        if not subset:
            continue
        lines.append(rf"{name} & {len(subset):,} \\")
        remaining -= subset
    lines += [
        r"\midrule",
        rf"Total & {len(missing):,} \\",
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
        "",
    ]
    if not missing:
        return "\n".join(lines)

    # Split before FPP, so the first twelve coordinates are homotopy invariants.
    cut = idx["fixed-point-property"]
    heads = sorted({p[:cut] for p in missing})
    tails = sorted({p[cut:] for p in missing})
    labels = [chr(ord("A") + i) for i in range(len(tails))]
    lines += [
        r"\clearpage",
        r"\section{Index of unresolved profiles}",
        r"Use the property order in \Cref{tab:cw-property-coverage}. Each prefix",
        r"gives the first twelve answers, ending with $\chi{=}0$. Each letter",
        r"gives the last seven, beginning with FPP. Append the indicated suffix",
        r"at every dot. Each $n$ counts the dots for one prefix. Blank entries are either excluded or already realised.",
        r"\begin{center}\small",
        r"\begin{tabular}{@{}l*{" + str(len(tails)) + r"}{c}@{}}",
        r"\toprule",
        "Suffix & " + " & ".join(labels) + r" \\",
        r"\midrule",
    ]
    for j, prop in enumerate(m["properties"][cut:]):
        lines.append(PROP_SHORT[prop] + " & " + " & ".join(t[j] for t in tails) + r" \\")
    lines += [
        r"\midrule",
        "Count & " + " & ".join(str(sum(p.endswith(t) for p in missing)) for t in tails) + r" \\",
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{center}",
        r"\begin{center}\footnotesize",
        r"\setlength{\tabcolsep}{2.4pt}",
        r"\begin{tabular}{@{}l*{" + str(len(tails)) + r"}{c}r@{\qquad}l*{" + str(len(tails)) + r"}{c}r@{}}",
        r"\toprule",
        " & ".join(["Prefix", *labels, r"$n$"] * 2) + r" \\",
        r"\midrule",
    ]
    printed = set()

    def cells(head):
        if head is None:
            return [""] * (len(tails) + 2)
        prefix = rf"\texttt{{{head[:7]}\,{head[7:]}}}"
        marks = []
        for tail in tails:
            if head + tail in missing:
                printed.add(head + tail)
                marks.append(r"$\bullet$")
            else:
                marks.append("")
        return [prefix, *marks, str(sum(bool(mark) for mark in marks))]

    half = (len(heads) + 1) // 2
    for i, left in enumerate(heads[:half]):
        if i and i % 7 == 0:
            lines.append(r"\addlinespace")
        right = heads[half + i] if half + i < len(heads) else None
        lines.append(" & ".join(cells(left) + cells(right)) + r" \\")
    if printed != missing:
        raise ValueError("Incomplete index of unresolved CW profiles")
    lines += [
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{center}",
        "",
    ]
    return "\n".join(lines)



def generate_zfc_appendix(c, m, space_names) -> str:
    witnesses = m["witnesses"]
    lines = [
        "% Auto-generated ZFC witness table",
        f"This appendix lists {len(witnesses)} distinct profiles realised in $\\ZFC$. Each 19-bit string records truth values in the order of Table~\\ref{{tab:cw-property-coverage}}, grouped into the three thematic blocks ($7 + 6 + 6$).",
        "",
        r"\begingroup\scriptsize",
        r"\begin{longtable}{@{}r l >{\raggedright\arraybackslash}p{6.5cm}@{}}",
        r"\toprule",
        r"\textbf{\#} & \textbf{19-bit profile} & \textbf{Verified witness} \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"\textbf{\#} & \textbf{19-bit profile} & \textbf{Verified witness} \\",
        r"\midrule",
        r"\endhead",
        r"\bottomrule",
        r"\endfoot",
    ]
    for i, w in enumerate(witnesses, 1):
        pat = w["pattern"]
        grouped = f"{pat[:7]}\\,{pat[7:13]}\\,{pat[13:]}"
        rec_tex = format_expr_tex(parse_expr(w["recipe"]), space_names)
        lines.append(f"{i} & \\texttt{{{grouped}}} & {rec_tex} \\\\")
    lines += [r"\end{longtable}", r"\endgroup", ""]
    return "\n".join(lines)


def generate_spaces_appendix(c, m, space_names) -> str:
    zfc_spaces: set[str] = set()
    for w in m["witnesses"]:
        zfc_spaces.update(extract_spaces(parse_expr(w["recipe"])))
    all_spaces = sorted(zfc_spaces, key=lambda sid: (space_names[sid].lower(), sid))
    lines = [
        "% Auto-generated base-space inventory",
        f"This appendix lists the {len(all_spaces)} compact connected CW-complexes appearing in the {len(m['witnesses'])} verified $\\ZFC$ witnesses, together with their canonical Lean~4 carrier types.",
        "",
        r"\begingroup\scriptsize",
        r"\begin{longtable}{@{}r >{\raggedright\arraybackslash}p{5.2cm} l >{\raggedright\arraybackslash}p{5.5cm}@{}}",
        r"\toprule",
        r"\textbf{\#} & \textbf{Space} & \textbf{Axioms} & \textbf{Lean declaration} \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"\textbf{\#} & \textbf{Space} & \textbf{Axioms} & \textbf{Lean declaration} \\",
        r"\midrule",
        r"\endhead",
        r"\bottomrule",
        r"\endfoot",
    ]
    for i, sid in enumerate(all_spaces, 1):
        sp = c.spaces[sid]
        req = space_requirements(c, sid)
        ax_s = r"$\ZFC$" if not req else ", ".join(tex_escape(a) for a in sorted(req))
        if isinstance(sp.lean, dict):
            lean_raw = str(sp.lean.get("carrier") or sp.lean.get("type") or sid)
        else:
            lean_raw = str(sp.lean or sid)
        lines.append(f"{i} & {tex_escape(space_names[sid])} & {ax_s} & {lean_code_tex(lean_raw)} \\\\")
    lines += [r"\end{longtable}", r"\endgroup", ""]
    return "\n".join(lines)


# Keep this order in sync with the explanation in the appendix.
CHAINS = [
    ("cw-complex-connected-implies-path-connected", "path-connected-h-space-implies-abelian-fundamental-group"),
    ("admits-topological-group-structure-implies-bihomogeneous", "bihomogeneous-implies-homogeneous"),
    ("at-least-three-points-implies-nontrivial", "at-least-four-points-implies-at-least-three-points",
     "not-at-least-four-points-implies-dim-at-most-one"),
    ("subsingleton-implies-uniquely-homogeneous", "uniquely-homogeneous-implies-homogeneous"),
    ("cw-compact-homogeneous-implies-manifold", "compact-manifold-trivial-first-homology-not-rationally-acyclic"),
]


def lit_tex(p: str, v: bool) -> str:
    sym = PROP_SHORT[p]
    return sym if v else r"$\neg(" + sym[1:-1] + ")$"


def count_table(c, m, direct) -> list[str]:
    """Independently sieve the Boolean cube using only the rules printed here."""
    props = m["properties"]
    if props != [p for _, group in PROP_GROUPS for p in group]:
        raise ValueError("CW bit order disagrees with the property table")
    bits = {p: 1 << i for i, p in enumerate(reversed(props))}
    ambient = set(m["ambient"])

    def masks(forbidden):
        # An implication with a true ambient conclusion rules out nothing.
        if any((p, False) in forbidden for p in ambient):
            return None
        mask = value = 0
        for p, v in forbidden:
            if p not in ambient:
                mask |= bits[p]
                if v:
                    value |= bits[p]
        return mask, value

    rules = {masks(t.forbidden()) for t in direct if t.unconditional} - {None}
    try:
        from topology_by_example._query import sieve_cube as _native_sieve_cube
    except ImportError:
        _native_sieve_cube = None
    if _native_sieve_cube is not None:
        remaining = _native_sieve_cube(len(props), list(rules))
    else:
        remaining = [x for x in range(1 << len(props))
                     if all(x & mask != value for mask, value in rules)]
    rows = [rf"Direct implications without side conditions & {len(remaining):,} \\"]
    for chain in CHAINS:
        if any(not c.theorems[t].zfc or c.theorems[t].status != "lean" for t in chain):
            raise ValueError(f"Unverified CW implication chain: {chain}")
        forbidden = chain_resolvent(c, chain)
        mask, value = masks(forbidden)
        remaining = [x for x in remaining if x & mask != value]
        terms = [lit_tex(p, v) for p, v in sorted(forbidden) if p not in ambient]
        rows.append("Exclude " + r" $\land$ ".join(terms) + rf" & {len(remaining):,} \\")

    patterns = [format(x, f"0{len(props)}b") for x in remaining]
    if patterns != sorted(m["candidate_patterns"]):
        difference = set(patterns) ^ set(m["candidate_patterns"])
        raise ValueError(f"CW exclusions disagree with the SAT projection: {sorted(difference)[:3]}")
    witnesses = {w["pattern"] for w in m["witnesses"]}
    if len(witnesses) != len(m["witnesses"]) or not witnesses.issubset(patterns):
        raise ValueError("Expected distinct CW witnesses inside the candidate cover")
    return [
        r"\begin{center}\small",
        r"\begin{tabular}{@{}lr@{}}",
        r"\toprule",
        r"Successive restrictions & Profiles left \\",
        r"\midrule",
        *rows,
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{center}",
        "",
    ]


def generate_theorems_appendix(c, m) -> str:
    props = m["properties"]
    ambient = set(m.get("ambient") or ())
    allowed = set(props) | ambient

    direct = []
    for tid, t in sorted(c.theorems.items()):
        if not t.zfc or t.status != "lean" or t.kind != "implication":
            continue
        lits = list(t.hypotheses) + ([t.conclusion] if t.conclusion is not None else [])
        if all(p in allowed for p, _ in lits) and any(p in props for p, _ in lits):
            if any(p in ambient and not v for p, v in t.hypotheses):
                continue
            direct.append(t)

    def thm_formula(t) -> str:
        conditions = {"nonempty": r"$X\ne\emptyset$", "nontrivial": r"$|X|>1$"}
        terms = [conditions[cid] for _, cid in t.conditions]
        terms.extend(lit_tex(p, v) for p, v in t.hypotheses if p not in ambient)
        hyps = r" $\land$ ".join(terms) if terms else r"$\top$"
        if t.conclusion is None:
            return f"{hyps} $\\Rightarrow \\bot$"
        return f"{hyps} $\\Rightarrow$ {lit_tex(*t.conclusion)}"

    lines = [
        "% Auto-generated exclusion theorem list",
        rf"The long table lists {len(direct)} direct implications under the standing hypotheses.",
        r"To reproduce the upper bound, begin with all $2^{19}$ assignments and discard each",
        r"assignment satisfying the hypotheses and falsifying the conclusion of any direct",
        r"implication without side conditions. Leave aside the implications requiring",
        r"$X\ne\emptyset$. The following additional exclusions suffice to recover the",
        r"entire projection of the catalogue theory.",
        "",
        *count_table(c, m, direct),
        r"The first exclusion uses path connectedness and the unit of an H-space.",
        r"The second uses translations in a group. A space of at most one point has",
        r"dimension at most one and is homogeneous, giving the next two exclusions.",
        r"For the last, apply the fundamental class argument of \Cref{chap:exclusions}",
        r"to the closed manifold supplied by homogeneity.",
        "",
        r"\begingroup\scriptsize",
        r"\begin{longtable}{@{}r >{\raggedright\arraybackslash}p{4.8cm} >{\raggedright\arraybackslash}p{5.4cm} >{\raggedright\arraybackslash}p{3.2cm}@{}}",
        r"\toprule",
        r"\textbf{\#} & \textbf{Implication (under $\mathrm{CW} \land \mathrm{C} \land \mathrm{Cmp}$)} & \textbf{Theorem name} & \textbf{ID} \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"\textbf{\#} & \textbf{Implication (under $\mathrm{CW} \land \mathrm{C} \land \mathrm{Cmp}$)} & \textbf{Theorem name} & \textbf{ID} \\",
        r"\midrule",
        r"\endhead",
        r"\bottomrule",
        r"\endfoot",
    ]
    for i, t in enumerate(direct, 1):
        tid_s = tex_escape(t.id).replace("-", r"-\allowbreak{}")
        lines.append(f"{i} & {thm_formula(t)} & {tex_escape(t.name)} & \\texttt{{{tid_s}}} \\\\")
    lines += [r"\end{longtable}", r"\endgroup", ""]
    return "\n".join(lines)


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


def load_source_index() -> list[dict]:
    return safe_load_yaml((ROOT / "data" / "sources" / "index.yaml").read_text(encoding="utf-8")) or []


def generate_bib(bib_entries: list[dict]) -> str:
    out = ["% Auto-generated from data/sources/index.yaml"]
    for e in bib_entries:
        eid = e["id"]
        authors = " and ".join(e.get("authors", [])) if isinstance(e.get("authors"), list) else str(e.get("authors", ""))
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


def build_all() -> dict[str, str]:
    c = load_content()
    m = c.slices[STUDY_ID].sparse.manifest
    space_names = {sid: sp.name for sid, sp in c.spaces.items()}

    outputs = {
        "meta.tex": generate_meta(m),
        "summary_tables.tex": generate_summary_tables(c, m),
        "bucket_tables.tex": generate_bucket_tables(c, m),
        "frontier_triage.tex": generate_frontier_triage(c, m),
        "hasse_diagram.tex": generate_hasse_diagram(),
        "appendix_zfc.tex": generate_zfc_appendix(c, m, space_names),
        "appendix_spaces.tex": generate_spaces_appendix(c, m, space_names),
        "appendix_theorems.tex": generate_theorems_appendix(c, m),
    }
    outputs["references.bib"] = generate_bib(cited_entries(
        MONOGRAPH_DIR.name, MONOGRAPH_DIR, ROOT / "monographs" / "preamble.tex", outputs, load_source_index()
    ))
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
