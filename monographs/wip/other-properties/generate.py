"""Deterministic generator for data-backed LaTeX tables, diagrams, and appendices
of Topology by Example WIP: Other Properties.

Reads canonical data from content/, data/sources/index.yaml, and
content/certificates/other-properties/manifest.json.
"""
from __future__ import annotations

import argparse
import datetime as dt
import re
import sys
from collections import Counter
from pathlib import Path


MONOGRAPH_DIR = Path(__file__).resolve().parent
ROOT = MONOGRAPH_DIR.parents[2]
sys.path.insert(0, str(ROOT / "src"))

from topology_by_example.content import load_content, parse_expr, space_requirements
from topology_by_example.monograph_bib import BibliographyError, cited_entries
from topology_by_example.slices import row_str
from topology_by_example.sparse_studies import recipe_pattern, solution_id
from topology_by_example.yaml_load import safe_load_yaml

STUDY_ID = "other-properties"
GEN_DIR = MONOGRAPH_DIR / "generated"

PROP_SHORT = {
    "t0": r"$T_0$",
    "t1": r"$T_1$",
    "t2": r"$T_2$",
    "urysohn": r"$T_{2\frac{1}{2}}$",
    "regular": r"$T_3^*$",
    "completely-regular": r"$T_{3\frac{1}{2}}^*$",
    "normal": r"$T_4^*$",
    "completely-normal": r"$T_5^*$",
    "perfectly-normal": r"$T_6^*$",
    "connected": r"$\mathrm{C}$",
    "path-connected": r"$\mathrm{P}$",
    "locally-connected": r"$\mathrm{LC}$",
    "locally-path-connected": r"$\mathrm{LP}$",
    "totally-disconnected": r"$\mathrm{TD}$",
    "totally-separated": r"$\mathrm{TS}$",
    "zero-dimensional": r"$\mathrm{ZD}$",
    "first-countable": r"$\mathrm{C}_1$",
    "second-countable": r"$\mathrm{C}_2$",
    "separable": r"$\mathrm{Sep}$",
    "lindelof": r"$\mathrm{Lin}$",
    "metrizable": r"$\mathrm{Met}$",
    "compact": r"$\mathrm{Cmp}$",
    "sigma-compact": r"$\sigma\text{-}\mathrm{Cmp}$",
    "countably-compact": r"$\mathrm{CC}$",
    "sequentially-compact": r"$\mathrm{SeqC}$",
    "weakly-locally-compact": r"$\mathrm{WLC}$",
    # Auxiliary
    "r0": r"$R_0$",
    "frechet-urysohn": r"$\mathrm{FU}$",
    "sequential": r"$\mathrm{Seq}$",
    "subsingleton": r"$|X|\le 1$",
    "indiscrete": r"$\mathrm{Ind}$",
    "finite": r"$\mathrm{Fin}$",
    "hyperconnected": r"$\mathrm{Hyp}$",
    "ultraconnected": r"$\mathrm{Ult}$",
    "paracompact": r"$\mathrm{Par}$",
    "completely-metrizable": r"$\mathrm{CMet}$",
    "countably-paracompact": r"$\mathrm{CP}$",
    "countably-metacompact": r"$\mathrm{CM}$",
    "alexandrov": r"$\mathrm{Alex}$",
    "scattered": r"$\mathrm{Sc}$",
    "discrete": r"$\mathrm{Disc}$",
}

OP_DISPLAY = {
    "alexandroff-duplicate": "D",
    "indiscrete-double": r"(-)\times I_2",
    "pathless-graph": r"P_G",
    "sum": r"\oplus",
    "product": r"\times",
    "wedge": r"\vee",
    "open-extension": r"\mathrm{Ext}_{\mathrm{op}}",
    "closed-extension": r"\mathrm{Ext}_{\mathrm{cl}}",
    "one-point-compactification": r"\alpha",
    "uniform-cone": r"\mathrm{Cone}",
    "pathless-cone": r"\mathrm{PCone}",
    "indiscrete-tail-blowup": r"\mathrm{Tail}",
    "indiscrete-loop-blowup": r"\mathrm{Loop}",
    "countable-power": r"(-)^{\omega}",
    "private-extension": r"P",
    "cofinite-layer": r"L",
    "kolmogorov-quotient": r"\mathrm{KQ}",
    "half-interval-extension": r"(-)\cup(0,1]",
    "sierpinski-join": r"\triangleleft",
}

