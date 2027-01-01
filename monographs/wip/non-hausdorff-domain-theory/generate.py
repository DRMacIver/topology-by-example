"""Deterministic generator for data-backed LaTeX tables, diagrams, and appendices
of Topology by Example WIP: Non-Hausdorff Topology and Domain Theory.

Reads canonical data from content/, data/sources/index.yaml, and
content/certificates/non-hausdorff-domain-theory/witnesses.json.
"""
from __future__ import annotations

import argparse
import datetime as dt
import re
import sys
from collections import Counter
from itertools import combinations
from pathlib import Path

MONOGRAPH_DIR = Path(__file__).resolve().parent
ROOT = MONOGRAPH_DIR.parents[2]
sys.path.insert(0, str(ROOT / "src"))

from topology_by_example.content import load_content, parse_expr
from topology_by_example.monograph_bib import BibliographyError, cited_entries
from topology_by_example.slices import status_rollup
from topology_by_example.yaml_load import safe_load_yaml

STUDY_ID = "non-hausdorff-domain-theory"
GEN_DIR = MONOGRAPH_DIR / "generated"

PROP_SHORT = {
    "t-d": r"$T_D$",
    "t1": r"$T_1$",
    "kc-space": r"$\mathrm{KC}$",
    "t2": r"$T_2$",
    "d-space": r"$d$-sp",
    "well-filtered": r"$\mathrm{WF}$",
    "sober": r"$\mathrm{Sob}$",
    "alexandrov": r"$\mathrm{Alex}$",
    "scott": r"$\mathrm{Scott}$",
    "b-space": r"$B$-sp",
    "c-space": r"$C$-sp",
    "core-compact": r"$\mathrm{Core}$",
    "compact": r"$\mathrm{Cmp}$",
    "locally-compact": r"$\mathrm{LCmp}$",
    "compact-open-basis": r"$\mathrm{COB}$",
    "coherent": r"$\mathrm{Coh}$",
    "noetherian": r"$\mathrm{Noeth}$",
    "zero-dimensional": r"$\mathrm{ZD}$",
    "finite": r"$\mathrm{Fin}$",
    "countable": r"$\mathrm{Cnt}$",
    "first-countable": r"$\mathrm{C}_1$",
    "second-countable": r"$\mathrm{C}_2$",
    "baire": r"$\mathrm{Baire}$",
    "quasi-metrizable": r"$\mathrm{QM}$",
    "completely-quasi-metrizable": r"$\mathrm{CQM}$",
    "convergently-strongly-choquet": r"$\mathrm{CSC}$",
    "quasi-polish": r"$\mathrm{QP}$",
    # Ambient / auxiliary
    "t0": r"$T_0$",
    "discrete": r"$\mathrm{Disc}$",
    "regular": r"$T_3^*$",
    "normal": r"$T_4^*$",
    "metrizable": r"$\mathrm{Met}$",
    "separable": r"$\mathrm{Sep}$",
    "lindelof": r"$\mathrm{Lin}$",
    "scattered": r"$\mathrm{Sc}$",
    "totally-separated": r"$\mathrm{TSep}$",
    "totally-disconnected": r"$\mathrm{TDis}$",
    "weakly-locally-compact": r"$\mathrm{WLC}$",
}

PROP_GROUPS = [
    ("Block 1: Separation and sobriety", [
        "t-d", "t1", "kc-space", "t2", "d-space", "well-filtered", "sober",
    ]),
    ("Block 2: Order and domain structure", [
        "alexandrov", "scott", "b-space", "c-space", "core-compact",
    ]),
    ("Block 3: Non-Hausdorff compactness and logic duality", [
        "compact", "locally-compact", "compact-open-basis", "coherent",
        "noetherian", "zero-dimensional",
    ]),
    ("Block 4: Size, countability, and completeness", [
        "finite", "countable", "first-countable", "second-countable", "baire",
    ]),
    ("Block 5: Quasi-metrics and convergent play", [
        "quasi-metrizable", "completely-quasi-metrizable",
        "convergently-strongly-choquet", "quasi-polish",
    ]),
]

HEADLINE_LAYERS = [
    ("Finite $T_0$ spaces", r"$\mathrm{Fin}$", lambda r, p: r[p["finite"]]),
    ("Hausdorff spaces", r"$T_2$", lambda r, p: r[p["t2"]]),
    ("Alexandrov / Kripke spaces", r"$\mathrm{Alex}$", lambda r, p: r[p["alexandrov"]]),
    ("Algebraic domains", r"$B\text{-sp} \land \mathrm{Sob}$",
     lambda r, p: r[p["b-space"]] and r[p["sober"]]),
    ("Continuous domains", r"$C\text{-sp} \land \mathrm{Sob}$",
     lambda r, p: r[p["c-space"]] and r[p["sober"]]),
    ("Spectral spaces", r"$\mathrm{Sob} \land \mathrm{Cmp} \land \mathrm{COB} \land \mathrm{Coh}$",
     lambda r, p: r[p["sober"]] and r[p["compact"]] and r[p["compact-open-basis"]] and r[p["coherent"]]),
    ("Stably compact spaces", r"$\mathrm{Sob} \land \mathrm{Cmp} \land \mathrm{LCmp} \land \mathrm{Coh}$",
     lambda r, p: r[p["sober"]] and r[p["compact"]] and r[p["locally-compact"]] and r[p["coherent"]]),
    ("Noetherian spaces", r"$\mathrm{Noeth}$", lambda r, p: r[p["noetherian"]]),
]


