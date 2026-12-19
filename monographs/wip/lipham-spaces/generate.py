"""Deterministic generator for data-backed LaTeX tables, diagrams, and appendices
of Topology by Example WIP: Lipham Spaces.

Reads canonical data from content/, data/sources/index.yaml, and
content/certificates/lipham-spaces/witnesses.json.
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

from topology_by_example.content import axiom_closure, load_content, parse_expr, space_requirements
from topology_by_example.monograph_bib import BibliographyError, cited_entries
from topology_by_example.sparse_studies import conditional_refutations, conditional_witnesses
from topology_by_example.yaml_load import safe_load_yaml

STUDY_ID = "lipham-spaces"
GEN_DIR = MONOGRAPH_DIR / "generated"

PROP_SHORT = {
    # Separation (5)
    "t2": r"$T_2$",
    "regular": r"$T_3$",
    "completely-regular": r"$T_{3\frac{1}{2}}$",
    "normal": r"$T_4$",
    "perfectly-normal": r"$T_6$",
    # Countability & metrizability (5)
    "first-countable": r"$1\mathrm{C}$",
    "separable": r"$\mathrm{Sep}$",
    "second-countable": r"$2\mathrm{C}$",
    "metrizable": r"$\mathrm{Met}$",
    "completely-metrizable": r"$\mathrm{CM}$",
    # Covering, Baire & dispersion (4)
    "lindelof": r"$\mathrm{Lind}$",
    "paracompact": r"$\mathrm{Para}$",
    "baire": r"$\mathrm{Baire}$",
    "has-countable-dispersion-set": r"$\mathrm{CDS}$",
    # Compactness & local structure (3)
    "compact": r"$\mathrm{Cmp}$",
    "sigma-compact": r"$\sigma\mathrm{C}$",
    "locally-connected": r"$\mathrm{LC}$",
    # Symmetry (2)
    "homogeneous": r"$\mathrm{Hom}$",
    "countable-dense-homogeneous": r"$\mathrm{CDH}$",
    # Ambient
    "nondegenerate": r"$|X|>1$",
    "t1": r"$T_1$",
    "biconnected": r"$\mathrm{Bic}$",
    "dispersion-free": r"$\neg\mathrm{Disp}$",
}

PROP_GROUPS = [
    ("Separation ladder", [
        "t2", "regular", "completely-regular", "normal", "perfectly-normal",
    ]),
    ("Countability and metrizability", [
        "first-countable", "separable", "second-countable", "metrizable", "completely-metrizable",
    ]),
    ("Covering, Baire category, and dispersion sets", [
        "lindelof", "paracompact", "baire", "has-countable-dispersion-set",
    ]),
    ("Compactness and local connectedness", [
        "compact", "sigma-compact", "locally-connected",
    ]),
    ("Homogeneity and symmetry", [
        "homogeneous", "countable-dense-homogeneous",
    ]),
]

OP_DISPLAY = {
    "sharp-amalgam-bouquet": r"A^{\sharp}",
    "sharp-countable-metric-bridge-bouquet": r"M_c^{\sharp}",
    "sharp-uniform-metric-bridge-bouquet": r"M_u^{\sharp}",
    "sum": r"\oplus",
    "product": r"\times",
    "wedge": r"\vee",
    "countable-power": r"(-)^{\omega}",
    "closed-extension": r"\mathrm{Ext}_{\mathrm{cl}}",
    "open-extension": r"\mathrm{Ext}_{\mathrm{op}}",
    "one-point-compactification": r"\alpha",
}


def tex_escape(text: str) -> str:
    parts = re.split(r"(\$[^$]+\$)", text)
    out = []
    unicode_map = {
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
    for i, part in enumerate(parts):
        if i % 2 == 1:
            for u, rep in unicode_map.items():
                if u in part:
                    part = part.replace(u, rep.strip("$"))
            out.append(part)
        else:
            s = part
            s = s.replace("\\", r"\textbackslash{}")
            s = s.replace("&", r"\&").replace("%", r"\%").replace("#", r"\#")
            s = s.replace("_", r"\_").replace("{", r"\{").replace("}", r"\}")
            s = s.replace("^", r"\textasciicircum{}").replace("~", r"\textasciitilde{}")
            for u, rep in unicode_map.items():
                s = s.replace(u, rep)
            out.append(s)
    res = "".join(out)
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
    props = m["properties"]
    idx = {p: i for i, p in enumerate(props)}
    n_polish = sum(
        1 for p in m["candidate_patterns"]
        if p[idx["completely-metrizable"]] == "1" and p[idx["separable"]] == "1"
    )
    return "\n".join([
        "% Auto-generated from monograph.yaml and manifest.json",
        f"\\newcommand{{\\MonographSeriesHeader}}{{{series} --- Work in Progress}}",
        f"\\newcommand{{\\MonographFullTitle}}{{{series} (WIP): {title}}}",
        f"\\newcommand{{\\MonographTitle}}{{{title}}}",
        f"\\newcommand{{\\MonographSubtitle}}{{{subtitle}}}",
        f"\\newcommand{{\\MonographVersion}}{{{version}}}",
        f"\\newcommand{{\\MonographDate}}{{{date_fmt}}}",
        f"\\newcommand{{\\MonographYear}}{{{date_obj.year}}}",
        f"\\newcommand{{\\LipCandCount}}{{{n_cands:,}}}",
        f"\\newcommand{{\\LipZfcCount}}{{{n_zfc:,}}}",
        f"\\newcommand{{\\LipUnresCount}}{{{n_unres:,}}}",
        f"\\newcommand{{\\LipPolishCandCount}}{{{n_polish:,}}}",
        "",
    ])


def generate_summary_tables(c, m) -> str:
    props = m["properties"]
    cands = m["candidate_patterns"]
    zfc_set = {w["pattern"] for w in m["witnesses"]}
    n_cands = len(cands)
    n_zfc = len(zfc_set)
    study = c.slices[STUDY_ID]
    assumptions = axiom_closure(c, [
        "diamond", "diamond-for-stationary-systems", "gch",
        "no-measurable-cardinals", "vidnyanszky-coanalytic-induction",
    ])

    def applicable(entries, hypotheses):
        return {row for row, results in entries.items()
                if any(set(hypotheses(result)) <= assumptions for result in results)}

    unconditional = set(study.sparse.witnesses)
    extra = applicable(conditional_witnesses(c, study), lambda w: w.requires) - unconditional
    excluded = applicable(conditional_refutations(c, study), lambda r: r.axioms)
    if excluded & (unconditional | extra):
        raise ValueError("Incompatible Lipham witness and exclusion under V=L")
    remaining = set(study.sparse.candidates) - unconditional - extra - excluded

    def summary_row(label, count):
        return rf"{label} & {count:,} & {100 * count / n_cands:.2f}\% \\"

    lines = [
        "% Auto-generated summary and per-property coverage tables",
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{Current status of the 19-property Lipham spaces classification (ambient hypothesis: nondegenerate, $T_1$, biconnected, dispersion-free; total Boolean space $2^{19} = 524{,}288$ truth assignments).}",
        r"\label{tab:lip-status}",
        r"\begin{tabular}{@{}lrr@{}}",
        r"\toprule",
        r"Category & Profiles & Share of candidates \\",
        r"\midrule",
        f"Candidate cover (after $\\ZFC$ exclusion theorems) & {n_cands:,} & 100.0\\% \\\\",
        summary_row(r"Realised in $\ZFC$", n_zfc),
        summary_row(r"Further examples under $V=L$", len(extra)),
        summary_row(r"Excluded under $V=L$", len(excluded)),
        summary_row(r"Unresolved under $V=L$", len(remaining)),
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
        "",
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{Per-property distribution across the " + f"{n_cands:,}" + r" candidates and " + f"{n_zfc:,}" + r" verified $\ZFC$ witnesses.}",
        r"\label{tab:lip-property-coverage}",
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
        "% Auto-generated implication Hasse diagram for Lipham space properties",
        r"\begin{figure}[htbp]",
        r"\centering",
        r"\begin{tikzpicture}[",
        r"  node distance=0.82cm and 0.95cm,",
        r"  prop/.style={draw=linknavy!65, fill=boxbg, rounded corners=2pt, inner sep=3.2pt, font=\scriptsize\sffamily, align=center},",
        r"  arr/.style={-{Stealth[length=2.1mm]}, thick, linknavy!80}",
        r"]",
        r"  % Row 1: Separation ladder",
        r"  \node[prop] (cm) {$\mathrm{CM}$};",
        r"  \node[prop, right=of cm] (met) {$\mathrm{Met}$};",
        r"  \node[prop, right=of met] (t6) {$T_6$};",
        r"  \node[prop, right=of t6] (t4) {$T_4$};",
        r"  \node[prop, right=of t4] (t35) {$T_{3\frac{1}{2}}$};",
        r"  \node[prop, right=of t35] (t3) {$T_3$};",
        r"  \node[prop, right=of t3] (t2) {$T_2$};",
        r"  % Row 2: Countability & covering",
        r"  \node[prop, below=1.2cm of cm] (baire) {$\mathrm{Baire}$};",
        r"  \node[prop, right=of baire] (c1) {$1\mathrm{C}$};",
        r"  \node[prop, right=of c1] (c2) {$2\mathrm{C}$};",
        r"  \node[prop, right=of c2] (sep) {$\mathrm{Sep}$};",
        r"  \node[prop, right=of sep] (lind) {$\mathrm{Lind}$};",
        r"  \node[prop, right=of lind] (para) {$\mathrm{Para}$};",
        r"  % Row 3: Compactness & symmetry",
        r"  \node[prop, below=1.2cm of baire] (cmp) {$\mathrm{Cmp}$};",
        r"  \node[prop, right=of cmp] (sigc) {$\sigma\mathrm{C}$};",
        r"  \node[prop, right=of sigc] (lc) {$\mathrm{LC}$};",
        r"  \node[prop, right=of lc] (cds) {$\mathrm{CDS}$};",
        r"  \node[prop, right=of cds] (cdh) {$\mathrm{CDH}$};",
        r"  \node[prop, right=of cdh] (hom) {$\mathrm{Hom}$};",
        r"  % Edges",
        r"  \draw[arr] (cm) -- (met);",
        r"  \draw[arr] (met) -- (t6);",
        r"  \draw[arr] (t6) -- (t4);",
        r"  \draw[arr] (t4) -- (t35);",
        r"  \draw[arr] (t35) -- (t3);",
        r"  \draw[arr] (t3) -- (t2);",
        r"  \draw[arr] (cm) -- (baire);",
        r"  \draw[arr] (met) -- (c1);",
        r"  \draw[arr] (met) to[bend left=14] (para);",
        r"  \draw[arr] (c2) -- (c1);",
        r"  \draw[arr] (c2) -- (sep);",
        r"  \draw[arr] (c2) to[bend right=16] (lind);",
        r"  \draw[arr] (cmp) -- (sigc);",
        r"  \draw[arr] (sigc) to[bend right=14] (lind);",
        r"  \draw[arr] (cmp) to[bend right=24] (para);",
        r"  \draw[arr] (cdh) -- (hom);",
        r"\end{tikzpicture}",
        r"\caption{Selected principal positive implications among the nineteen properties under the ambient Lipham-space hypothesis. Key negative obstructions---including $T_2 \Rightarrow \neg\mathrm{Cmp}$, $T_2 \Rightarrow \neg\mathrm{LC}$, and $T_4 \Rightarrow \neg\sigma\mathrm{C}$---are detailed in \Cref{chap:exclusions}.}",
        r"\label{fig:lip-hasse}",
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
            r"Stratum & Candidates & $\ZFC$ witnesses & No $\ZFC$ witness & Share realised \\",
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

    sep_rows = [
        (r"Non-Hausdorff ($\neg T_2$)", lambda p: p[idx["t2"]] == "0"),
        (r"Hausdorff, non-regular ($T_2 \land \neg T_3$)", lambda p: p[idx["t2"]] == "1" and p[idx["regular"]] == "0"),
        (r"Regular, non-Tychonoff ($T_3 \land \neg T_{3\frac{1}{2}}$)", lambda p: p[idx["regular"]] == "1" and p[idx["completely-regular"]] == "0"),
        (r"Tychonoff, non-normal ($T_{3\frac{1}{2}} \land \neg T_4$)", lambda p: p[idx["completely-regular"]] == "1" and p[idx["normal"]] == "0"),
        (r"Normal, non-perfectly-normal ($T_4 \land \neg T_6$)", lambda p: p[idx["normal"]] == "1" and p[idx["perfectly-normal"]] == "0"),
        (r"Perfectly normal, non-metrizable ($T_6 \land \neg\mathrm{Met}$)", lambda p: p[idx["perfectly-normal"]] == "1" and p[idx["metrizable"]] == "0"),
        (r"Metrizable, non-Polish ($\mathrm{Met} \land \neg(\mathrm{CM}\land\mathrm{Sep})$)", lambda p: p[idx["metrizable"]] == "1" and not (p[idx["completely-metrizable"]] == "1" and p[idx["separable"]] == "1")),
        (r"Polish ($\mathrm{CM} \land \mathrm{Sep}$)", lambda p: p[idx["completely-metrizable"]] == "1" and p[idx["separable"]] == "1"),
    ]
    met_rows = [
        (r"Polish Lipham ($\mathrm{CM} \land \mathrm{Sep}$)", lambda p: p[idx["completely-metrizable"]] == "1" and p[idx["separable"]] == "1"),
        (r"Completely metrizable, non-separable ($\mathrm{CM} \land \neg\mathrm{Sep}$)", lambda p: p[idx["completely-metrizable"]] == "1" and p[idx["separable"]] == "0"),
        (r"Separable metrizable, incomplete ($\mathrm{Met} \land \mathrm{Sep} \land \neg\mathrm{CM}$)", lambda p: p[idx["metrizable"]] == "1" and p[idx["separable"]] == "1" and p[idx["completely-metrizable"]] == "0"),
        (r"Non-separable incomplete metrizable ($\mathrm{Met} \land \neg\mathrm{Sep} \land \neg\mathrm{CM}$)", lambda p: p[idx["metrizable"]] == "1" and p[idx["separable"]] == "0" and p[idx["completely-metrizable"]] == "0"),
        (r"Non-metrizable, first countable ($\neg\mathrm{Met} \land 1\mathrm{C}$)", lambda p: p[idx["metrizable"]] == "0" and p[idx["first-countable"]] == "1"),
        (r"Non-first-countable ($\neg 1\mathrm{C}$)", lambda p: p[idx["first-countable"]] == "0"),
    ]

    lines = ["% Auto-generated structural stratum tables"]
    lines += render_table(
        "Partition of the candidate cover and verified $\\ZFC$ witnesses along the separation and metrizability ladder.",
        "tab:lip-sep-strata",
        sep_rows,
    )
    lines += render_table(
        "Partition of the candidate cover and verified $\\ZFC$ witnesses by metrizability and completeness.",
        "tab:lip-met-strata",
        met_rows,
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
            r"Polish Lipham ($\mathrm{CM} \land \mathrm{Sep}$)",
            r"Lipham's question in $\ZFC$ and the three symmetry profiles",
            lambda p: p[idx["completely-metrizable"]] == "1" and p[idx["separable"]] == "1",
        ),
        (
            r"Metrizable, non-Polish ($\mathrm{Met}$)",
            r"Miller-type ($\mathrm{Sep}\land\neg\mathrm{CM}$) and complete non-separable ($\mathrm{CM}\land\neg\mathrm{Sep}$) frontier",
            lambda p: p[idx["metrizable"]] == "1",
        ),
        (
            r"Normal, non-metrizable ($T_4 \land \neg\mathrm{Met}$)",
            r"Bridge-tree and attachment constructions (ZFC normal Hausdorff Lipham spaces)",
            lambda p: p[idx["normal"]] == "1",
        ),
        (
            r"Regular to Tychonoff, non-normal ($T_3 \land \neg T_4$)",
            r"Corkscrew and plank bridge-tree Lipham constructions",
            lambda p: p[idx["regular"]] == "1",
        ),
        (
            r"Hausdorff, non-regular ($T_2 \land \neg T_3$)",
            r"Swingle-type and ultrafilter-corkscrew Lipham spaces",
            lambda p: p[idx["t2"]] == "1",
        ),
        (
            r"Non-Hausdorff $T_1$ ($\neg T_2$)",
            r"Ultrafilter, compact, locally connected, and hyperconnected Lipham spaces",
            lambda p: True,
        ),
    ]

    lines = [
        "% Auto-generated partition of candidates without ZFC witnesses",
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{Partition of the " + f"{n_unres:,}" + r" profiles without a $\ZFC$ witness, assigned to the first matching category.}",
        r"\label{tab:lip-frontier-triage}",
        r"\scriptsize",
        r"\begin{tabular}{@{}l l r r@{}}",
        r"\toprule",
        r"Priority sector & Mathematical frontier & Profiles & Share \\",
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
        f"Total without a $\\ZFC$ witness & & {tot:,} & 100.0\\% \\\\",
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
        f"This appendix lists all {len(witnesses)} Lipham-space profiles obtained by replaying the $\\ZFC$ constructions with the verified library. Each 19-bit string records truth values in the canonical property order of Table~\\ref{{tab:lip-property-coverage}}, grouped into the five thematic blocks ($5 + 5 + 4 + 3 + 2$).",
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
        grouped = f"{pat[:5]}\\,{pat[5:10]}\\,{pat[10:14]}\\,{pat[14:17]}\\,{pat[17:]}"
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
        f"This appendix lists the {len(all_spaces)} spaces used in the {len(m['witnesses'])} $\\ZFC$ constructions, including the index spaces of bouquets, together with their Lean carrier types or catalogue identifiers.",
        "",
        r"\begingroup\scriptsize",
        r"\begin{longtable}{@{}r >{\raggedright\arraybackslash}p{5.2cm} l >{\raggedright\arraybackslash}p{5.5cm}@{}}",
        r"\toprule",
        r"\textbf{\#} & \textbf{Space} & \textbf{Axioms} & \textbf{Lean carrier or catalogue ID} \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"\textbf{\#} & \textbf{Space} & \textbf{Axioms} & \textbf{Lean carrier or catalogue ID} \\",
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
        if not t.zfc or t.status != "lean" or t.kind != "implication":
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
            hyps = r"$|X|>1 \land T_1 \land \mathrm{Bic} \land \neg\mathrm{Disp}$"
        else:
            hyps = " $\\land$ ".join(lit_tex(p, v) for p, v in non_amb)
        if t.conclusion is None:
            return f"{hyps} $\\Rightarrow \\bot$"
        return f"{hyps} $\\Rightarrow$ {lit_tex(*t.conclusion)}"

    lines = [
        "% Auto-generated exclusion theorem list",
        f"Under the ambient Lipham-space hypothesis, projecting the verified implications and further exclusions onto the nineteen properties by Boolean satisfiability leaves {len(m['candidate_patterns']):,} candidate combinations. The table below lists all {len(direct)} unconditional catalogue implications stated directly within the 19 study properties and ambient hypotheses (additional multi-step exclusions pass through auxiliary properties such as $T_0$, connectedness, hyperconnectedness, and total path disconnectedness).",
        "",
        r"\begingroup\scriptsize",
        r"\begin{longtable}{@{}r >{\raggedright\arraybackslash}p{4.8cm} >{\raggedright\arraybackslash}p{5.4cm} >{\raggedright\arraybackslash}p{3.2cm}@{}}",
        r"\toprule",
        r"\textbf{\#} & \textbf{Implication (under ambient)} & \textbf{Theorem name} & \textbf{ID} \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"\textbf{\#} & \textbf{Implication (under ambient)} & \textbf{Theorem name} & \textbf{ID} \\",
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