AXIOM_SHORT = {
    "~ch": r"$\neg\mathsf{CH}$",
    "martins-axiom-sigma-centred": r"$\mathsf{MA}_{\sigma}$",
    "martins-axiom-aleph-one": r"$\mathsf{MA}_{\aleph_1}$",
    "nsv-tower": r"$\mathsf{NSV}$",
    "vidnyanszky-coanalytic-induction": r"$\mathrm{VCI}$",
    "binary-souslin-tree": r"$\mathsf{ST}$",
    "diamond": r"$\diamondsuit$",
    "bounding-number-aleph-one": r"$\mathfrak{b}=\aleph_1$",
    "tower-number-aleph-one": r"$\mathfrak{t}=\aleph_1$",
    "ch": r"$\mathsf{CH}$",
}

SPACE_NAME_OVERRIDES = {
    "indiscrete-pair": "Two-point indiscrete space",
    "right-order-reverse-well-ordered": "Right order topology on the three-point chain",
    "right-order-reals": r"Right order topology on $\mathbb{R}$",
}


def display_space_name(sid: str, fallback: str) -> str:
    return SPACE_NAME_OVERRIDES.get(sid, fallback)


_TEX_MATH_SPLIT_RE = re.compile(r"(\$[^$]+\$)")
_TEX_UNICODE_MAP = {'–': '--', '—': '---', '’': "'", '‘': '`', '“': '``', '”': "''", 'é': "\\'e", 'è': '\\`e', 'á': "\\'a", 'í': "\\'\\i{}", 'ó': "\\'o", 'ö': '\\"o', 'ő': '\\H{o}', 'ü': '\\"u', 'ä': '\\"a', 'č': '\\v{c}', 'Č': '\\v{C}', 'ć': "\\'c", 'ł': '\\l{}', 'ś': "\\'s", 'ń': "\\'n", 'ż': '\\.z', 'ã': '\\~a', '×': '$\\times$', 'ℕ': '$\\mathbb{N}$', 'ℝ': '$\\mathbb{R}$', 'ℚ': '$\\mathbb{Q}$', 'ℤ': '$\\mathbb{Z}$', 'ω': '$\\omega$', 'σ': '$\\sigma$', 'π': '$\\pi$', 'α': '$\\alpha$', 'β': '$\\beta$', 'γ': '$\\gamma$', 'ℵ': '$\\aleph$', '₁': '$_1$', '₀': '$_0$', '≤': '$\\le$', '≥': '$\\ge$', '≠': '$\\ne$', '∞': '$\\infty$', '◇': '$\\diamondsuit$', 'Λ': '$\\Lambda$', 'Ψ': '$\\Psi$', 'κ': '$\\kappa$', 'δ': '$\\delta$', 'ě': '\\v{e}', 'š': '\\v{s}', 'ž': '\\v{z}', 'ř': '\\v{r}', 'ů': '\\r{u}', 'ᵒ': '$^{o}$', 'ᵈ': '$^{d}$', '⊤': '$\\top$', '⊥': '$\\bot$', '→': '$\\to$', '⊕': '$\\oplus$', '₂': '$_2$', '₃': '$_3$', '₄': '$_4$', '₅': '$_5$', '₆': '$_6$', '∈': '$\\in$', '∅': '$\\emptyset$', '·': '$\\cdot$'}
_TEX_MULTI_REPLACE = [('⁻¹', '$^{-1}$')]
_TEX_TEXT_TRANS = str.maketrans({
    "\\": r"\textbackslash\{\}",
    "&": r"\&", "%": r"\%", "#": r"\#", "_": r"\_",
    "{": r"\{", "}": r"\}", "~": r"\textasciitilde{}", "^": r"\textasciicircum{}",
    **_TEX_UNICODE_MAP,
})


def tex_escape(text: str) -> str:
    if "$" not in text:
        res = text.translate(_TEX_TEXT_TRANS)
        for u, rep in _TEX_MULTI_REPLACE:
            if u in res:
                res = res.replace(u, rep)
        assert res.isascii(), f"Non-ASCII remained after tex_escape: {res!r}"
        return res
    parts = _TEX_MATH_SPLIT_RE.split(text)
    out = []
    for i, part in enumerate(parts):
        if i & 1:
            out.append(part)
            continue
        p = part.translate(_TEX_TEXT_TRANS)
        for u, rep in _TEX_MULTI_REPLACE:
            if u in p:
                p = p.replace(u, rep)
        assert p.isascii(), f"Non-ASCII remained after tex_escape: {p!r}"
        out.append(p)
    return "".join(out)