_TEX_MATH_SPLIT_RE = re.compile(r"(\$[^$]+\$)")
_TEX_UNICODE_MAP = {
        "\u2013": "--", "\u2014": "---", "\u2019": "'", "\u2018": "`",
        "\u201c": "``", "\u201d": "''", "\u00e9": r"\'e", "\u00e8": r"\`e",
        "\u00e1": r"\'a", "\u00ed": r"\'\i{}", "\u00f3": r"\'o", "\u00fa": r"\'u",
        "\u00fd": r"\'y", "\u00f6": r'\"o', "\u0151": r"\H{o}", "\u00fc": r'\"u',
        "\u00e4": r'\"a', "\u010d": r"\v{c}", "\u010c": r"\v{C}", "\u0107": r"\'c",
        "\u0142": r"\l{}", "\u015b": r"\'s", "\u0144": r"\'n", "\u017c": r"\.z",
        "\u00e3": r"\~a", "\u0161": r"\v{s}", "\u0160": r"\v{S}", "\u017e": r"\v{z}",
        "\u017d": r"\v{Z}", "\u0159": r"\v{r}", "\u011b": r"\v{e}", "\u016f": r"\r{u}",
        "\u00df": r"\ss{}", "\u00f8": r"\o{}", "\u00e5": r"\aa{}", "\u00f1": r"\~n",
        "\u00e7": r"\c{c}", "\u03c0": r"$\pi$", "\u03b2": r"$\beta$", "\u03c9": r"$\omega$",
        "\u03ba": r"$\kappa$", "\u03b4": r"$\delta$", "\u03b1": r"$\alpha$",
        "\u03b3": r"$\gamma$", "\u03bb": r"$\lambda$", "\u03a9": r"$\Omega$",
        "\u039b": r"$\Lambda$", "\u0393": r"$\Gamma$", "\u0394": r"$\Delta$",
        "\u03a3": r"$\Sigma$", "\u03a8": r"$\Psi$", "\u03a0": r"$\Pi$",
        "\u03b5": r"$\varepsilon$", "\u03c6": r"$\varphi$", "\u03c8": r"$\psi$",
        "\u03c3": r"$\sigma$", "\u00a7": r"\S", "\u2212": r"$-$", "\u2135": r"$\aleph$",
        "\u2115": r"$\mathbb{N}$", "\u211d": r"$\mathbb{R}$", "\u211a": r"$\mathbb{Q}$",
        "\u2124": r"$\mathbb{Z}$", "\u00d7": r"$\times$", "\u2216": r"$\setminus$",
        "\u2080": r"$_0$", "\u2081": r"$_1$", "\u2082": r"$_2$", "\u2083": r"$_3$",
        "\u2084": r"$_4$", "\u2085": r"$_5$", "\u2086": r"$_6$", "\u00bd": r"$_{\frac{1}{2}}$",
        "\u2264": r"$\le$", "\u2265": r"$\ge$", "\u2260": r"$\ne$", "\u2208": r"$\in$",
        "\u2282": r"$\subset$", "\u2286": r"$\subseteq$", "\u2205": r"$\emptyset$",
        "\u221e": r"$\infty$", "\u2192": r"$\to$", "\u2194": r"$\leftrightarrow$",
        "\u21a6": r"$\mapsto$", "\u2295": r"$\oplus$", "\u2227": r"$\land$",
        "\u2228": r"$\lor$", "\u00ac": r"$\neg$", "\u2200": r"$\forall$",
        "\u2203": r"$\exists$", "\u2209": r"$\notin$", "\u2229": r"$\cap$",
        "\u222a": r"$\cup$", "\u2070": r"$^0$", "\u00b9": r"$^1$", "\u00b2": r"$^2$",
        "\u00b3": r"$^3$", "\u27e8": r"$\langle$", "\u27e9": r"$\rangle$",
        "\U0001d520": r"$\mathfrak{c}$", "\u22a4": r"$\top$", "\u22a5": r"$\bot$",
        "\u2191": r"$\uparrow$", "\u2193": r"$\downarrow$", "\u226a": r"$\ll$",
        "\u25bd": r"$^\triangledown$", "\u21a5": r"$\mathord{\uparrow}$",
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
    res = res.replace("$$", "")
    assert res.isascii(), f"Non-ASCII remained in tex_escape: {res!r}"
    return res


def lean_code_tex(text: str) -> str:
    s = tex_escape(text)
    s = s.replace(".", r".\allowbreak{}")
    s = s.replace("-", r"-\allowbreak{}")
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
    if op == "open-extension":
        return r"$\mathrm{Ext}_{\mathrm{op}}$(" + format_expr_tex(args[0], space_names, True) + ")"
    if op == "closed-extension":
        return r"$\mathrm{Ext}_{\mathrm{cl}}$(" + format_expr_tex(args[0], space_names, True) + ")"
    if op == "one-point-compactification":
        return r"$\alpha$(" + format_expr_tex(args[0], space_names, True) + ")"
    inner = ", ".join(format_expr_tex(a, space_names, True) for a in args)
    return tex_escape(op) + f"({inner})"


def decode_pat(pat: str) -> tuple[bool, ...]:
    return tuple(ch == "1" for ch in pat)


def direct_exclusions(c, m) -> list:
    props = m["properties"]
    ambient = set(m.get("ambient") or ())
    allowed = set(props) | ambient
    direct = []
    for _tid, t in sorted(c.theorems.items()):
        if not t.zfc or t.status != "lean" or t.kind != "implication":
            continue
        lits = list(t.hypotheses) + ([t.conclusion] if t.conclusion is not None else [])
        if all(p in allowed for p, _ in lits) and any(p in props for p, _ in lits):
            if any(p in ambient and not v for p, v in t.hypotheses):
                continue
            direct.append(t)
    return direct


def generate_meta(c, m: dict, n_independent: int) -> str:
    meta = safe_load_yaml((MONOGRAPH_DIR / "monograph.yaml").read_text(encoding="utf-8"))
    date_obj = dt.date.fromisoformat(str(meta["date"]))
    date_fmt = date_obj.strftime("%d %B %Y").lstrip("0")
    series = tex_escape(str(meta["series"]))
    title = tex_escape(str(meta["title"]))
    subtitle = tex_escape(str(meta["subtitle"]))
    version = tex_escape(str(meta["version"]))
    props = m["properties"]
    p2i = {p: i for i, p in enumerate(props)}
    cands = m["candidate_patterns"]
    zfc_set = {w["pattern"] for w in m["witnesses"]}
    n_cands = len(cands)
    n_zfc = len(zfc_set)
    # Count size-2 unresolved pairs
    c_bools = [decode_pat(x) for x in cands]
    w_bools = [decode_pat(x) for x in zfc_set]
    u2 = 0
    for i, j in combinations(range(len(props)), 2):
        for vi in (True, False):
            for vj in (True, False):
                if any(r[i] == vi and r[j] == vj for r in c_bools):
                    if not any(r[i] == vi and r[j] == vj for r in w_bools):
                        u2 += 1
    n_noeth_tot = sum(1 for r in c_bools if r[p2i["noetherian"]])
    n_noeth_wit = sum(1 for r in w_bools if r[p2i["noetherian"]])
    n_alex_tot = sum(1 for r in c_bools if r[p2i["alexandrov"]])
    n_alex_wit = sum(1 for r in w_bools if r[p2i["alexandrov"]])
    n_spec_tot = sum(1 for r in c_bools if r[p2i["sober"]] and r[p2i["compact"]] and r[p2i["compact-open-basis"]] and r[p2i["coherent"]])
    n_spec_wit = sum(1 for r in w_bools if r[p2i["sober"]] and r[p2i["compact"]] and r[p2i["compact-open-basis"]] and r[p2i["coherent"]])
    n_sc_tot = sum(1 for r in c_bools if r[p2i["sober"]] and r[p2i["compact"]] and r[p2i["locally-compact"]] and r[p2i["coherent"]])
    n_sc_wit = sum(1 for r in w_bools if r[p2i["sober"]] and r[p2i["compact"]] and r[p2i["locally-compact"]] and r[p2i["coherent"]])
    n_alg_tot = sum(1 for r in c_bools if r[p2i["b-space"]] and r[p2i["sober"]])
    n_alg_wit = sum(1 for r in w_bools if r[p2i["b-space"]] and r[p2i["sober"]])
    n_cont_tot = sum(1 for r in c_bools if r[p2i["c-space"]] and r[p2i["sober"]])
    n_cont_wit = sum(1 for r in w_bools if r[p2i["c-space"]] and r[p2i["sober"]])
    n_t2_tot = sum(1 for r in c_bools if r[p2i["t2"]])
    n_t2_wit = sum(1 for r in w_bools if r[p2i["t2"]])
    n_excls = len(direct_exclusions(c, m))
    return "\n".join([
        "% Auto-generated from monograph.yaml, the projected implications and the witnesses",
        f"\\newcommand{{\\MonographSeriesHeader}}{{{series} --- Work in Progress}}",
        f"\\newcommand{{\\MonographFullTitle}}{{{series} (WIP): {title}}}",
        f"\\newcommand{{\\MonographTitle}}{{{title}}}",
        f"\\newcommand{{\\MonographSubtitle}}{{{subtitle}}}",
        f"\\newcommand{{\\MonographVersion}}{{{version}}}",
        f"\\newcommand{{\\MonographDate}}{{{date_fmt}}}",
        f"\\newcommand{{\\MonographYear}}{{{date_obj.year}}}",
        f"\\newcommand{{\\DTNumCandidates}}{{{n_cands:,}}}",
        f"\\newcommand{{\\DTNumWitnessed}}{{{n_zfc:,}}}",
        f"\\newcommand{{\\DTNumIndependent}}{{{n_independent:,}}}",
        f"\\newcommand{{\\DTNumUnresolvedPairs}}{{{u2}}}",
        f"\\newcommand{{\\DTNumExclusions}}{{{n_excls}}}",
        f"\\newcommand{{\\DTNumTtwoTot}}{{{n_t2_tot}}}",
        f"\\newcommand{{\\DTNumTtwoWit}}{{{n_t2_wit}}}",
        f"\\newcommand{{\\DTNumAlexTot}}{{{n_alex_tot}}}",
        f"\\newcommand{{\\DTNumAlexWit}}{{{n_alex_wit}}}",
        f"\\newcommand{{\\DTNumAlgTot}}{{{n_alg_tot}}}",
        f"\\newcommand{{\\DTNumAlgWit}}{{{n_alg_wit}}}",
        f"\\newcommand{{\\DTNumContTot}}{{{n_cont_tot}}}",
        f"\\newcommand{{\\DTNumContWit}}{{{n_cont_wit}}}",
        f"\\newcommand{{\\DTNumSpecTot}}{{{n_spec_tot}}}",
        f"\\newcommand{{\\DTNumSpecWit}}{{{n_spec_wit}}}",
        f"\\newcommand{{\\DTNumStabCmpTot}}{{{n_sc_tot}}}",
        f"\\newcommand{{\\DTNumStabCmpWit}}{{{n_sc_wit}}}",
        f"\\newcommand{{\\DTNumNoethTot}}{{{n_noeth_tot}}}",
        f"\\newcommand{{\\DTNumNoethWit}}{{{n_noeth_wit}}}",
        f"\\newcommand{{\\DTNumNoethMiss}}{{{n_noeth_tot - n_noeth_wit}}}",
        "",
    ])


def generate_summary_tables(c, m, n_independent: int) -> str:
    props = m["properties"]
    p2i = {p: i for i, p in enumerate(props)}
    cands = m["candidate_patterns"]
    zfc_set = {w["pattern"] for w in m["witnesses"]}
    n_cands = len(cands)
    n_zfc = len(zfc_set)
    c_bools = [decode_pat(x) for x in cands]
    w_bools = [decode_pat(x) for x in zfc_set]

    lines = [
        "% Auto-generated summary, headline-layer, and per-property tables",
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{Classification of the 27 properties under the Kolmogorov hypothesis ($T_0$).}",
        r"\label{tab:dt-status}",
        r"\begin{tabular}{@{}lrr@{}}",
        r"\toprule",
        r"Category & Profiles & Share of candidates \\",
        r"\midrule",
        f"Allowed by the verified $\\ZFC$ implications & {n_cands:,} & 100.0\\% \\\\",
        f"Realised by verified $\\ZFC$ constructions & {n_zfc:,} & {100.0 * n_zfc / n_cands:.1f}\\% \\\\",
        f"Independent of $\\ZFC$ & {n_independent:,} & {100.0 * n_independent / n_cands:.1f}\\% \\\\",
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
        "",
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{Eight classes of spaces. Each candidate has a $\ZFC$ example or is independent of $\ZFC$.}",
        r"\label{tab:dt-headline-layers}",
        r"\begin{tabular}{@{}llrrr@{}}",
        r"\toprule",
        r"Class & Defining condition & Candidates & $\ZFC$ & Independent \\",
        r"\midrule",
    ]
    for label, formula, fn in HEADLINE_LAYERS:
        tot = sum(1 for r in c_bools if fn(r, p2i))
        wit = sum(1 for r in w_bools if fn(r, p2i))
        lines.append(f"{label} & {formula} & {tot:,} & {wit:,} & {tot - wit:,} \\\\")
    lines += [
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
        "",
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{The 27 properties grouped by theme. The last two columns count profiles realised in $\ZFC$ with and without the given property.}",
        r"\label{tab:dt-properties}",
        r"\small",
        r"\begin{tabular}{@{}lllrrr@{}}",
        r"\toprule",
        r"Property & Symbol & Group & Cand.\ ($+$) & $\ZFC$ ($+$) & $\ZFC$ ($-$) \\",
        r"\midrule",
    ]
    for gname, plist in PROP_GROUPS:
        gshort = gname.split(":")[0]
        for pid in plist:
            i = p2i[pid]
            pname = tex_escape(c.properties[pid].name)
            sym = PROP_SHORT[pid]
            cp = sum(1 for r in c_bools if r[i])
            wp = sum(1 for r in w_bools if r[i])
            wn = sum(1 for r in w_bools if not r[i])
            lines.append(f"{pname} & {sym} & {gshort} & {cp:,} & {wp:,} & {wn:,} \\\\")
    lines += [
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
        "",
    ]
    return "\n".join(lines)


def generate_quasi_table(m) -> str:
    """Count extensions by the five possible combinations of the last block."""
    def grouped(patterns):
        return Counter(p[-4:] for p in patterns)

    total = grouped(m["candidate_patterns"])
    zfc = grouped(w["pattern"] for w in m["witnesses"])
    lines = [
        "% Auto-generated quasi-metric profiles",
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{The five possibilities for quasi-metrics and play. Counts distinguish all choices of the other properties.}",
        r"\label{tab:quasi-profiles}",
        r"\begin{tabular}{@{}llllrr@{}}",
        r"\toprule",
        " & ".join(PROP_SHORT[p] for p in PROP_GROUPS[-1][1]) + r" & $\ZFC$ & Independent \\",
        r"\midrule",
    ]
    for pattern, n in sorted(total.items(), key=lambda item: item[0][::-1]):
        flags = ["Yes" if bit == "1" else "No" for bit in pattern]
        lines.append(" & ".join(flags + [str(zfc[pattern]), str(n - zfc[pattern])]) + r" \\")
    lines += [r"\bottomrule", r"\end{tabular}", r"\end{table}", ""]
    return "\n".join(lines)


def generate_implication_diagram() -> str:
    return "\n".join([
        "% Auto-generated implication web TikZ diagram",
        r"\begin{figure}[htbp]",
        r"\centering",
        r"\begin{tikzpicture}[",
        r"  node distance=0.85cm and 1.1cm,",
        r"  prop/.style={draw=linknavy, fill=boxbg, rounded corners=2pt, inner sep=3.5pt, font=\small\sffamily},",
        r"  arr/.style={-{Stealth[length=5pt]}, thick, linknavy},",
        r"  darr/.style={-{Stealth[length=5pt]}, thick, dashed, accentteal}",
        r"]",
        r"  % Left column: separation & sobriety",
        r"  \node[prop] (zd) {$\mathrm{ZD}$};",
        r"  \node[prop, below=of zd] (t2) {$T_2$};",
        r"  \node[prop, below=of t2] (kc) {$\mathrm{KC}$};",
        r"  \node[prop, below=of kc] (t1) {$T_1$};",
        r"  \node[prop, below=of t1] (td) {$T_D$};",
        r"  % Middle column: sobriety ladder",
        r"  \node[prop, right=1.8cm of kc] (sob) {$\mathrm{Sob}$};",
        r"  \node[prop, below=of sob] (wf) {$\mathrm{WF}$};",
        r"  \node[prop, below=of wf] (dsp) {$d$-sp};",
        r"  % Right column: order & local compactness ladder",
        r"  \node[prop, right=1.8cm of zd] (fin) {$\mathrm{Fin}$};",
        r"  \node[prop, below=of fin] (alex) {$\mathrm{Alex}$};",
        r"  \node[prop, below=of alex] (bsp) {$B$-sp};",
        r"  \node[prop, below=of bsp] (csp) {$C$-sp};",
        r"  \node[prop, below=of csp] (lcmp) {$\mathrm{LCmp}$};",
        r"  \node[prop, below=of lcmp] (core) {$\mathrm{Core}$};",
        r"  % Far right: Noetherian & compactness",
        r"  \node[prop, right=1.6cm of alex] (noeth) {$\mathrm{Noeth}$};",
        r"  \node[prop, below=of noeth] (cob) {$\mathrm{COB}$};",
        r"  \node[prop, below=of cob] (cmp) {$\mathrm{Cmp}$};",
        r"  \node[prop, below=of cmp] (coh) {$\mathrm{Coh}$};",
        r"  % Edges",
        r"  \draw[arr] (zd) -- (t2);",
        r"  \draw[arr] (t2) -- (kc);",
        r"  \draw[arr] (kc) -- (t1);",
        r"  \draw[arr] (t1) -- (td);",
        r"  \draw[arr] (t2) -- (sob);",
        r"  \draw[arr] (kc) -- (wf);",
        r"  \draw[arr] (sob) -- (wf);",
        r"  \draw[arr] (wf) -- (dsp);",
        r"  \draw[arr] (t1) -- (dsp);",
        r"  \draw[arr] (fin) -- (alex);",
        r"  \draw[arr] (fin) -- (noeth);",
        r"  \draw[arr] (fin) to[bend right=15] (sob);",
        r"  \draw[arr] (alex) -- (bsp);",
        r"  \draw[arr] (alex) to[bend left=10] (td);",
        r"  \draw[arr] (bsp) -- (csp);",
        r"  \draw[arr] (bsp) -- (cob);",
        r"  \draw[arr] (csp) -- (lcmp);",
        r"  \draw[arr] (cob) -- (lcmp);",
        r"  \draw[arr] (lcmp) -- (core);",
        r"  \draw[arr] (noeth) -- (cob);",
        r"  \draw[arr] (noeth) to[bend left=25] (cmp);",
        r"  \draw[arr] (noeth) to[bend left=35] (coh);",
        r"  \draw[arr] (kc) to[bend right=18] (coh);",
        r"\end{tikzpicture}",
        r"\caption{Core unary implication web among the separation, sobriety, domain-theoretic, and compactness properties under ambient $T_0$. Multi-premise collapse theorems (such as $\mathrm{WF} \land \mathrm{Core} \to \mathrm{Sob} \land \mathrm{LCmp}$, $C\text{-sp} \land d\text{-sp} \to \mathrm{Sob} \land \mathrm{Scott}$, $T_D \land C\text{-sp} \leftrightarrow \mathrm{Alex}$, and $C\text{-sp} \land \mathrm{COB} \to B\text{-sp}$) tightly couple the vertical columns.}",
        r"\label{fig:implication-web}",
        r"\end{figure}",
        "",
    ])


def generate_operator_table() -> str:
    rows = [
        (r"$T_D$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$T_1 \Rightarrow T_D$"),
        (r"$T_1$", r"$\leftrightarrow$", r"False", r"False", r"$\leftrightarrow$", r"$\leftrightarrow$"),
        (r"$\mathrm{KC}$", r"$\leftrightarrow$", r"False", r"False", r"$\Rightarrow$ factors", r"$T_2 \land \mathrm{C}_1 \Rightarrow \mathrm{KC}$"),
        (r"$T_2$", r"$\leftrightarrow$", r"False", r"False", r"$\leftrightarrow$", r"$T_2 \land \mathrm{LCmp} \leftrightarrow T_2$"),
        (r"$d$-sp", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$T_1 \Rightarrow d$-sp"),
        (r"$\mathrm{WF}$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$T_2 \Rightarrow \mathrm{WF}$"),
        (r"$\mathrm{Sob}$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$T_2 \Rightarrow \mathrm{Sob}$"),
        (r"$\mathrm{Alex}$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"fin.\ $\Rightarrow$ Alex"),
        (r"$\mathrm{Scott}$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$d$-sp $\Rightarrow$ pres.\ / ref.", r"fin.\ fac.\ / ref.", r"fin.\ $\Rightarrow$ Scott"),
        (r"$B$-sp", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"fin.\ $\Rightarrow B$-sp"),
        (r"$C$-sp", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"fin.\ $\Rightarrow C$-sp"),
        (r"$\mathrm{Core}$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$T_2$: $\mathrm{LCmp} \leftrightarrow$"),
        (r"$\mathrm{Cmp}$", r"$\leftrightarrow$", r"True", r"$\leftrightarrow$", r"$\leftrightarrow$", r"True"),
        (r"$\mathrm{LCmp}$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$T_2$: $\mathrm{LCmp} \leftrightarrow$"),
        (r"$\mathrm{COB}$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$T_2 \land \mathrm{LCmp} \land \mathrm{ZD}$"),
        (r"$\mathrm{Coh}$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"fin.\ fac.\ / ref.", r"$T_2 \Rightarrow \mathrm{Coh}$"),
        (r"$\mathrm{Noeth}$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$T_2$: fin.\ $\leftrightarrow$ Noeth"),
        (r"$\mathrm{ZD}$", r"$\leftrightarrow$", r"False", r"False", r"$\leftrightarrow$", r"$T_2 \land \mathrm{LCmp} \land \mathrm{ZD}$"),
        (r"$\mathrm{Fin}$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$"),
        (r"$\mathrm{Cnt}$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$"),
        (r"$\mathrm{C}_1$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$T_1 \land \neg\mathrm{Lin} \Rightarrow \neg\mathrm{C}_1$"),
        (r"$\mathrm{C}_2$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$T_2 \land \mathrm{LCmp} \land \mathrm{C}_2$"),
        (r"$\mathrm{Baire}$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"True", r"LCmp$\land$WF / ref.", r"$\Rightarrow$ base"),
    ]
    for p in PROP_GROUPS[-1][1]:
        rows.append((PROP_SHORT[p], *(r"$\leftrightarrow$",) * 4, "---"))
    lines = [
        "% Auto-generated operator transfer table",
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{Transfer laws on nonempty $T_0$ inputs. The symbol $\leftrightarrow$ means preservation and reflection (conjunction for binary operators). A dash indicates that no rule is given here.}",
        r"\label{tab:operator-transfers}",
        r"\small",
        r"\begin{tabular}{@{}llllll@{}}",
        r"\toprule",
        r"Property & $X \oplus Y$ & $\mathrm{Ext}_{\mathrm{op}}(X)$ & $\mathrm{Ext}_{\mathrm{cl}}(X)$ & $X \times Y$ & $\alpha(X)$ \\",
        r"\midrule",
    ]
    for r in rows:
        lines.append(" & ".join(r) + r" \\")
    lines += [
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
        "",
    ]
    return "\n".join(lines)


def generate_scott_table(m) -> str:
    """Group the locally compact Scott dcpos by the four properties in the final section."""
    index = {prop: i for i, prop in enumerate(m["properties"])}
    required = ("d-space", "scott", "locally-compact")
    grouped = ("first-countable", "sober", "compact", "baire")
    counts = Counter(
        tuple(row[index[prop]] for prop in grouped)
        for row in map(decode_pat, m["candidate_patterns"])
        if all(row[index[prop]] for prop in required)
    )
    lines = [
        "% Auto-generated classification of locally compact Scott dcpos",
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{Candidate profiles of locally compact Scott dcpos. The last row includes two independent profiles in each nonzero entry.}",
        r"\label{tab:scott-profiles}",
        r"\begin{tabular}{@{}llrrrr@{}}",
        r"\toprule",
        r"First countable & Sober & Neither & Baire only & Compact only & Both \\",
        r"\midrule",
    ]
    for first in (False, True):
        for sober in (False, True):
            flags = ["Yes" if value else "No" for value in (first, sober)]
            cells = [
                str(counts[first, sober, compact, baire])
                for compact in (False, True) for baire in (False, True)
            ]
            lines.append(" & ".join(flags + cells) + r" \\")
    lines += [
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
        "",
    ]
    return "\n".join(lines)


def generate_zfc_appendix(c, m, space_names: dict[str, str]) -> str:
    props = m["properties"]
    p2i = {p: i for i, p in enumerate(props)}
    wit_by_pat = {w["pattern"]: w for w in m["witnesses"]}
    cands = m["candidate_patterns"]

    lines = [
        "% Auto-generated headline-layer witness tables",
        r"The constructions realise \DTNumWitnessed{} distinct profiles across the 27 properties in $\ZFC$. The tables give all profiles of algebraic domains (\DTNumAlgWit{} profiles), spectral spaces (\DTNumSpecWit{} profiles), and Alexandrov $\Tzero$ spaces (\DTNumAlexWit{} profiles). The catalogue of all \DTNumWitnessed{} verified recipes is stored in \path{content/certificates/non-hausdorff-domain-theory/witnesses.json}.",
        "",
    ]

    showcase = [
        (r"Algebraic domains (\texorpdfstring{$B$-space $\land$ sober}{B-space and sober})",
         lambda r: r[p2i["b-space"]] and r[p2i["sober"]],
         ["t-d", "t1", "t2", "alexandrov", "compact", "coherent", "noetherian", "zero-dimensional", "finite", "countable", "first-countable", "second-countable"]),
        (r"Spectral spaces (\texorpdfstring{sober $\land$ compact $\land$ compact-open base $\land$ coherent}{sober, compact, compact-open base, coherent})",
         lambda r: r[p2i["sober"]] and r[p2i["compact"]] and r[p2i["compact-open-basis"]] and r[p2i["coherent"]],
         ["t-d", "t1", "t2", "alexandrov", "scott", "b-space", "noetherian", "zero-dimensional", "finite", "countable", "first-countable", "second-countable"]),
        (r"Alexandrov / Kripke \texorpdfstring{$T_0$}{T0} spaces",
         lambda r: r[p2i["alexandrov"]],
         ["t1", "d-space", "sober", "scott", "compact", "coherent", "noetherian", "finite", "countable", "baire"]),
    ]

    for title, fn, show_props in showcase:
        matching = [pat for pat in cands if fn(decode_pat(pat))]
        show_props = show_props + PROP_GROUPS[-1][1]
        if len({tuple(pat[p2i[p]] for p in show_props) for pat in matching}) != len(matching):
            raise ValueError(f"Displayed properties do not distinguish all profiles in {title}")
        lines += [
            f"\\section{{{title} ({len(matching)} profiles)}}",
            "",
            r"\begingroup\scriptsize",
            r"\begin{longtable}{@{}r>{\raggedright\arraybackslash}p{4.6cm}>{\raggedright\arraybackslash}p{8.2cm}@{}}",
            r"\toprule",
            r"\# & Positive distinguishing properties & Lean-verified witness recipe \\",
            r"\midrule",
            r"\endhead",
            r"\bottomrule",
            r"\endfoot",
        ]
        for idx, pat in enumerate(matching, 1):
            r = decode_pat(pat)
            pos = [PROP_SHORT[p] for p in show_props if r[p2i[p]]]
            pos_str = ", ".join(pos) if pos else r"\emph{(none of listed)}"
            expr = parse_expr(wit_by_pat[pat]["recipe"])
            rec_tex = format_expr_tex(expr, space_names)
            lines.append(f"{idx} & {pos_str} & {rec_tex} \\\\")
        lines += [
            r"\end{longtable}",
            r"\endgroup",
            "",
        ]
    return "\n".join(lines)


def generate_spaces_appendix(c, m, space_names: dict[str, str]) -> str:
    used: Counter[str] = Counter()
    for w in m["witnesses"]:
        for sid in extract_spaces(parse_expr(w["recipe"])):
            used[sid] += 1

    lines = [
        "% Auto-generated base-space inventory",
        f"The \\DTNumWitnessed{{}} witness recipes in the certificate use {len(used)} distinct named spaces from \\texttt{{content/spaces/}} and examples from solutions of open problems. The table counts the recipes using each named space.",
        "",
        r"\begingroup\scriptsize",
        r"\begin{longtable}{@{}r>{\raggedright\arraybackslash}p{4.8cm}>{\raggedright\arraybackslash}p{6.6cm}r@{}}",
        r"\toprule",
        r"\# & Space & Lean type and module or space id & Uses \\",
        r"\midrule",
        r"\endhead",
        r"\bottomrule",
        r"\endfoot",
    ]
    for idx, (sid, count) in enumerate(sorted(used.items(), key=lambda kv: (-kv[1], kv[0])), 1):
        sp = c.spaces[sid]
        name = tex_escape(sp.name)
        lean_info = sp.lean if isinstance(sp.lean, dict) else {}
        ltype = lean_info.get("carrier") or lean_info.get("type") or (sp.lean if isinstance(sp.lean, str) else sid)
        lmod = lean_info.get("module") or ""
        lean_str = lean_code_tex(str(ltype))
        if lmod:
            short_mod = str(lmod).replace("TopologyByExample.", "")
            lean_str += r"\newline{\tiny " + lean_code_tex(short_mod) + "}"
        lines.append(f"{idx} & {name} & {lean_str} & {count} \\\\")
    lines += [
        r"\end{longtable}",
        r"\endgroup",
        "",
    ]
    return "\n".join(lines)


def generate_theorems_appendix(c, m) -> str:
    direct = direct_exclusions(c, m)
    ambient = set(m.get("ambient") or ())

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
        "% Auto-generated exclusion theorem table",
        f"Under the ambient Kolmogorov hypothesis ($T_0$), the implications leave \\DTNumCandidates{{}} candidates. The table lists all {len(direct)} unconditional Lean-verified $\\ZFC$ implications stated directly within the 27 study properties and ambient $T_0$. Further exclusions use auxiliary properties.",
        "",
        r"\begingroup\scriptsize",
        r"\begin{longtable}{@{}r>{\raggedright\arraybackslash}p{4.0cm}>{\raggedright\arraybackslash}p{4.2cm}>{\raggedright\arraybackslash}p{4.2cm}@{}}",
        r"\toprule",
        r"\# & Implication (under $T_0$) & Theorem name & Lean declaration \\",
        r"\midrule",
        r"\endhead",
        r"\bottomrule",
        r"\endfoot",
    ]
    for idx, th in enumerate(direct, 1):
        name = tex_escape(th.name)
        decl = lean_code_tex(th.lean or th.id)
        lines.append(f"{idx} & {thm_formula(th)} & {name} & {decl} \\\\")
    lines += [
        r"\end{longtable}",
        r"\endgroup",
        "",
    ]
    return "\n".join(lines)


def bib_ascii(text: str) -> str:
    return tex_escape(text)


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
    study = c.slices[STUDY_ID]
    m = study.sparse.manifest
    if list(study.properties) != [p for _, props in PROP_GROUPS for p in props]:
        raise ValueError("Monograph property groups differ from the domain theory study")
    counts = status_rollup(c, study)["rows"]
    # The tables split each group into ZFC witnesses and independent profiles.
    if counts["candidates"] != counts["witness"] + counts["independent"]:
        raise ValueError("Domain theory has candidates outside the two classified cases")
    space_names = {sid: sp.name for sid, sp in c.spaces.items()}

    outputs = {
        "meta.tex": generate_meta(c, m, counts["independent"]),
        "summary_tables.tex": generate_summary_tables(c, m, counts["independent"]),
        "quasi_table.tex": generate_quasi_table(m),
        "implication_diagram.tex": generate_implication_diagram(),
        "operator_table.tex": generate_operator_table(),
        "frontier_table.tex": generate_scott_table(m),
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
