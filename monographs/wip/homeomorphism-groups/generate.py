"""Deterministic generator for data-backed LaTeX tables, diagrams, and appendices
of Topology by Example WIP: Homeomorphism Groups.

Reads data/sources/index.yaml and
the study projection and selected witnesses in content/.
"""
from __future__ import annotations

import argparse
import datetime as dt
import json
import re
import sys
from pathlib import Path

MONOGRAPH_DIR = Path(__file__).resolve().parent
ROOT = MONOGRAPH_DIR.parents[2]
sys.path.insert(0, str(ROOT / "src"))

from topology_by_example.content import load_content, parse_expr, space_requirements
from topology_by_example.monograph_bib import BibliographyError, cited_entries
from topology_by_example.slices import slice_problems
from topology_by_example.sparse_studies import solution_id, solution_ids
from topology_by_example.yaml_load import safe_load_yaml

STUDY_ID = "homeomorphism-groups"
GEN_DIR = MONOGRAPH_DIR / "generated"

PROP_SHORT = {
    # Group 1: Size, algebra, and compact-open topology of Homeo(X)
    "rigid": r"$\mathrm{Rig}$",
    "finite-homeomorphism-group": r"$\mathrm{FinH}$",
    "countable-homeomorphism-group": r"$\mathrm{CntH}$",
    "abelian-homeomorphism-group": r"$\mathrm{AbH}$",
    "torsion-homeomorphism-group": r"$\mathrm{TorH}$",
    "compact-open-homeo-group": r"$\mathrm{COGrp}$",
    # Group 2: Transitivity, orbits, and fixed points
    "homogeneous": r"$\mathrm{Hom}$",
    "bihomogeneous": r"$\mathrm{BiH}$",
    "strongly-2-homogeneous": r"$\mathrm{2Hom}$",
    "uniquely-homogeneous": r"$\mathrm{UHom}$",
    "finitely-many-orbits": r"$\mathrm{FinO}$",
    "open-orbits": r"$\mathrm{OpO}$",
    "homeomorphism-fixed-point-property": r"$\mathrm{HFPP}$",
    # Group 3: Local homogeneity, dense subsets, and groupability
    "strongly-locally-homogeneous": r"$\mathrm{SLH}$",
    "countable-dense-homogeneous": r"$\mathrm{CDH}$",
    "admits-topological-group-structure": r"$\mathrm{Grp}$",
    # Group 4: Standard topological context properties
    "t1": r"$T_1$",
    "t2": r"$T_2$",
    "compact": r"$\mathrm{Cmp}$",
    "connected": r"$\mathrm{C}$",
    "metrizable": r"$\mathrm{Met}$",
    "discrete": r"$\mathrm{Disc}$",
    "finite": r"$\mathrm{Fin}$",
    # Ambient / auxiliary
    "t0": r"$T_0$",
    "subsingleton": r"$|X|\le 1$",
}

PROP_GROUPS = [
    ("Size, algebra, and compact-open topology of Homeo(X)", [
        "rigid", "finite-homeomorphism-group", "countable-homeomorphism-group",
        "abelian-homeomorphism-group", "torsion-homeomorphism-group",
        "compact-open-homeo-group",
    ]),
    ("Transitivity, orbits, and fixed points", [
        "homogeneous", "bihomogeneous", "strongly-2-homogeneous",
        "uniquely-homogeneous", "finitely-many-orbits", "open-orbits",
        "homeomorphism-fixed-point-property",
    ]),
    ("Local homogeneity, dense subsets, and groupability", [
        "strongly-locally-homogeneous", "countable-dense-homogeneous",
        "admits-topological-group-structure",
    ]),
    ("Standard topological context properties", [
        "t1", "t2", "compact", "connected", "metrizable", "discrete", "finite",
    ]),
]