def lean_code_tex(raw: str) -> str:
    rep_map = {
        "ℕ": "Nat", "ℝ": "Real", "ℚ": "Rat", "ℤ": "Int", "×": "x", "⊕": "+",
        "⊤": "top", "⊥": "bot", "→": "->", "ᵒᵈ": "OrderDual", "ᵒ": "o", "ᵈ": "d", "ω": "omega",
        "α": "alpha", "β": "beta", "ℵ": "aleph", "₀": "0", "₁": "1", "₂": "2",
        "≤": "<=", "≥": ">=", "≠": "!=", "∈": "in", "∅": "empty", "⟨": "<", "⟩": ">",
        "⁻¹": "^-1", "·": ".", "–": "-", "—": "-", "’": "'", "↥": "",
    }
    s = raw
    for u, rep in rep_map.items():
        s = s.replace(u, rep)
    assert s.isascii(), f"Non-ASCII remained in lean_code_tex: {s!r}"
    # Escape LaTeX specials and insert discretionary break points after '.'
    s = s.replace("\\", r"\textbackslash{}")
    for ch, rep in [("&", r"\&"), ("%", r"\%"), ("#", r"\#"), ("_", r"\_"),
                    ("{", r"\{"), ("}", r"\}"), ("^", r"\^{}")]:
        s = s.replace(ch, rep)
    s = s.replace(".", r".\allowbreak{}")
    return r"\texttt{" + s + "}"


def format_recipe_tex(rec: str, space_names: dict[str, str]) -> str:
    rec = rec.strip()
    if problem_id := solution_id(rec):
        return f"Witness for {tex_escape(problem_id)}"
    if "(" not in rec:
        return tex_escape(space_names.get(rec, rec))
    i = rec.index("(")
    op = rec[:i].strip()
    d = 0
    cur: list[str] = []
    args: list[str] = []
    for ch in rec[i + 1:-1]:
        if ch == "(":
            d += 1
        elif ch == ")":
            d -= 1
        if ch == "," and d == 0:
            args.append("".join(cur).strip())
            cur = []
        else:
            cur.append(ch)
    if cur:
        args.append("".join(cur).strip())
    rendered = [format_recipe_tex(a, space_names) for a in args]
    if op == "sum":
        return f"({rendered[0]} $\\oplus$ {rendered[1]})"
    if op == "product":
        return f"({rendered[0]} $\\times$ {rendered[1]})"
    if op == "wedge":
        return f"({rendered[0]} $\\vee$ {rendered[1]})"
    if op == "sierpinski-join":
        return f"({rendered[0]} $\\triangleleft$ {rendered[1]})"
    if op == "half-interval-extension":
        return f"({rendered[0]} $\\cup\\,(0, 1]$)"
    if op == "countable-power":
        return f"({rendered[0]})$^{{\\omega}}$"
    op_sym = OP_DISPLAY.get(op, tex_escape(op))
    return f"${op_sym}$({', '.join(rendered)})"


def extract_spaces(e) -> list[str]:
    if isinstance(e, str):
        return [e]
    if e[0] == "solution":
        return []
    out: list[str] = []
    for a in e[1]:
        out.extend(extract_spaces(a))
    return out


def generate_meta() -> str:
    meta = safe_load_yaml((MONOGRAPH_DIR / "monograph.yaml").read_text(encoding="utf-8"))
    series = str(meta.get("series", "Topology by Example"))
    title = str(meta["title"])
    subtitle = str(meta.get("subtitle", ""))
    version = str(meta["version"])
    iso_date = str(meta["date"])
    parsed_date = dt.date.fromisoformat(iso_date)
    human_date = f"{parsed_date.day} {parsed_date.strftime('%B %Y')}"
    year = str(parsed_date.year)
    header = f"{series.upper()} \\textbullet\\ WORK IN PROGRESS"
    full_title = f"{series} WIP: {title}"
    return "\n".join([
        "% Auto-generated from monograph.yaml by generate.py",
        f"\\newcommand{{\\MonographSeries}}{{{tex_escape(series)}}}",
        f"\\newcommand{{\\MonographSeriesHeader}}{{{header}}}",
        f"\\newcommand{{\\MonographTitle}}{{{tex_escape(title)}}}",
        f"\\newcommand{{\\MonographFullTitle}}{{{tex_escape(full_title)}}}",
        f"\\newcommand{{\\MonographSubtitle}}{{{tex_escape(subtitle)}}}",
        f"\\newcommand{{\\MonographVersion}}{{{tex_escape(version)}}}",
        f"\\newcommand{{\\MonographDate}}{{{tex_escape(human_date)}}}",
        f"\\newcommand{{\\MonographISODate}}{{{tex_escape(iso_date)}}}",
        f"\\newcommand{{\\MonographYear}}{{{year}}}",
        "",
    ])