OP_DISPLAY = {
    "sum": r"\oplus",
    "product": r"\times",
    "wedge": r"\vee",
    "countable-power": r"(-)^{\omega}",
    "closed-extension": r"\mathrm{Ext}_{\mathrm{cl}}",
    "cofinite-point": r"\mathrm{Cof}_1",
    "double-cofinite-point": r"\mathrm{Cof}_2",
    "open-extension": r"\mathrm{Ext}_{\mathrm{op}}",
    "one-point-compactification": r"\alpha",
    "uniform-cone": r"\mathrm{Cone}",
    "sierpinski-join": r"\triangleleft",
}


_MATH_SPLIT_RE = re.compile(r"(\$[^$]+\$)")
_UNICODE_MAP = {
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
    "\u21a5": r"$\uparrow$",
    "\u2113": r"$\ell$",
}
_TEX_MATH_TRANS = str.maketrans({u: rep.strip("$") for u, rep in _UNICODE_MAP.items()})
_TEX_TEXT_TRANS = str.maketrans({
    "\\": r"\textbackslash{}",
    "&": r"\&",
    "%": r"\%",
    "#": r"\#",
    "_": r"\_",
    "{": r"\{",
    "}": r"\}",
    "^": r"\textasciicircum{}",
    "~": r"\textasciitilde{}",
    **_UNICODE_MAP,
})


def tex_escape(text: str) -> str:
    if "$" not in text:
        res = text.translate(_TEX_TEXT_TRANS)
    else:
        parts = _MATH_SPLIT_RE.split(text)
        res = "".join(
            part.translate(_TEX_MATH_TRANS if i & 1 else _TEX_TEXT_TRANS)
            for i, part in enumerate(parts)
        )
    assert res.isascii(), f"Non-ASCII remained in tex_escape: {res!r}"
    return res


def lean_code_tex(text: str) -> str:
    s = tex_escape(text)
    s = s.replace("-", r"-\allowbreak{}").replace(".", r".\allowbreak{}")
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
        return rf"\href{{https://topologybyexample.com/problems/{args[0]}.html}}{{{args[0].upper()}}}"
    if op == "sum":
        inner = format_expr_tex(args[0], space_names, False) + r" $\oplus$ " + format_expr_tex(args[1], space_names, False)
        return inner if top else "(" + inner + ")"
    if op == "product":
        inner = format_expr_tex(args[0], space_names, False) + r" $\times$ " + format_expr_tex(args[1], space_names, False)
        return inner if top else "(" + inner + ")"
    if op == "wedge":
        inner = format_expr_tex(args[0], space_names, False) + r" $\vee$ " + format_expr_tex(args[1], space_names, False)
        return inner if top else "(" + inner + ")"
    if op == "sierpinski-join":
        inner = format_expr_tex(args[0], space_names, False) + r" $\triangleleft$ " + format_expr_tex(args[1], space_names, False)
        return inner if top else "(" + inner + ")"
    sym = OP_DISPLAY.get(op, rf"\text{{{tex_escape(op)}}}")
    inner = ", ".join(format_expr_tex(a, space_names, True) for a in args)
    return f"${sym}$({inner})"


def generate_meta(m: dict, n_open: int) -> str:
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
    n_direct = sum(solution_id(w["recipe"]) is not None for w in m["witnesses"])
    n_solutions = sum(bool(solution_ids(w["recipe"])) for w in m["witnesses"])
    return "\n".join([
        "% Auto-generated from monograph.yaml and the projected study",
        f"\\newcommand{{\\MonographSeriesHeader}}{{{series} --- Work in Progress}}",
        f"\\newcommand{{\\MonographFullTitle}}{{{series} (WIP): {title}}}",
        f"\\newcommand{{\\MonographTitle}}{{{title}}}",
        f"\\newcommand{{\\MonographSubtitle}}{{{subtitle}}}",
        f"\\newcommand{{\\MonographVersion}}{{{version}}}",
        f"\\newcommand{{\\MonographDate}}{{{date_fmt}}}",
        f"\\newcommand{{\\MonographYear}}{{{date_obj.year}}}",
        f"\\newcommand{{\\HomeoCandCount}}{{{n_cands:,}}}",
        f"\\newcommand{{\\HomeoZfcCount}}{{{n_zfc:,}}}",
        f"\\newcommand{{\\HomeoConstructionCount}}{{{n_zfc - n_solutions:,}}}",
        f"\\newcommand{{\\HomeoSolutionCount}}{{{n_solutions:,}}}",
        f"\\newcommand{{\\HomeoDirectCount}}{{{n_direct:,}}}",
        f"\\newcommand{{\\HomeoNestedCount}}{{{n_solutions - n_direct:,}}}",
        f"\\newcommand{{\\HomeoOpenCount}}{{{n_open:,}}}",
        f"\\newcommand{{\\HomeoUnassignedCount}}{{{n_unres - n_open:,}}}",
        f"\\newcommand{{\\HomeoUnresCount}}{{{n_unres:,}}}",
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
        r"\caption{Current status of the 23-property homeomorphism groups classification (ambient hypothesis $T_0$, total space $2^{23} = 8{,}388{,}608$ truth assignments).}",
        r"\label{tab:homeo-status}",
        r"\begin{tabular}{@{}lrr@{}}",
        r"\toprule",
        r"Category & Profiles & Share of candidates \\",
        r"\midrule",
        f"Candidate cover (after $\\ZFC$ exclusion theorems) & {n_cands:,} & 100.0\\% \\\\",
        f"Realised in $\\ZFC$ (verified by replay) & {n_zfc:,} & {100.0 * n_zfc / n_cands:.2f}\\% \\\\",
        f"Remaining unresolved candidates & {n_unres:,} & {100.0 * n_unres / n_cands:.2f}\\% \\\\",
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
        "",
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{Per-property distribution across the " + f"{n_cands:,}" + r" candidates and " + f"{n_zfc:,}" + r" verified $\ZFC$ witnesses.}",
        r"\label{tab:homeo-property-coverage}",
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
        "% Auto-generated implication Hasse diagrams for homeomorphism group properties",
        r"\begin{figure}[htbp]",
        r"\centering",
        r"\begin{tikzpicture}[",
        r"  node distance=0.85cm and 1.10cm,",
        r"  prop/.style={draw=linknavy!65, fill=boxbg, rounded corners=2pt, inner sep=3.2pt, font=\scriptsize\sffamily, align=center},",
        r"  arr/.style={-{Stealth[length=2.1mm]}, thick, linknavy!80}",
        r"]",
        r"  % Row 1: Group size & algebra",
        r"  \node[prop] (rig) {$\mathrm{Rig}$};",
        r"  \node[prop, right=of rig] (finh) {$\mathrm{FinH}$};",
        r"  \node[prop, right=of finh] (cnth) {$\mathrm{CntH}$};",
        r"  \node[prop, above=0.75cm of finh] (abh) {$\mathrm{AbH}$};",
        r"  \node[prop, below=0.75cm of finh] (torh) {$\mathrm{TorH}$};",
        r"  \node[prop, right=of cnth] (cogrp) {$\mathrm{COGrp}$};",
        r"  % Row 2: Transitivity & orbits",
        r"  \node[prop, below=1.65cm of rig] (uhom) {$\mathrm{UHom}$};",
        r"  \node[prop, right=of uhom] (twohom) {$\mathrm{2Hom}$};",
        r"  \node[prop, right=of twohom] (bih) {$\mathrm{BiH}$};",
        r"  \node[prop, right=of bih] (hom) {$\mathrm{Hom}$};",
        r"  \node[prop, right=of hom] (fino) {$\mathrm{FinO}$};",
        r"  \node[prop, above=0.75cm of bih] (grp) {$\mathrm{Grp}$};",
        r"  \node[prop, below=0.75cm of hom] (opo) {$\mathrm{OpO}$};",
        r"  \node[prop, left=of opo] (slh) {$\mathrm{SLH}$};",
        r"  % Row 3: Context",
        r"  \node[prop, below=1.65cm of uhom] (fin) {$\mathrm{Fin}$};",
        r"  \node[prop, right=of fin] (cmp) {$\mathrm{Cmp}$};",
        r"  \node[prop, right=of cmp] (disc) {$\mathrm{Disc}$};",
        r"  \node[prop, right=of disc] (met) {$\mathrm{Met}$};",
        r"  \node[prop, right=of met] (t2) {$T_2$};",
        r"  \node[prop, right=of t2] (t1) {$T_1$};",
        r"  \draw[arr] (rig) -- (finh);",
        r"  \draw[arr] (finh) -- (cnth);",
        r"  \draw[arr] (rig) -- (abh);",
        r"  \draw[arr] (finh) -- (torh);",
        r"  \draw[arr] (fin) -- (cmp);",
        r"  \draw[arr] (disc) -- (met);",
        r"  \draw[arr] (met) -- (t2);",
        r"  \draw[arr] (t2) -- (t1);",
        r"  \draw[arr] (twohom) -- (bih);",
        r"  \draw[arr] (grp) -- (bih);",
        r"  \draw[arr] (bih) -- (hom);",
        r"  \draw[arr] (uhom) to[bend right=18] (hom);",
        r"  \draw[arr] (hom) -- (fino);",
        r"  \draw[arr] (hom) -- (opo);",
        r"  \draw[arr] (slh) -- (opo);",
        r"  \draw[arr] (fin) to[bend left=22] (finh);",
        r"  \draw[arr] (fin) to[bend right=15] (fino);",
        r"\end{tikzpicture}",
        r"\caption{Selected principal implications among the algebraic, transitivity, orbit, and standard topological properties under the ambient $T_0$ hypothesis (conditional implications such as $\mathrm{Cmp} \land T_2 \Rightarrow \mathrm{COGrp}$ and $\mathrm{SLH} \land \mathrm{C} \Rightarrow \mathrm{Hom}$ are discussed in \Cref{chap:exclusions}).}",
        r"\label{fig:homeo-hasse}",
        r"\end{figure}",
        "",
    ])