def generate_summary_tables(c, m, cond_by_pat) -> str:
    props = m["properties"]
    idx = {p: i for i, p in enumerate(props)}
    cands = set(m["candidate_patterns"])
    wits = {w["pattern"]: w["recipe"] for w in m["witnesses"]}

    def row(label: str, pred) -> str:
        cc = [p for p in cands if pred(p)]
        zz = [p for p in cc if p in wits]
        co = [p for p in cc if p not in wits and p in cond_by_pat]
        un = len(cc) - len(zz) - len(co)
        pct = f"{100.0 * len(zz) / len(cc):.1f}\\%" if cc else "---"
        return f"{label} & {len(zz):,} & {len(co):,} & {un:,} & {len(cc):,} & {pct} \\\\"

    lines = [
        "% Auto-generated regime and projection summary tables",
        r"\begin{table}[htbp]",
        r"\centering",
        f"\\caption{{Coverage of the {len(cands):,} candidate profiles by compactness/metrizability, connectedness, and separation regimes.}}",
        r"\label{tab:wip-regimes}",
        r"\small",
        r"\begin{tabular}{@{}lrrrrr@{}}",
        r"\toprule",
        r"\textbf{Regime} & \textbf{$\ZFC$} & \textbf{Cond.} & \textbf{Unres.} & \textbf{Total} & \textbf{$\ZFC$ \%} \\",
        r"\midrule",
        r"\multicolumn{6}{@{}l}{\emph{By metrizability and compactness}} \\",
        row("Metrizable", lambda p: p[idx["metrizable"]] == "1"),
        row("Compact (non-metrizable)", lambda p: p[idx["compact"]] == "1" and p[idx["metrizable"]] == "0"),
        row("Countably compact, non-compact", lambda p: p[idx["countably-compact"]] == "1" and p[idx["compact"]] == "0"),
        row("Non-countably-compact, non-metrizable", lambda p: p[idx["countably-compact"]] == "0" and p[idx["metrizable"]] == "0"),
        r"\midrule",
        r"\multicolumn{6}{@{}l}{\emph{By connectedness}} \\",
        row("Connected and totally disconnected ($|X|\\le 1$)", lambda p: p[idx["connected"]] == "1" and p[idx["totally-disconnected"]] == "1"),
        row("Connected, non-totally disconnected", lambda p: p[idx["connected"]] == "1" and p[idx["totally-disconnected"]] == "0"),
        row("Disconnected, non-totally disconnected", lambda p: p[idx["connected"]] == "0" and p[idx["totally-disconnected"]] == "0"),
        row("Disconnected, totally disconnected", lambda p: p[idx["connected"]] == "0" and p[idx["totally-disconnected"]] == "1"),
        r"\midrule",
        r"\multicolumn{6}{@{}l}{\emph{By separation level}} \\",
        row("Non-$T_0$", lambda p: p[idx["t0"]] == "0"),
        row("$T_0$, non-$T_1$", lambda p: p[idx["t0"]] == "1" and p[idx["t1"]] == "0"),
        row("$T_1$, non-$T_2$", lambda p: p[idx["t1"]] == "1" and p[idx["t2"]] == "0"),
        row("$T_2$, non-regular", lambda p: p[idx["t2"]] == "1" and p[idx["regular"]] == "0"),
        row("Regular $T_2$, non-normal", lambda p: p[idx["t2"]] == "1" and p[idx["regular"]] == "1" and p[idx["normal"]] == "0"),
        row("Normal $T_2$ ($T_4^*$ and above)", lambda p: p[idx["t2"]] == "1" and p[idx["normal"]] == "1"),
        r"\midrule",
        row(r"\textbf{All 26-property candidates}", lambda _: True),
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
        "",
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{Projection of the 26-property witnesses onto the six earlier smaller property collections.}",
        r"\label{tab:wip-projections}",
        r"\small",
        r"\begin{tabular}{@{}lrrrrr@{}}",
        r"\toprule",
        r"\textbf{Earlier collection} & \textbf{Props} & \textbf{$\ZFC$} & \textbf{Cond.} & \textbf{Candidates} & \textbf{In Vol.~1?} \\",
        r"\midrule",
    ]
    vol1_props = set(c.slices["connectedness-separation-covering"].properties)
    old_specs = [
        ("s1", "Countability, metrizability, and $T_2$ (S1)"),
        ("compactness", "Compactness and its variants (S2)"),
        ("countability-and-compactness", "Countability, metrizability, and compactness (S3)"),
        ("connectedness", "Connectedness and disconnectedness (S4)"),
        ("metrizability-normality-compactness", "Metrizability, normality, and compactness (S5)"),
        ("separation", "Separation axioms (S6)"),
    ]
    for old_id, label in old_specs:
        osl = c.slices[old_id]
        oidx = [idx[p] for p in osl.properties]
        proj_c = {tuple(p[i] for i in oidx) for p in cands}
        proj_z = {tuple(p[i] for i in oidx) for p in wits}
        proj_co = {tuple(p[i] for i in oidx) for p in cond_by_pat} - proj_z
        in_v1 = "Yes (subset)" if set(osl.properties) <= vol1_props else "Partial"
        lines.append(f"{label} & {len(osl.properties)} & {len(proj_z)} & {len(proj_co)} & {len(proj_c)} & {in_v1} \\\\")
    lines += [
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
        "",
    ]
    return "\n".join(lines)