def generate_bucket_tables(c, m) -> str:
    props = m["properties"]
    idx = {p: i for i, p in enumerate(props)}
    cands = m["candidate_patterns"]
    wits = [w["pattern"] for w in m["witnesses"]]

    def render_table(caption: str, label: str, rows: list[tuple[str, object]]) -> list[str]:
        if any(sum(test(p) for _, test in rows) != 1 for p in cands):
            raise ValueError(f"{label} does not partition the candidates")
        out = [
            r"\begin{table}[htbp]",
            r"\centering",
            f"\\caption{{{caption}}}",
            f"\\label{{{label}}}",
            r"\footnotesize",
            r"\setlength{\tabcolsep}{4pt}",
            r"\begin{tabular}{@{}l r r r r@{}}",
            r"\toprule",
            r"Stratum & Candidates & $\ZFC$ witnesses & Unresolved & Share realised \\",
            r"\midrule",
        ]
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

    size_rows = [
        (r"Rigid ($\mathrm{Rig}$)", lambda p: p[idx["rigid"]] == "1"),
        (r"Finite non-rigid, abelian ($\mathrm{FinH} \land \neg\mathrm{Rig} \land \mathrm{AbH}$)", lambda p: p[idx["finite-homeomorphism-group"]] == "1" and p[idx["rigid"]] == "0" and p[idx["abelian-homeomorphism-group"]] == "1"),
        (r"Finite non-abelian ($\mathrm{FinH} \land \neg\mathrm{AbH}$)", lambda p: p[idx["finite-homeomorphism-group"]] == "1" and p[idx["abelian-homeomorphism-group"]] == "0"),
        (r"Countably infinite ($\mathrm{CntH} \land \neg\mathrm{FinH}$)", lambda p: p[idx["countable-homeomorphism-group"]] == "1" and p[idx["finite-homeomorphism-group"]] == "0"),
        (r"Uncountable, abelian or torsion ($\neg\mathrm{CntH} \land (\mathrm{AbH} \lor \mathrm{TorH})$)", lambda p: p[idx["countable-homeomorphism-group"]] == "0" and (p[idx["abelian-homeomorphism-group"]] == "1" or p[idx["torsion-homeomorphism-group"]] == "1")),
        (r"Uncountable, non-abelian, non-torsion ($\neg\mathrm{CntH} \land \neg\mathrm{AbH} \land \neg\mathrm{TorH}$)", lambda p: p[idx["countable-homeomorphism-group"]] == "0" and p[idx["abelian-homeomorphism-group"]] == "0" and p[idx["torsion-homeomorphism-group"]] == "0"),
    ]
    trans_rows = [
        (r"Uniquely homogeneous ($\mathrm{UHom}$)", lambda p: p[idx["uniquely-homogeneous"]] == "1"),
        (r"Strongly 2-homogeneous, non-$\mathrm{UHom}$ ($\mathrm{2Hom} \land \neg\mathrm{UHom}$)", lambda p: p[idx["strongly-2-homogeneous"]] == "1" and p[idx["uniquely-homogeneous"]] == "0"),
        (r"Bihomogeneous, non-$\mathrm{2Hom}$, non-$\mathrm{UHom}$", lambda p: p[idx["bihomogeneous"]] == "1" and p[idx["strongly-2-homogeneous"]] == "0" and p[idx["uniquely-homogeneous"]] == "0"),
        (r"Homogeneous, non-bihomogeneous, non-$\mathrm{UHom}$", lambda p: p[idx["homogeneous"]] == "1" and p[idx["bihomogeneous"]] == "0" and p[idx["uniquely-homogeneous"]] == "0"),
        (r"Non-homogeneous, finitely many orbits ($\neg\mathrm{Hom} \land \mathrm{FinO}$)", lambda p: p[idx["homogeneous"]] == "0" and p[idx["finitely-many-orbits"]] == "1"),
        (r"Infinitely many orbits ($\neg\mathrm{FinO}$)", lambda p: p[idx["finitely-many-orbits"]] == "0"),
    ]
    sep_rows = [
        (r"Finite $T_0$ ($\mathrm{Fin}$)", lambda p: p[idx["finite"]] == "1"),
        (r"Infinite metrizable ($\mathrm{Met} \land \neg\mathrm{Fin}$)", lambda p: p[idx["metrizable"]] == "1" and p[idx["finite"]] == "0"),
        (r"Infinite Hausdorff, non-metrizable ($T_2 \land \neg\mathrm{Met}$)", lambda p: p[idx["t2"]] == "1" and p[idx["metrizable"]] == "0"),
        (r"Infinite $T_1$, non-Hausdorff ($T_1 \land \neg T_2$)", lambda p: p[idx["t1"]] == "1" and p[idx["t2"]] == "0"),
        (r"Infinite $T_0$, non-$T_1$ ($\neg T_1 \land \neg\mathrm{Fin}$)", lambda p: p[idx["t1"]] == "0" and p[idx["finite"]] == "0"),
    ]

    lines = ["% Auto-generated structural stratum tables"]
    lines += render_table(
        "Partition of the candidate cover and verified $\\ZFC$ witnesses by size and algebraic structure of $\\Homeo(X)$.",
        "tab:homeo-size-strata",
        size_rows,
    )
    lines += render_table(
        "Partition of the candidate cover and verified $\\ZFC$ witnesses by transitivity and orbit structure.",
        "tab:homeo-trans-strata",
        trans_rows,
    )
    lines += render_table(
        "Partition of the candidate cover and verified $\\ZFC$ witnesses by ambient separation and metrizability.",
        "tab:homeo-sep-strata",
        sep_rows,
    )
    return "\n".join(lines)


def generate_frontier_triage(m) -> str:
    props = m["properties"]
    idx = {p: i for i, p in enumerate(props)}
    wit_set = {w["pattern"] for w in m["witnesses"]}
    unres = [p for p in m["candidate_patterns"] if p not in wit_set]
    n_unres = len(unres)

    buckets = [
        (
            r"Finite $T_0$ ($\mathrm{Fin}$)",
            r"Finite poset automorphism calculus (Thornton)",
            lambda p: p[idx["finite"]] == "1",
        ),
        (
            r"Uniquely homogeneous ($\mathrm{UHom}$)",
            r"Sharply transitive $T_2$ / non-abelian $\Homeo(X)$",
            lambda p: p[idx["uniquely-homogeneous"]] == "1",
        ),
        (
            r"Strongly 2-homogeneous ($\mathrm{2Hom}$)",
            r"2-transitive spaces, $\mathrm{SLH}$ vs.\ $\mathrm{CDH}$, $\mathrm{COGrp}$",
            lambda p: p[idx["strongly-2-homogeneous"]] == "1",
        ),
        (
            r"Homogeneous, non-bihomogeneous ($\mathrm{Hom} \land \neg\mathrm{BiH}$)",
            r"Kuperberg continuum and non-$T_2$ order topologies",
            lambda p: p[idx["homogeneous"]] == "1" and p[idx["bihomogeneous"]] == "0",
        ),
        (
            r"Other homogeneous ($\mathrm{Hom}$)",
            r"Bihomogeneous continua, solenoids, non-metrizable groups",
            lambda p: p[idx["homogeneous"]] == "1",
        ),
        (
            r"Rigid infinite ($\mathrm{Rig} \land \neg\mathrm{Fin}$)",
            r"Rigid continua, non-metrizable $T_2$, non-$T_1$ spaces",
            lambda p: p[idx["rigid"]] == "1",
        ),
        (
            r"Finite or countable non-rigid $\Homeo(X)$ ($\mathrm{CntH}$)",
            r"de Groot representation, $\mathbb{Z}$- and $G$-symmetric continua",
            lambda p: p[idx["countable-homeomorphism-group"]] == "1",
        ),
        (
            r"Uncountable abelian or torsion $\Homeo(X)$",
            r"Infinite abelian and periodic homeomorphism groups",
            lambda p: p[idx["abelian-homeomorphism-group"]] == "1" or p[idx["torsion-homeomorphism-group"]] == "1",
        ),
        (
            r"Uncountable non-$\mathrm{Hom}$ with $\mathrm{FinO}$ or $\mathrm{OpO}$",
            r"Manifolds with boundary, open-orbit sums, SLH unions",
            lambda p: p[idx["finitely-many-orbits"]] == "1" or p[idx["open-orbits"]] == "1",
        ),
        (
            r"Residual metrizable ($\mathrm{Met}$)",
            r"General metrizable sums, products, and $\mathrm{HFPP}$",
            lambda p: p[idx["metrizable"]] == "1",
        ),
        (
            r"Residual non-metrizable $T_2$ ($T_2 \land \neg\mathrm{Met}$)",
            r"Non-metrizable compacta, long lines, Stone--Cech spaces",
            lambda p: p[idx["t2"]] == "1",
        ),
        (
            r"Residual non-Hausdorff $T_0$ ($\neg T_2$)",
            r"Alexandroff posets, cofinite/cocountable variants, extensions",
            lambda p: True,
        ),
    ]

    lines = [
        "% Auto-generated disjoint frontier triage of all unresolved candidates",
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{Disjoint priority triage partitioning all " + f"{n_unres:,}" + r" remaining unresolved homeomorphism-group profiles (each profile is assigned to the first matching row).}",
        r"\label{tab:homeo-frontier-triage}",
        r"\scriptsize",
        r"\begin{tabular}{@{}l l r r@{}}",
        r"\toprule",
        r"Priority sector & Mathematical frontier & Unresolved & Share \\",
        r"\midrule",
    ]
    rem = list(unres)
    tot = 0
    for label, frontier, fn in buckets:
        matched = [p for p in rem if fn(p)]
        rem = [p for p in rem if not fn(p)]
        cnt = len(matched)
        tot += cnt
        pct = f"{100.0 * cnt / n_unres:.1f}\\%" if n_unres else "---"
        lines.append(f"{label} & {frontier} & {cnt:,} & {pct} \\\\")
    assert tot == n_unres and not rem, f"Triage partition mismatch: {tot} != {n_unres}"
    lines += [
        r"\midrule",
        f"Total unresolved candidates & Disjoint cover of frontier & {tot:,} & 100.0\\% \\\\",
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
        "",
    ]
    return "\n".join(lines)