def generate_operator_table(c, m) -> str:
    ops = Counter()
    for w in m["witnesses"]:
        def walk(e):
            if isinstance(e, tuple):
                ops[e[0]] += 1
                for a in e[1]:
                    walk(a)
        if not solution_id(w["recipe"]):
            walk(parse_expr(w["recipe"]))

    notes = {
        "private-extension": "Adjoin two isolated points to each point of $X$",
        "cofinite-layer": "Adjoin a cofinite copy of $\\mathbb{R}$, with each nonempty open set containing all but finitely many of its points",
        "kolmogorov-quotient": "Identify points with the same open neighbourhoods",
        "indiscrete-double": "Replace every point by a two-point indiscrete fibre",
        "pathless-graph": "Join points of a dense subset by copies of a pathless continuum",
        "alexandroff-duplicate": "Preserves and reflects compactness and countable compactness",
        "product": "Finite Cartesian product $X \\times Y$; adds projection reflection for $\\mathrm{CC}$",
        "sum": "Finite disjoint union $X \\oplus Y$; preserves/reflects all 24 properties other than $\\mathrm{C}$ and $\\mathrm{P}$ (nonempty summands)",
        "indiscrete-loop-blowup": "Wedge with $S^1$ + doubled antipode; preserves/reflects all 8 new properties",
        "indiscrete-tail-blowup": "Wedge with $[0,1]$ + doubled free endpoint; preserves/reflects all 8 new properties",
        "wedge": "Closed-point wedge $X \\vee Y$; preserves/reflects all 8 new properties",
        "uniform-cone": "Uniform-height cone $C_u(X)$; preserves/reflects 7 new properties, $\\mathrm{WLC} \\iff \\mathrm{Cmp}(X)$",
        "open-extension": "Open extension $X^{\\triangledown}$; always compact and sequentially compact",
        "closed-extension": "Closed extension $X^+$; always separable; preserves and reflects the other 7 new properties",
        "countable-power": "Countable Cartesian power $X^{\\omega}$; destroys $\\mathrm{WLC}$ on non-compact factors",
        "half-interval-extension": "Half-interval extension $X \\cup (0,1]$; adds a dense open $(0,1]$ ray making the space separable and locally (path-)connected",
        "sierpinski-join": "Sierpi\\'nski join $X \\triangleleft Y$; joins closed $X$ and open $Y$, mixing compact/covering properties of $X$ with local/density properties of $Y$",
    }
    lines = [
        "% Auto-generated operator usage table",
        r"\begin{table}[htbp]",
        r"\centering",
        rf"\caption{{Topological operators used across the {len(m['witnesses']):,} $\ZFC$ witnesses of the 26-property classification.}}",
        r"\label{tab:wip-operators}",
        r"\small",
        r"\begin{tabular}{@{}llrp{6.8cm}@{}}",
        r"\toprule",
        r"\textbf{Operator} & \textbf{Symbol} & \textbf{Uses} & \textbf{Role on the 8 countability/compactness properties} \\",
        r"\midrule",
    ]
    for oid, cnt in ops.most_common():
        name = tex_escape(c.operators[oid].name)
        sym = f"${OP_DISPLAY.get(oid, oid)}$"
        note = notes.get(oid, "")
        lines.append(f"{name} & {sym} & {cnt:,} & {note} \\\\")
    lines += [
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
        "",
    ]
    return "\n".join(lines)