def generate_zfc_appendix(c, m, space_names) -> str:
    witnesses = m["witnesses"]
    lines = [
        "% Auto-generated ZFC witness table",
        f"This appendix lists all {len(witnesses)} $\\ZFC$-verified $T_0$ homeomorphism-group profiles in this study. A linked number stands for a space supplied by a proved existence theorem. In a sum or product its properties apply to the indicated factor. Each 23-bit string records truth values in the canonical property order of Table~\\ref{{tab:homeo-property-coverage}}, grouped into the four thematic blocks ($6 + 7 + 3 + 7$).",
        "",
        r"\begingroup\scriptsize",
        r"\begin{longtable}{@{}r l >{\raggedright\arraybackslash}p{6.2cm}@{}}",
        r"\toprule",
        r"\textbf{\#} & \textbf{23-bit profile} & \textbf{Verified witness} \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"\textbf{\#} & \textbf{23-bit profile} & \textbf{Verified witness} \\",
        r"\midrule",
        r"\endhead",
        r"\bottomrule",
        r"\endfoot",
    ]
    for i, w in enumerate(witnesses, 1):
        pat = w["pattern"]
        grouped = f"{pat[:6]}\\,{pat[6:13]}\\,{pat[13:16]}\\,{pat[16:]}"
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
        f"This appendix lists the {len(all_spaces)} named spaces used in the explicit $\\ZFC$ constructions, with Lean~4 carrier types where available and otherwise the identifiers of the constructions. Ingredients need not themselves satisfy $T_0$.",
        "",
        r"\begingroup\scriptsize",
        r"\begin{longtable}{@{}r >{\raggedright\arraybackslash}p{5.2cm} l >{\raggedright\arraybackslash}p{5.5cm}@{}}",
        r"\toprule",
        r"\textbf{\#} & \textbf{Space} & \textbf{Axioms} & \textbf{Carrier or construction ID} \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"\textbf{\#} & \textbf{Space} & \textbf{Axioms} & \textbf{Carrier or construction ID} \\",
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


def generate_theorems_appendix(c, m) -> str:
    props = m["properties"]
    ambient = set(m.get("ambient") or ())
    allowed = set(props) | ambient

    direct = []
    for tid, t in sorted(c.theorems.items()):
        if not t.zfc or not t.unconditional or t.status != "lean" or t.kind != "implication":
            continue
        lits = list(t.hypotheses) + ([t.conclusion] if t.conclusion is not None else [])
        if all(p in allowed for p, _ in lits) and any(p in props for p, _ in lits):
            if any(p in ambient and not v for p, v in t.hypotheses):
                continue
            direct.append(t)

    def lit_tex(p: str, v: bool) -> str:
        sym = PROP_SHORT.get(p, tex_escape(p))
        return sym if v else r"$\neg$" + sym

    def thm_formula(t) -> str:
        non_amb = [(p, v) for p, v in t.hypotheses if p not in ambient]
        if not non_amb:
            hyps = r"$T_0$"
        else:
            hyps = " $\\land$ ".join(lit_tex(p, v) for p, v in non_amb)
        if t.conclusion is None:
            return f"{hyps} $\\Rightarrow \\bot$"
        return f"{hyps} $\\Rightarrow$ {lit_tex(*t.conclusion)}"

    lines = [
        "% Auto-generated exclusion theorem list",
        f"Under the ambient $T_0$ hypothesis, the verified implications and further exclusions restrict all $T_0$ spaces to {len(m['candidate_patterns']):,} candidate combinations after SAT projection. The table below lists all {len(direct)} unconditional catalogue implications stated directly within the 23 study properties and ambient $T_0$ (additional multi-step exclusions pass through auxiliary properties such as subsingleton, path connectedness, total disconnectedness, separability, and local compactness).",
        "",
        r"\begingroup\scriptsize",
        r"\begin{longtable}{@{}r >{\raggedright\arraybackslash}p{4.8cm} >{\raggedright\arraybackslash}p{5.4cm} >{\raggedright\arraybackslash}p{3.2cm}@{}}",
        r"\toprule",
        r"\textbf{\#} & \textbf{Implication (under $T_0$)} & \textbf{Theorem name} & \textbf{ID} \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"\textbf{\#} & \textbf{Implication (under $T_0$)} & \textbf{Theorem name} & \textbf{ID} \\",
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


def generate_questions(study, content, gap: set[str]) -> str:
    directory = ROOT / "notes/homeomorphism-groups-study"
    records = json.loads((directory / "obstructions.json").read_text())
    followups = json.loads((directory / "refinements.json").read_text())
    page = "homeomorphism-groups-after-punctures"
    records.extend(dict(q, page=page, number=i) for i, q in enumerate(followups, 1))
    pages = set(slice_problems(content, study))
    gap_bits = [(w, int(w, 2)) for w in gap]
    nbits = len(study.properties)
    covered = set()
    counts = []
    for q in records:
        pattern = q["pattern"]
        signed = tuple((p, b == "1") for p, b in zip(study.properties, pattern, strict=True) if b != "?")
        pages.remove((q["page"], signed))
        mask = req = 0
        for i, b in enumerate(pattern):
            if b != "?":
                bit = 1 << (nbits - 1 - i)
                mask |= bit
                if b == "1":
                    req |= bit
        hits = [w for w, bits in gap_bits if (bits & mask) == req]
        covered.update(hits)
        if "id" in q:
            label = q["id"]
            slug = label.lower()
        else:
            label = f"Further {q['number']}"
            slug = page
        counts.append((label, slug, signed, len(hits)))
    if pages or covered != gap:
        raise ValueError("incomplete question index")
    lines = [
        r"\begingroup\small",
        r"\begin{longtable}{@{}l >{\raggedright\arraybackslash}p{8.5cm} r@{}}",
        r"\toprule",
        r"Question & Required properties of a $\Tzero$ space & Profiles \\",
        r"\midrule\endhead",
        r"\bottomrule\endfoot",
    ]
    for label, slug, signed, number in counts:
        link = rf"\href{{https://topologybyexample.com/problems/{slug}.html}}{{{label}}}"
        text = ", ".join(PROP_SHORT[p] if v else r"$\neg " + PROP_SHORT[p][1:] for p, v in signed)
        lines.append(rf"{link} & {text} & {number} \\")
    return "\n".join([*lines, r"\end{longtable}", r"\endgroup", ""])


def build_all() -> dict[str, str]:
    c = load_content()
    m = c.slices[STUDY_ID].sparse.manifest
    if list(m["properties"]) != [p for _, group in PROP_GROUPS for p in group]:
        raise ValueError("profile order differs from the printed property order")
    candidates = set(m["candidate_patterns"])
    witnesses = {w["pattern"] for w in m["witnesses"]}
    if len(candidates) != len(m["candidate_patterns"]) or len(witnesses) != len(m["witnesses"]):
        raise ValueError("duplicate study profile")
    if not witnesses <= candidates:
        raise ValueError("witness outside the projected study")
    study = c.slices[STUDY_ID]
    idx = {p: i for i, p in enumerate(study.properties)}
    nbits = len(study.properties)
    cand_bits = [(w, int(w, 2)) for w in candidates]
    # A single profile can bear on more than one question.
    opened = set()
    for pid, literals in slice_problems(c, study):
        mask = req = 0
        for p, v in literals:
            bit = 1 << (nbits - 1 - idx[p])
            mask |= bit
            if v:
                req |= bit
        words = [w for w, bits in cand_bits if (bits & mask) == req]
        if not words or any(w in witnesses for w in words):
            raise ValueError(f"question {pid} is excluded or already witnessed")
        opened.update(words)
    if opened != candidates - witnesses:
        raise ValueError("unassigned homeomorphism profile")
    space_names = {sid: sp.name for sid, sp in c.spaces.items()}

    outputs = {
        "meta.tex": generate_meta(m, len(opened)),
        "summary_tables.tex": generate_summary_tables(c, m),
        "bucket_tables.tex": generate_bucket_tables(c, m),
        "question_index.tex": generate_questions(study, c, opened),
        "frontier_triage.tex": generate_frontier_triage(m),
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