def generate_hasse_diagram() -> str:
    return r"""% Auto-generated Hasse diagram of the 26 properties
\begin{figure}[htbp]
\centering
\begin{tikzpicture}[
  node distance=0.85cm and 0.95cm,
  prop/.style={draw=boxrule,fill=boxbg,rounded corners=2pt,font=\footnotesize\sffamily,inner sep=3pt,minimum width=1.25cm,align=center},
  grp/.style={font=\footnotesize\sffamily\bfseries\color{accentteal}},
  arr/.style={-{Stealth[length=4pt]},thick,draw=linknavy}
]
% Column 1: Separation (9)
\node[grp] (gsep) at (0, 7.6) {Separation};
\node[prop] (p6) at (0, 6.9) {$T_6^*$};
\node[prop] (p5) at (0, 6.0) {$T_5^*$};
\node[prop] (p4) at (0, 5.1) {$T_4^*$};
\node[prop] (p35) at (0, 4.2) {$T_{3\frac{1}{2}}^*$};
\node[prop] (p3) at (0, 3.3) {$T_3^*$};
\node[prop] (p25) at (0, 2.4) {$T_{2\frac{1}{2}}$};
\node[prop] (p2) at (0, 1.5) {$T_2$};
\node[prop] (p1) at (0, 0.6) {$T_1$};
\node[prop] (p0) at (0, -0.3) {$T_0$};
\draw[arr] (p6) -- (p5);
\draw[arr] (p5) -- (p4);
\draw[arr] (p6) to[out=-145,in=145] (p35);
\draw[arr] (p35) -- (p3);
\draw[arr] (p25) -- (p2);
\draw[arr] (p2) -- (p1);
\draw[arr] (p1) -- (p0);

% Column 2: Connectedness (7)
\node[grp] (gcon) at (3.7, 7.6) {Connectedness};
\node[prop] (pc) at (3.0, 6.3) {$\mathrm{P}$};
\node[prop] (c) at (3.0, 5.1) {$\mathrm{C}$};
\node[prop] (lpc) at (4.6, 6.3) {$\mathrm{LP}$};
\node[prop] (lc) at (4.6, 5.1) {$\mathrm{LC}$};
\node[prop] (zd) at (3.8, 3.3) {$\mathrm{ZD}$};
\node[prop] (ts) at (3.8, 2.1) {$\mathrm{TS}$};
\node[prop] (td) at (3.8, 0.9) {$\mathrm{TD}$};
\draw[arr] (pc) -- (c);
\draw[arr] (lpc) -- (lc);
\draw[arr] (ts) -- (td);
\draw[arr] (zd) to[out=160,in=-15] (p35);
\draw[arr] (ts) to[out=175,in=-5] (p25);
\draw[arr] (td) to[out=185,in=5] (p1);

% Column 3: Countability & Metrizability (5)
\node[grp] (gcnt) at (7.6, 7.6) {Countability \& Met.};
\node[prop] (met) at (7.6, 6.5) {$\mathrm{Met}$};
\node[prop] (c2) at (7.6, 4.9) {$\mathrm{C}_2$};
\node[prop] (c1) at (6.6, 3.3) {$\mathrm{C}_1$};
\node[prop] (sep) at (7.6, 2.1) {$\mathrm{Sep}$};
\node[prop] (lin) at (8.8, 3.3) {$\mathrm{Lin}$};
\draw[arr] (c2) -- (c1);
\draw[arr] (c2) -- (sep);
\draw[arr] (c2) -- (lin);
\draw[arr] (met) to[out=-115,in=75] (c1);
\draw[arr] (met) to[out=170,in=10] (p6);
\draw[arr] (met) to[out=215,in=15] (p25);

% Column 4: Compactness (5)
\node[grp] (gcmp) at (11.3, 7.6) {Compactness};
\node[prop] (cmp) at (11.3, 6.3) {$\mathrm{Cmp}$};
\node[prop] (scmp) at (10.5, 4.6) {$\sigma\text{-}\mathrm{Cmp}$};
\node[prop] (wlc) at (12.1, 4.6) {$\mathrm{WLC}$};
\node[prop] (seqc) at (12.1, 2.8) {$\mathrm{SeqC}$};
\node[prop] (cc) at (11.3, 1.5) {$\mathrm{CC}$};
\draw[arr] (cmp) -- (scmp);
\draw[arr] (cmp) -- (wlc);
\draw[arr] (cmp) to[out=-90,in=90] (cc);
\draw[arr] (seqc) -- (cc);
\draw[arr] (scmp) to[out=190,in=15] (lin);
\end{tikzpicture}
\caption{Single-property implications among the 26 properties of \emph{Other Properties}. Multi-hypothesis implications (such as Urysohn's metrization theorem, $\mathrm{C}_2 \land T_3^* \land T_2 \Rightarrow \mathrm{Met}$, $\mathrm{Lin} \land \mathrm{CC} \Rightarrow \mathrm{Cmp}$, and $\mathrm{ZD} \land T_0 \Rightarrow \mathrm{TS}$) are detailed in Chapter~\ref{ch:properties} and Appendix~\ref{app:theorems}.}
\label{fig:wip-hasse}
\end{figure}
"""


def generate_conditional_appendix(c, cond_by_pat, space_names) -> str:
    rows = []
    for pat, (rec, ax) in sorted(cond_by_pat.items(), key=lambda kv: (kv[1][1], kv[1][0])):
        ax_s = ", ".join(AXIOM_SHORT.get(a, tex_escape(a)) for a in ax)
        rec_s = format_recipe_tex(rec, space_names)
        rows.append((ax_s, rec_s, pat))
    lines = [
        "% Auto-generated appendix of the conditional-only witnesses",
        f"This appendix lists all {len(rows)} conditional-only 26-property profiles currently witnessed under explicit set-theoretic assumptions beyond $\\ZFC$ (with no $\\ZFC$ witness recorded in this draft).",
        "",
        r"\begingroup\scriptsize",
        r"\begin{longtable}{@{}r p{2.7cm} p{8.8cm}@{}}",
        r"\toprule",
        r"\textbf{\#} & \textbf{Axiom} & \textbf{Witness construction} \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"\textbf{\#} & \textbf{Axiom} & \textbf{Witness construction} \\",
        r"\midrule",
        r"\endhead",
        r"\bottomrule",
        r"\endfoot",
    ]
    for i, (ax_s, rec_s, _) in enumerate(rows, 1):
        lines.append(f"{i} & {ax_s} & {rec_s} \\\\")
    lines += [r"\end{longtable}", r"\endgroup", ""]
    return "\n".join(lines)


def generate_spaces_appendix(c, m, cond_by_pat, space_names) -> str:
    zfc_spaces: set[str] = set()
    for w in m["witnesses"]:
        zfc_spaces.update(extract_spaces(parse_expr(w["recipe"])))
    cond_spaces: set[str] = set()
    for rec, _ in cond_by_pat.values():
        cond_spaces.update(extract_spaces(parse_expr(rec)))
    extra_only = cond_spaces - zfc_spaces
    n_cond_ax = sum(1 for sid in extra_only if space_requirements(c, sid))
    n_cond_zfc = len(extra_only) - n_cond_ax
    all_spaces = sorted(zfc_spaces | cond_spaces, key=lambda sid: (0 if sid in zfc_spaces else 1, space_names[sid].lower(), sid))
    lines = [
        "% Auto-generated base-space inventory",
        f"This appendix lists all {len(all_spaces)} catalogue spaces appearing in the {len(m['witnesses']):,} $\\ZFC$ witnesses ({len(zfc_spaces)} $\\ZFC$ named spaces) and {len(cond_by_pat):,} conditional-only witnesses ({len(extra_only)} additional spaces appearing only in conditional recipes: {n_cond_ax} requiring axioms beyond $\\ZFC$ and {n_cond_zfc} $\\ZFC$ spaces used as partners in conditional constructions), with their Lean carrier types or catalogue identifiers.",
        "",
        r"\begingroup\scriptsize",
        r"\begin{longtable}{@{}r p{5.4cm} l p{5.5cm}@{}}",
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
        ax_s = r"$\ZFC$" if not req else ", ".join(AXIOM_SHORT.get(a, tex_escape(a)) for a in sorted(req))
        if isinstance(sp.lean, dict):
            lean_raw = str(sp.lean.get("carrier") or sp.lean.get("type") or sid)
        else:
            lean_raw = str(sp.lean or sid)
        lean_s = lean_code_tex(lean_raw)
        lines.append(f"{i} & {tex_escape(space_names[sid])} & {ax_s} & {lean_s} \\\\")
    lines += [r"\end{longtable}", r"\endgroup", ""]
    return "\n".join(lines)


def generate_theorems_appendix(c, m) -> str:
    props = m["properties"]
    prop_set = set(props)
    all_props = list(c.properties)
    p2i = {p: i + 1 for i, p in enumerate(all_props)}
    p26_idx = [p2i[p] for p in props]

    # Collect all unconditional Lean implication theorems whose literals are in props
    # plus key multi-step theorems touching props
    direct = []
    for tid, t in sorted(c.theorems.items()):
        if not t.zfc or t.status != "lean" or t.kind != "implication":
            continue
        lits = list(t.hypotheses) + ([t.conclusion] if t.conclusion is not None else [])
        if all(p in prop_set for p, _ in lits):
            direct.append(t)

    def lit_tex(p: str, v: bool) -> str:
        sym = PROP_SHORT.get(p, tex_escape(p))
        return sym if v else r"$\neg$" + sym

    def thm_formula(t) -> str:
        hyps = " $\\land$ ".join(lit_tex(p, v) for p, v in t.hypotheses)
        if t.conclusion is None:
            return f"{hyps} $\\Rightarrow \\bot$"
        return f"{hyps} $\\Rightarrow$ {lit_tex(*t.conclusion)}"

    lines = [
        "% Auto-generated exclusion theorem list",
        f"SAT projection using the verified implications and further exclusions restricts every topological space to {len(m['candidate_patterns']):,} candidate combinations. The table below lists all {len(direct)} unconditional catalogue implications stated directly within the 26 study properties (additional multi-step exclusions pass through auxiliary properties such as $R_0$, Fr\\'echet--Urysohn, sequential, completely metrizable, and paracompact and are included in the SAT projection).",
        "",
        r"\begingroup\scriptsize",
        r"\begin{longtable}{@{}r p{5.0cm} p{5.8cm} p{2.8cm}@{}}",
        r"\toprule",
        r"\textbf{\#} & \textbf{Implication} & \textbf{Theorem name} & \textbf{ID} \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"\textbf{\#} & \textbf{Implication} & \textbf{Theorem name} & \textbf{ID} \\",
        r"\midrule",
        r"\endhead",
        r"\bottomrule",
        r"\endfoot",
    ]
    for i, t in enumerate(direct, 1):
        lines.append(f"{i} & {thm_formula(t)} & {tex_escape(t.name)} & \\texttt{{{tex_escape(t.id)}}} \\\\")
    lines += [r"\end{longtable}", r"\endgroup", ""]
    return "\n".join(lines)


def bib_ascii(text: str) -> str:
    rep_map = {
        "–": "--", "—": "---", "’": "'", "‘": "`", "“": "``", "”": "''",
        "é": r"{\'e}", "è": r"{\`e}", "á": r"{\'a}", "í": r"{\'\i}", "ó": r"{\'o}",
        "ú": r"{\'u}", "ý": r"{\'y}", "ö": r"{\"o}", "ő": r"{\H{o}}", "ü": r"{\"u}",
        "ä": r"{\"a}", "č": r"{\v{c}}", "Č": r"{\v{C}}", "ć": r"{\'c}", "ł": r"{\l}",
        "ś": r"{\'s}", "ń": r"{\'n}", "ż": r"{\.z}", "ã": r"{\~a}", "š": r"{\v{s}}",
        "Š": r"{\v{S}}", "ž": r"{\v{z}}", "Ž": r"{\v{Z}}", "ř": r"{\v{r}}",
        "ě": r"{\v{e}}", "ů": r"{\r{u}}", "ß": r"{\ss}", "ø": r"{\o}", "å": r"{\aa}",
        "ñ": r"{\~n}", "ç": r"{\c{c}}", "Ł": r"{\L}", "Á": r"{\'A}", "É": r"{\'E}",
        "Ö": r"{\"O}", "Ü": r"{\"U}", "Ä": r"{\"A}",
        "π": r"$\pi$", "β": r"$\beta$", "ω": r"$\omega$", "κ": r"$\kappa$",
        "δ": r"$\delta$", "α": r"$\alpha$", "γ": r"$\gamma$", "λ": r"$\lambda$",
        "Ω": r"$\Omega$", "§": r"\S", "−": r"$-$",
        "ℵ": r"$\aleph$", "ℕ": r"$\mathbb{N}$", "ℝ": r"$\mathbb{R}$",
        "ℚ": r"$\mathbb{Q}$", "ℤ": r"$\mathbb{Z}$", "×": r"$\times$", "∖": r"$\setminus$",
        "₀": r"$_0$", "₁": r"$_1$", "₂": r"$_2$", "₃": r"$_3$", "½": r"$_{1/2}$",
        "σ": r"$\sigma$", "Λ": r"$\Lambda$", "Ψ": r"$\Psi$", "◇": r"$\diamondsuit$",
        "≤": r"$\le$", "≥": r"$\ge$", "≠": r"$\ne$", "∈": r"$\in$", "⊂": r"$\subset$",
        "⊆": r"$\subseteq$", "∅": r"$\emptyset$", "∞": r"$\infty$",
        "₃½": r"$_{3\frac{1}{2}}$",
    }
    for u, rep in rep_map.items():
        text = text.replace(u, rep)
    assert text.isascii(), f"Non-ASCII remained in bib_ascii: {text!r}"
    return text


def load_source_index() -> list[dict]:
    return safe_load_yaml((ROOT / "data" / "sources" / "index.yaml").read_text(encoding="utf-8")) or []


def generate_bib(bib_entries: list[dict]) -> str:
    """BibTeX for the given entries of data/sources/index.yaml (those the monograph cites)."""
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
    sl = c.slices[STUDY_ID]
    m = c.slices[STUDY_ID].sparse.manifest
    props = m["properties"]
    space_names = {sid: display_space_name(sid, sp.name) for sid, sp in c.spaces.items()}

    unconditional = {w["pattern"] for w in m["witnesses"]}
    cond_by_pat: dict[str, tuple[str, tuple[str, ...]]] = {}
    for cr in sl.sparse.conditional_recipes:
        word, _ = recipe_pattern(c, props, cr.recipe, cr.axioms)
        pat = row_str(word, len(props))
        if pat not in unconditional:
            cond_by_pat[pat] = (cr.recipe, cr.axioms)

    outputs = {
        "meta.tex": generate_meta(),
        "summary_tables.tex": generate_summary_tables(c, m, cond_by_pat),
        "operator_table.tex": generate_operator_table(c, m),
        "hasse_diagram.tex": generate_hasse_diagram(),
        "appendix_conditional.tex": generate_conditional_appendix(c, cond_by_pat, space_names),
        "appendix_spaces.tex": generate_spaces_appendix(c, m, cond_by_pat, space_names),
        "appendix_theorems.tex": generate_theorems_appendix(c, m),
    }
    outputs["references.bib"] = generate_bib(cited_entries(
        MONOGRAPH_DIR.name, MONOGRAPH_DIR, ROOT / "monographs" / "preamble.tex", outputs, load_source_index()))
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
