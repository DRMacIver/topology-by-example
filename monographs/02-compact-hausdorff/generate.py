"""Deterministic generator for data-backed LaTeX tables, diagrams, and appendices
of Topology by Example 2: Compact Hausdorff Spaces.

Reads canonical data from content/, data/sources/index.yaml, and
content/certificates/compact-hausdorff/manifest.json.
"""
from __future__ import annotations

import argparse
import datetime as dt
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

MONOGRAPH_DIR = Path(__file__).resolve().parent
ROOT = MONOGRAPH_DIR.parents[1]
sys.path.insert(0, str(ROOT / "src"))

from topology_by_example.content import load_content, parse_expr, space_requirements
from topology_by_example.monograph_bib import BibliographyError, cited_entries
from topology_by_example.slices import row_str
from topology_by_example.sparse_studies import recipe_pattern
from topology_by_example.yaml_load import safe_load_yaml

STUDY_ID = "compact-hausdorff"
GEN_DIR = MONOGRAPH_DIR / "generated"

PROP_SHORT = {
    "finite": r"$\mathrm{Fin}$",
    "countable": r"$\mathrm{Cnt}$",
    "cardinality-at-most-c": r"$|X|\le\mathfrak{c}$",
    "weight-at-most-c": r"$w\le\mathfrak{c}$",
    "metrizable": r"$\mathrm{Met}$",
    "separable": r"$\mathrm{Sep}$",
    "countable-chain-condition": r"$\mathrm{ccc}$",
    "first-countable": r"$\mathrm{C}_1$",
    "frechet-urysohn": r"$\mathrm{FU}$",
    "sequential": r"$\mathrm{Seq}$",
    "countable-tightness": r"$t\le\omega$",
    "radial": r"$\mathrm{Rad}$",
    "sequentially-compact": r"$\mathrm{SeqC}$",
    "has-nontrivial-convergent-sequence": r"$\mathrm{Conv}$",
    "contains-beta-nat": r"$\beta\mathbb{N}$",
    "perfectly-normal": r"$T_6^*$",
    "hereditarily-paracompact": r"$\mathrm{hPar}$",
    "completely-normal": r"$T_5^*$",
    "hereditarily-separable": r"$\mathrm{hSep}$",
    "scattered": r"$\mathrm{Sc}$",
    "zero-dimensional": r"$\mathrm{ZD}$",
    "extremally-disconnected": r"$\mathrm{ED}$",
    "f-space": r"$F$",
    "linearly-orderable": r"$\mathrm{LO}$",
    "dyadic": r"$\mathrm{Dy}$",
    "eberlein-compact": r"$\mathrm{Eb}$",
    "corson-compact": r"$\mathrm{Cor}$",
    "connected": r"$\mathrm{C}$",
    # Ambient / auxiliary
    "compact": r"$\mathrm{Cmp}$",
    "t2": r"$T_2$",
    "t1": r"$T_1$",
    "normal": r"$T_4^*$",
    "second-countable": r"$\mathrm{C}_2$",
    "lindelof": r"$\mathrm{Lin}$",
    "paracompact": r"$\mathrm{Par}$",
    "weakly-locally-compact": r"$\mathrm{WLC}$",
    "locally-compact": r"$\mathrm{LCmp}$",
    "has-closed-point": r"$\mathrm{cp}$",
    "discrete": r"$\mathrm{Disc}$",
}

PROP_GROUPS = [
    ("Size and cardinal bounds", [
        "finite", "countable", "cardinality-at-most-c", "weight-at-most-c",
        "metrizable", "separable", "countable-chain-condition",
    ]),
    ("Convergence and Efimov-type", [
        "first-countable", "frechet-urysohn", "sequential", "countable-tightness",
        "radial", "sequentially-compact", "has-nontrivial-convergent-sequence",
        "contains-beta-nat",
    ]),
    ("Hereditary separation and separability", [
        "perfectly-normal", "hereditarily-paracompact", "completely-normal",
        "hereditarily-separable",
    ]),
    ("Structural classes of compacta", [
        "scattered", "zero-dimensional", "extremally-disconnected", "f-space",
        "linearly-orderable", "dyadic", "eberlein-compact", "corson-compact",
    ]),
    ("Connectedness", [
        "connected",
    ]),
]

OP_DISPLAY = {
    "sum": r"\oplus",
    "product": r"\times",
    "wedge": r"\vee",
    "uniform-cone": r"\mathrm{Cone}",
    "countable-power": r"(-)^{\omega}",
    "one-point-compactification": r"\alpha",
}

AXIOM_SHORT = {
    "binary-souslin-tree": r"$\mathsf{ST}$",
    "diamond": r"$\diamondsuit$",
    "bounding-number-aleph-one": r"$\mathfrak{b}=\aleph_1$",
    "tower-number-aleph-one": r"$\mathfrak{t}=\aleph_1$",
    "~tower-number-aleph-one": r"$\mathfrak{t}>\aleph_1$",
    "tower-number-continuum": r"$\mathfrak{t}=\mathfrak{c}$",
    "splitting-number-aleph-one": r"$\mathfrak{s}=\aleph_1$",
    "~splitting-number-aleph-one": r"$\mathfrak{s}>\aleph_1$",
    "continuum-power-aleph-one": r"$2^{\aleph_1}=\mathfrak{c}$",
    "~continuum-power-aleph-one": r"$2^{\aleph_1}>\mathfrak{c}$",
    "ch": r"$\mathsf{CH}$",
    "~ch": r"$\neg\mathsf{CH}$",
    "martins-axiom-aleph-one": r"$\mathsf{MA}(\aleph_1)$",
    "martins-axiom-sigma-centred": r"$\mathsf{MA}(\sigma\text{-centred})$",
    "pseudo-intersection-number-continuum": r"$\mathfrak{p}=\mathfrak{c}$",
    "nsv-tower": r"$\mathsf{NSV}$",
    "sigma-centred-nsv-tower": r"$\mathsf{NSV}_{\sigma}$",
    "oca": r"$\mathsf{OCA}$",
    "diamond-for-stationary-systems": r"$\diamondsuit_{\mathrm{stat}}$",
    "pfa": r"$\mathsf{PFA}$",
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
        "\u1d9c": r"$^c$",
        "\u27e8": r"$\langle$",
        "\u27e9": r"$\rangle$",
        "\U0001d520": r"$\mathfrak{c}$",
        "\U0001d51f": r"$\mathfrak{b}$",
        "\U0001d52d": r"$\mathfrak{p}$",
        "\U0001d530": r"$\mathfrak{s}$",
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
    if op == "uniform-cone":
        return r"$\mathrm{Cone}$(" + format_expr_tex(args[0], space_names, True) + ")"
    if op == "one-point-compactification":
        return r"$\alpha$(" + format_expr_tex(args[0], space_names, True) + ")"
    if op == "countable-power":
        return "(" + format_expr_tex(args[0], space_names, True) + r")$^{\omega}$"
    sym = OP_DISPLAY.get(op, tex_escape(op))
    inner = ", ".join(format_expr_tex(a, space_names, True) for a in args)
    return f"${sym}$({inner})"


def generate_meta() -> str:
    """Emit generated/meta.tex from monograph.yaml so title, volume, version, and date stay in sync."""
    meta = safe_load_yaml((MONOGRAPH_DIR / "monograph.yaml").read_text(encoding="utf-8"))
    series = str(meta.get("series", "Topology by Example"))
    status = str(meta.get("status", "series"))
    volume = meta.get("volume")
    title = str(meta["title"])
    subtitle = str(meta.get("subtitle", ""))
    version = str(meta["version"])
    iso_date = str(meta["date"])
    parsed_date = dt.date.fromisoformat(iso_date)
    human_date = f"{parsed_date.day} {parsed_date.strftime('%B %Y')}"
    year = str(parsed_date.year)

    if status == "series" and volume is not None:
        header = f"{series.upper()} \\textbullet\\ VOLUME~{volume}"
        full_title = f"{series} {volume}: {title}"
    else:
        header = f"{series.upper()} \\textbullet\\ WORK IN PROGRESS"
        full_title = f"{series} WIP: {title}"

    return "\n".join([
        "% Auto-generated from monograph.yaml by generate.py",
        f"\\newcommand{{\\MonographSeries}}{{{tex_escape(series)}}}",
        f"\\newcommand{{\\MonographSeriesHeader}}{{{header}}}",
        f"\\newcommand{{\\MonographTitle}}{{{tex_escape(title)}}}",
        f"\\newcommand{{\\MonographSubtitle}}{{{tex_escape(subtitle)}}}",
        f"\\newcommand{{\\MonographFullTitle}}{{{tex_escape(full_title)}}}",
        f"\\newcommand{{\\MonographVersion}}{{{tex_escape(version)}}}",
        f"\\newcommand{{\\MonographDate}}{{{tex_escape(human_date)}}}",
        f"\\newcommand{{\\MonographISODate}}{{{tex_escape(iso_date)}}}",
        f"\\newcommand{{\\MonographYear}}{{{year}}}",
        "",
    ])


# Little-endian study words proved by CompactExtraProfiles. Append these after
# the original recipes so that existing construction numbers remain stable.
EXTRA_RECIPES = {
    16488: r"$H$ $\oplus$ identified-pair quotient of $\beta\N$",
    16456: r"No.~180 $\oplus$ Lebesgue measure algebra Stone space",
    16448: r"No.~180 $\oplus$ Stone space of the measure algebra on $2^{2^{\cont}}$",
    1064940: r"Double arrow square $\times$ Cantor space",
    201539468: r"Filled Corson tree $K$",
    201539340: r"$K$ $\vee$ compact uncountable star",
    201539328: r"$K$ $\vee$ compact supercontinuum star",
    134234216: r"Oscillating cone over $\beta\N/(p\sim q)$",
    134234184: r"Oscillating cone over $\beta\N/(p\sim q)\oplus S(\mathcal M)$",
    134234176: r"Oscillating cone over $\beta\N/(p\sim q)\oplus S(\mathcal M_{2^{\cont}})$",
}
EXTRA_ZFC = {format(w, "028b")[::-1] for w in EXTRA_RECIPES}


# Keep the original construction numbers in both appendices. These three
# words have study recipes, unlike some of the ten construction theorems.
SLALOM_ZFC = {row_str(w, 28) for w in (12364, 1060940, 134230092)}


def terminal_recipes():
    """The words of LargeSequentialProfiles.twenty and .four, in study bit order."""
    rows = {}
    for extra, partner in [
        (0, r"Fort compactum"),
        (64, r"Suslin double arrow"),
        (96, r"Suslin--Parovi\v{c}enko compactum (zero-dimensional)"),
        (262240, r"Cantor space"),
    ]:
        for normal, seed in [(131072, r"$H$"), (0, r"$(H\times 2^\omega)$")]:
            base = 13320 + extra + normal
            recipe = seed + r" $\oplus$ " + partner
            rows[base + 1048576] = recipe
            rows[base] = recipe + r" $\oplus[0,1]$"
            if normal:
                rows[base - normal + 134217728] = "Uniform cone on " + recipe
    for extra, partner in [
        (0, "compact uncountable star"),
        (64, "compact Suslin interval"),
        (96, r"Suslin--Parovi\v{c}enko cone"),
        (262240, "unit interval"),
    ]:
        rows[13320 + extra + 131072 + 134217728] = r"$J\vee$ " + partner
    return {format(word, "028b")[::-1]: (tex, ("diamond",)) for word, tex in rows.items()}


TERMINAL = terminal_recipes()


def generate_summary_tables(c, m, cond_by_pat) -> str:
    props = m["properties"]
    cands = m["candidate_patterns"]
    zfc_set = {w["pattern"] for w in m["witnesses"]}
    zfc_set.update(EXTRA_ZFC)
    cond_set = set(cond_by_pat) - zfc_set
    all_w = zfc_set | cond_set
    n_cands = len(cands)
    n_zfc = len(zfc_set)
    n_cond = len(cond_set)
    n_res = len(all_w)
    n_unres = n_cands - n_res
    ax_counts = Counter(tuple(cond_by_pat[pat][1]) for pat in cond_set)
    n_st = ax_counts[("binary-souslin-tree",)]
    n_b1 = ax_counts[("bounding-number-aleph-one",)]
    n_ch = ax_counts[("ch",)]
    n_diam = ax_counts[("diamond",)]
    n_nsv = sum(
        cnt for axs, cnt in ax_counts.items()
        if "nsv-tower" in axs or "sigma-centred-nsv-tower" in axs
    )
    n_ma = sum(
        cnt for axs, cnt in ax_counts.items()
        if "martins-axiom-sigma-centred" in axs and "sigma-centred-nsv-tower" not in axs
    )
    n_other = n_cond - n_st - n_b1 - n_ch - n_diam - n_ma - n_nsv

    lines = [
        "% Auto-generated summary and per-property coverage tables",
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{Current status of the 28-property Compact Hausdorff classification (ambient hypotheses $\mathrm{Cmp} \land T_2$, total space $2^{28} = 268{,}435{,}456$ truth assignments).}",
        r"\label{tab:ch-status}",
        r"\begin{tabular}{@{}p{9.6cm}rr@{}}",
        r"\toprule",
        r"Category & Profiles & Share of candidates \\",
        r"\midrule",
        f"Candidate cover (after $\\ZFC$ exclusion theorems) & {n_cands:,} & 100.0\\% \\\\",
        f"Realised in $\\ZFC$ (verified in Lean~4) & {n_zfc:,} & {100.0 * n_zfc / n_cands:.1f}\\% \\\\",
        f"Realised conditionally only ($\\diamondsuit$: {n_diam}, $\\mathfrak{{s}}/2^{{\\aleph_1}}$: {n_other}, $\\CH$: {n_ch}, $\\ST$: {n_st}, $\\mathfrak{{b}}=\\aleph_1$: {n_b1}, $\\mathsf{{MA}}(\\sigma\\text{{-centred}})+\\neg\\CH$: {n_ma}, $\\mathsf{{NSV}}/\\mathsf{{NSV}}_{{\\sigma}}$: {n_nsv}) & {n_cond:,} & {100.0 * n_cond / n_cands:.1f}\\% \\\\",
        r"\midrule",
        f"Total resolved profiles & {n_res:,} & {100.0 * n_res / n_cands:.1f}\\% \\\\",
        f"Remaining unresolved candidates & {n_unres:,} & {100.0 * n_unres / n_cands:.1f}\\% \\\\",
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
        "",
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{Per-property distribution across the " + f"{n_cands:,}" + r" candidates, " + f"{n_zfc:,}" + r" $\ZFC$ witnesses, and " + f"{n_cond:,}" + r" conditional-only witnesses.}",
        r"\label{tab:ch-property-coverage}",
        r"\scriptsize",
        r"\begin{tabular}{@{}l c r r r r r r@{}}",
        r"\toprule",
        r"Property & Sym. & Cand.\ T & Cand.\ F & $\ZFC$ T & $\ZFC$ F & Cond.\ T & Cond.\ F \\",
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
            kt = sum(1 for pat in cond_set if pat[i] == "1")
            kf = n_cond - kt
            pname = tex_escape(c.properties[p].name)
            lines.append(
                f"{pname} & {PROP_SHORT[p]} & {ct} & {cf} & {zt} & {zf} & {kt} & {kf} \\\\"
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
        "% Auto-generated implication Hasse diagrams for Compact Hausdorff properties",
        r"\begin{figure}[htbp]",
        r"\centering",
        r"\begin{tikzpicture}[",
        r"  node distance=1.05cm and 1.35cm,",
        r"  prop/.style={draw=linknavy!65, fill=boxbg, rounded corners=2pt, inner sep=3.5pt, font=\scriptsize\sffamily, align=center},",
        r"  arr/.style={-{Stealth[length=2.2mm]}, thick, linknavy!80}",
        r"]",
        r"  \node[prop] (fin) {$\mathrm{Fin}$};",
        r"  \node[prop, right=of fin] (cnt) {$\mathrm{Cnt}$};",
        r"  \node[prop, right=of cnt] (met) {$\mathrm{Met}$};",
        r"  \node[prop, right=of met] (c1) {$\mathrm{C}_1$};",
        r"  \node[prop, right=of c1] (fu) {$\mathrm{FU}$};",
        r"  \node[prop, right=of fu] (seq) {$\mathrm{Seq}$};",
        r"  \node[prop, right=of seq] (ct) {$t\le\omega$};",
        r"  \node[prop, below=0.95cm of fu] (rad) {$\mathrm{Rad}$};",
        r"  \node[prop, below=0.95cm of seq] (seqc) {$\mathrm{SeqC}$};",
        r"  \node[prop, below=0.95cm of ct] (nbn) {$\neg\beta\mathbb{N}$};",
        r"  \node[prop, below=0.95cm of c1] (t6) {$T_6^*$};",
        r"  \node[prop, below=0.95cm of met] (hpar) {$\mathrm{hPar}$};",
        r"  \node[prop, below=0.95cm of cnt] (t5) {$T_5^*$};",
        r"  \node[prop, below=0.95cm of t6] (eb) {$\mathrm{Eb}$};",
        r"  \node[prop, below=0.95cm of rad] (cor) {$\mathrm{Cor}$};",
        r"  \node[prop, below=0.95cm of hpar] (lo) {$\mathrm{LO}$};",
        r"  \draw[arr] (fin) -- (cnt);",
        r"  \draw[arr] (cnt) -- (met);",
        r"  \draw[arr] (met) -- (c1);",
        r"  \draw[arr] (c1) -- (fu);",
        r"  \draw[arr] (fu) -- (seq);",
        r"  \draw[arr] (seq) -- (ct);",
        r"  \draw[arr] (fu) -- (rad);",
        r"  \draw[arr] (rad) -- (seqc);",
        r"  \draw[arr] (seq) -- (seqc);",
        r"  \draw[arr] (seqc) -- (nbn);",
        r"  \draw[arr] (met) -- (t6);",
        r"  \draw[arr] (t6) -- (hpar);",
        r"  \draw[arr] (t6) -- (c1);",
        r"  \draw[arr] (hpar) -- (t5);",
        r"  \draw[arr] (hpar) to[bend left=18] (fu);",
        r"  \draw[arr] (met) to[bend right=25] (eb);",
        r"  \draw[arr] (eb) -- (cor);",
        r"  \draw[arr] (cor) -- (fu);",
        r"  \draw[arr] (lo) to[bend right=15] (rad);",
        r"  \draw[arr] (lo) -- (t5);",
        r"\end{tikzpicture}",
        r"\caption{Selected principal implications among the convergence, hereditary separation, and functional-analytic properties under the ambient compact Hausdorff hypothesis ($\mathrm{Cmp} \land T_2$).}",
        r"\label{fig:ch-hasse}",
        r"\end{figure}",
        "",
    ])


def generate_operator_table(c, m) -> str:
    props = m["properties"]
    ops = [
        ("sum", r"$\oplus$"),
        ("product", r"$\times$"),
        ("wedge", r"$\vee$"),
        ("uniform-cone", r"$\mathrm{Cone}$"),
        ("countable-power", r"$(-)^\omega$"),
        ("one-point-compactification", r"$\alpha$"),
    ]
    clauses_by: dict[tuple[str, str], list] = defaultdict(list)
    for t in c.theorems.values():
        if not t.operator or t.status != "lean":
            continue
        has_nontriv = any(cond == "nontrivial" for _, cond in (t.conditions or ()))
        for cl in t.clauses:
            res_lits = [(prop, pol) for role, prop, pol in cl if role == "result"]
            if len(res_lits) == 1:
                clauses_by[(res_lits[0][0], t.operator)].append((cl, res_lits[0][1], has_nontriv))

    def summarize_cell(prop: str, op_id: str) -> str:
        items = clauses_by.get((prop, op_id), [])
        if not items:
            return r"$\cdot$"
        has_force_t = has_force_f = has_pres = has_refl = has_cond = False
        for cl, res_pol, has_nontriv in items:
            arg_lits = [(role, p, pol) for role, p, pol in cl if role != "result"]
            non_cp = [(r, p, pol) for r, p, pol in arg_lits if p != "has-closed-point"]
            if has_nontriv:
                has_cond = True
                continue
            if not non_cp:
                if res_pol:
                    has_force_t = True
                else:
                    has_force_f = True
            elif all(p == prop for _, p, _ in non_cp):
                if res_pol and all(not pol for _, _, pol in non_cp):
                    has_pres = True
                elif (not res_pol) and all(pol for _, _, pol in non_cp):
                    has_refl = True
                else:
                    has_cond = True
            else:
                has_cond = True
        if has_force_t:
            return r"\textbf{T}"
        if has_force_f:
            return r"\textbf{F}"
        if has_pres and has_refl:
            return r"$\leftrightarrow$"
        if has_pres:
            return r"$\Rightarrow$"
        if has_refl and has_cond:
            return r"$\Leftarrow^\ast$"
        if has_refl:
            return r"$\Leftarrow$"
        return r"$\ast$"

    lines = [
        "% Auto-generated 28-property x 6-operator transfer table",
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{Direct Lean-verified operator transfer laws across the twenty-eight study properties for our six compact-preserving and compactifying operators. \textbf{T}/\textbf{F}: forced true/false; $\leftrightarrow$: preserved and reflected (disjunctive on $\oplus$, $\vee$, and $\times$ for $\mathrm{Conv}$ and $\beta\mathbb{N}$); $\Rightarrow$: preserved (disjunctive on $\times$ for $\beta\mathbb{N}$); $\Leftarrow$: reflected; $\Leftarrow^\ast$: reflected with conditional transfer; $\ast$: conditional transfer depending on auxiliary hypotheses (such as compactness, Hausdorffness, local compactness, or nontriviality); $\cdot$: no direct single-property transfer theorem recorded (even when implied via another property, e.g.\ $\mathrm{Cone}$ is directly proved arc connected and hence connected).}",
        r"\label{tab:ch-operator-transfers}",
        r"\scriptsize",
        r"\begin{tabular}{@{}lcccccc@{}}",
        r"\toprule",
        "Property & " + " & ".join(sym for _, sym in ops) + r" \\",
        r"\midrule",
    ]
    for gi, (_, plist) in enumerate(PROP_GROUPS):
        if gi > 0:
            lines.append(r"\midrule")
        for p in plist:
            pname = f"{tex_escape(c.properties[p].name)} ({PROP_SHORT[p]})"
            cells = [summarize_cell(p, op_id) for op_id, _ in ops]
            lines.append(f"{pname} & " + " & ".join(cells) + r" \\")
    lines += [
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
        "",
    ]
    return "\n".join(lines)


def generate_frontier_table(c, m, cond_by_pat) -> str:
    props = m["properties"]
    cands = m["candidate_patterns"]
    all_w = {w["pattern"] for w in m["witnesses"]} | set(cond_by_pat)

    def lit_tex(p: str, val: str) -> str:
        return PROP_SHORT[p] if val == "1" else r"$\neg$" + PROP_SHORT[p]

    f2 = []
    for i in range(len(props)):
        for j in range(i + 1, len(props)):
            for vi in ("0", "1"):
                for vj in ("0", "1"):
                    cnt = sum(1 for pat in cands if pat[i] == vi and pat[j] == vj)
                    if cnt > 0 and not any(pat[i] == vi and pat[j] == vj for pat in all_w):
                        f2.append((cnt, props[i], vi, props[j], vj))
    f2.sort(reverse=True)

    notes = {
        ("sequentially-compact", "0", "contains-beta-nat", "0"):
            r"Related to Efimov's problem and the splitting number $\mathfrak{s}$ (realised by $2^{\omega_1}$ when $\mathfrak{s}=\aleph_1 < \mathfrak{c}$ or by Fedorchuk's compactum under $\diamondsuit$).",
        ("countable-tightness", "1", "sequentially-compact", "0"):
            r"Independent of $\ZFC$: refuted under $\mathsf{PFA}$ (Balogh~1989); realised under $\diamondsuit$ by Fedorchuk's compactum.",
        ("sequentially-compact", "0", "completely-normal", "1"):
            r"Independent of $\ZFC$: refuted under $\mathsf{PFA}$ (Nyikos--Soukup--Veli\v{c}kovi\'c); realised under $\diamondsuit$ by Fedorchuk's $T_5^*$ compactum.",
        ("cardinality-at-most-c", "1", "sequentially-compact", "0"):
            r"Independent of $\ZFC$: refuted under $\CH$ since $|X| < 2^{\mathfrak{t}}$ forces sequential compactness; realised by $2^{\omega_1}$ when $\mathfrak{s}=\aleph_1$ and $2^{\aleph_1}=\mathfrak{c}$.",
        ("sequentially-compact", "0", "hereditarily-separable", "1"):
            r"Independent of $\ZFC$: refuted under $\mathsf{PFA}$; realised under $\diamondsuit$ by Fedorchuk's compact S-space.",
        ("cardinality-at-most-c", "0", "hereditarily-separable", "1"):
            r"Independent of $\ZFC$: refuted under $\mathsf{PFA}$ (no S-spaces, so compact $\mathrm{hSep}$ implies first countable and $|X|\le\mathfrak{c}$); realised under $\diamondsuit$ by Fedorchuk's compactum of cardinality $2^{\mathfrak{c}}$.",
    }

    if not f2:
        f3 = []
        n_props = len(props)

        def literal_sets(patterns):
            """For each coordinate and value, the patterns with that value there, as a bit set
            (bit ``n`` for the ``n``-th pattern): a triple of literals is counted by one
            intersection instead of a pass over all the patterns."""
            sets = [{"0": 0, "1": 0} for _ in range(n_props)]
            for n, pat in enumerate(patterns):
                for i in range(n_props):
                    sets[i][pat[i]] |= 1 << n
            return sets

        cand_sets, wit_sets = literal_sets(cands), literal_sets(all_w)
        for i in range(n_props):
            for j in range(i + 1, n_props):
                for k in range(j + 1, n_props):
                    for vi in ("0", "1"):
                        for vj in ("0", "1"):
                            for vk in ("0", "1"):
                                cnt = (cand_sets[i][vi] & cand_sets[j][vj] & cand_sets[k][vk]).bit_count()
                                if cnt > 0 and not wit_sets[i][vi] & wit_sets[j][vj] & wit_sets[k][vk]:
                                    f3.append((cnt, props[i], vi, props[j], vj, props[k], vk))
        f3.sort(reverse=True)
        shown_phrase = (
            f"all {len(f3)}" if len(f3) <= 15 else f"the top 15 of {len(f3)}"
        )
        lines = [
            "% Auto-generated size-3 frontier table (0 remaining size-<=2 frontier pairs)",
            r"\begin{table}[htbp]",
            r"\centering",
            f"\\caption{{All 1,568 literal combinations of size $\\le 2$ (56 singletons and 1,512 signed pairs) are now 100\\% resolved. These are {shown_phrase} missing triples among the {len(cands) - len(all_w)} candidates without certified witnesses. Published models supply triples 1 and 5.}}",
            r"\label{tab:ch-frontier-size2}",
            r"\scriptsize",
            r"\begin{tabular}{@{}r l r@{}}",
            r"\toprule",
            r"\textbf{\#} & \textbf{Unresolved size-3 combination} & \textbf{Unresolved cands.} \\",
            r"\midrule",
        ]
        for r_idx, (cnt, pi, vi, pj, vj, pk, vk) in enumerate(f3[:15], 1):
            triple_tex = f"{lit_tex(pi, vi)} $\\land$ {lit_tex(pj, vj)} $\\land$ {lit_tex(pk, vk)}"
            lines.append(f"{r_idx} & {triple_tex} & {cnt} \\\\")
        lines += [
            r"\bottomrule",
            r"\end{tabular}",
            r"\end{table}",
            "",
        ]
        # Match SmallTightProfiles.nine and .three by the distinguishing flags.
        small = {
            p for p in set(cands) - all_w
            if p[2] == p[10] == p[13] == "1" and p[12] == p[17] == "0"
        }
        words = {(p[18], p[5], p[6], p[20], p[27]): int(p[::-1], 2) for p in small}
        rows = [
            ("000", r"Non-$\mathrm{ccc}$", [9228, 1057804, 134226956]),
            ("011", r"Separable, not $\mathrm{hSep}$", [9324, 1057900, 134227052]),
            ("001", r"$\mathrm{ccc}$, nonseparable", [9292, 1057868, 134227020]),
            ("111", r"$\mathrm{hSep}$", [271468, 1320044, 134489196]),
        ]
        efimov = {format(n, "028b")[::-1] for n in (1049708, 1049612)}
        if not efimov <= set(cands) - all_w - small:
            raise ValueError("Review SmallEfimov.branch")
        covered = [i for i, (_, a, x, b, y, c, z) in enumerate(f3, 1)
                   if any(p[props.index(a)] == x and p[props.index(b)] == y
                          and p[props.index(c)] == z for p in small | efimov)]
        if len(f3) != 6 or len(small) != 12 or covered != [1, 5]:
            raise ValueError("Review published small compacta and frontier")
        lines += [
            r"\begin{table}[htbp]\centering\small",
            r"\caption{The twelve witnesses with convergent sequences in \cref{sec:small-tight}. "
            r"Each integer codes the full profile with the first property in bit zero. "
            r"Mixed means disconnected and not zero-dimensional.}",
            r"\label{tab:small-tight}",
            r"\begin{tabular}{lrrr}\toprule",
            r"Density & Mixed & Zero-dimensional & Connected \\\midrule",
        ]
        for flags, label, expected in rows:
            actual = [words[tuple(flags + shape)] for shape in ("00", "10", "01")]
            if actual != expected:
                raise ValueError(f"Check SmallTightProfiles for {label}: {actual}")
            lines.append(label + " & " + " & ".join(map(str, actual)) + r" \\")
        lines += [r"\bottomrule\end{tabular}\end{table}", ""]
        return "\n".join(lines)

    lines = [
        "% Auto-generated size-<=2 frontier table",
        r"\begin{table}[htbp]",
        r"\centering",
        f"\\caption{{The complete list of {len(f2)} remaining size-$\\le 2$ unresolved frontier pairs (out of all 1,568 literal combinations of size $\\le 2$: 56 singletons and 1,512 signed pairs across the 28 properties). Every remaining pair reflects set-theoretic independence or an open problem in $\\ZFC$.}}",
        r"\label{tab:ch-frontier-size2}",
        r"\scriptsize",
        r"\begin{tabular}{@{}r l r p{7.6cm}@{}}",
        r"\toprule",
        r"\textbf{\#} & \textbf{Unresolved pair} & \textbf{Cands.} & \textbf{Set-theoretic status (literature)} \\",
        r"\midrule",
    ]
    for k, (cnt, pi, vi, pj, vj) in enumerate(f2, 1):
        pair_tex = f"{lit_tex(pi, vi)} $\\land$ {lit_tex(pj, vj)}"
        note = notes.get((pi, vi, pj, vj), r"Unresolved in the current library.")
        lines.append(f"{k} & {pair_tex} & {cnt} & {note} \\\\")
    lines += [
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
        "",
    ]
    return "\n".join(lines)


def summarize_profile(props: list[str], pat: str) -> str:
    idx = {p: i for i, p in enumerate(props)}
    def has(p: str) -> bool:
        return pat[idx[p]] == "1"
    tags = []
    if has("finite"):
        tags.append(r"$\mathrm{Fin}$")
    elif has("countable"):
        tags.append(r"$\mathrm{Cnt}$")
    elif has("metrizable"):
        tags.append(r"$\mathrm{Met}$")
    elif has("first-countable"):
        tags.append(r"$\mathrm{C}_1$")
    elif has("frechet-urysohn"):
        tags.append(r"$\mathrm{FU}$")
    elif has("sequential"):
        tags.append(r"$\mathrm{Seq}$")
    elif has("countable-tightness"):
        tags.append(r"$t\le\omega$")
    elif has("radial"):
        tags.append(r"$\mathrm{Rad}$")
    elif has("sequentially-compact"):
        tags.append(r"$\mathrm{SeqC}$")
    elif has("has-nontrivial-convergent-sequence"):
        tags.append(r"$\mathrm{Conv}$")
    else:
        tags.append(r"$\neg\mathrm{Conv}$")

    if has("eberlein-compact"):
        tags.append(r"$\mathrm{Eb}$")
    elif has("corson-compact"):
        tags.append(r"$\mathrm{Cor}$")
    if has("dyadic"):
        tags.append(r"$\mathrm{Dy}$")
    if has("linearly-orderable"):
        tags.append(r"$\mathrm{LO}$")
    if has("extremally-disconnected"):
        tags.append(r"$\mathrm{ED}$")
    elif has("f-space"):
        tags.append(r"$F$")
    if has("scattered"):
        tags.append(r"$\mathrm{Sc}$")
    elif has("zero-dimensional"):
        tags.append(r"$\mathrm{ZD}$")
    if has("connected"):
        tags.append(r"$\mathrm{C}$")
    if has("perfectly-normal"):
        tags.append(r"$T_6^*$")
    elif has("hereditarily-paracompact"):
        tags.append(r"$\mathrm{hPar}$")
    elif has("completely-normal"):
        tags.append(r"$T_5^*$")
    if has("hereditarily-separable"):
        tags.append(r"$\mathrm{hSep}$")
    elif has("separable"):
        tags.append(r"$\mathrm{Sep}$")
    elif has("countable-chain-condition"):
        tags.append(r"$\mathrm{ccc}$")
    if not has("weight-at-most-c"):
        tags.append(r"$w>\mathfrak{c}$")
    return ", ".join(tags)


def generate_zfc_appendix(c, m, space_names) -> str:
    props = m["properties"]
    rows = []
    slalom = []
    for w in m["witnesses"]:
        rec = w["recipe"]
        pat = w["pattern"]
        target = slalom if pat in SLALOM_ZFC else rows
        target.append((rec, pat, summarize_profile(props, pat)))
    rows.sort(key=lambda item: (0 if "(" not in item[0] else 1, item[0]))

    lines = [
        "% Auto-generated table of the ZFC Compact Hausdorff witnesses",
        f"This table lists the {len(rows) + len(EXTRA_ZFC) + len(slalom)} distinct profiles realised in $\\ZFC$ by Lean-verified compact Hausdorff spaces and operator constructions, with the final thirteen constructions explained in \\cref{{sec:extra-zfc}}.",
        "",
        r"\begingroup\scriptsize",
        r"\begin{longtable}{@{}r >{\raggedright\arraybackslash}p{7.4cm} >{\raggedright\arraybackslash}p{6.2cm}@{}}",
        r"\toprule",
        r"\textbf{\#} & \textbf{Verified $\ZFC$ witness construction} & \textbf{Key structural signature} \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"\textbf{\#} & \textbf{Verified $\ZFC$ witness construction} & \textbf{Key structural signature} \\",
        r"\midrule",
        r"\endhead",
        r"\bottomrule",
        r"\endfoot",
    ]
    recipes = [(format_expr_tex(parse_expr(rec), space_names), sig) for rec, _, sig in rows]
    recipes.extend((recipe, summarize_profile(props, row_str(word, 28)))
                   for word, recipe in EXTRA_RECIPES.items())
    recipes.extend((format_expr_tex(parse_expr(rec), space_names), sig)
                   for rec, _, sig in sorted(slalom, key=lambda r: r[1]))
    for i, (recipe, sig) in enumerate(recipes, 1):
        lines.append(f"{i} & {recipe} & {sig} \\\\")
    lines += [r"\end{longtable}", r"\endgroup", ""]
    return "\n".join(lines)


def exclusion_index(m, conditional):
    """Assign each profile to its first applicable exclusion in the synthesis table."""
    rules = [
        ("thm:ma-suslin-elim", "linearly-orderable countable-chain-condition ~separable"),
        ("thm:ma-szentmiklossy", "perfectly-normal ~hereditarily-separable"),
        ("thm:ma-szentmiklossy-s", "hereditarily-separable ~perfectly-normal"),
        ("thm:ma-corson-ccc", "corson-compact countable-chain-condition ~metrizable"),
        ("thm:ma-sapirovskii-sep", "countable-chain-condition countable-tightness ~separable"),
        ("cor:ch-card-seqc", "cardinality-at-most-c ~sequentially-compact"),
        ("thm:ch-ed-weight-ccc", "extremally-disconnected weight-at-most-c ~countable-chain-condition"),
        ("thm:jones-scattered-hsep", "separable scattered completely-normal ~hereditarily-separable"),
        ("thm:not-two-pow-ccc-t5-tight", "countable-chain-condition completely-normal ~countable-tightness"),
        ("thm:watson-fleissner-corson", "corson-compact completely-normal ~hereditarily-paracompact"),
        ("thm:pfa-dow-juhasz", "countable-tightness weight-at-most-c ~cardinality-at-most-c"),
        ("cor:dyadic-ch", "dyadic ~metrizable ~contains-beta-nat"),
        ("thm:sequence-closure", "countable-tightness ~sequentially-compact"),
        ("thm:sequence-closure", "completely-normal ~sequentially-compact"),
        ("thm:compact-sequentiality", "countable-tightness ~sequential"),
        ("prop:dow-cohen", "separable ~cardinality-at-most-c ~contains-beta-nat"),
        ("thm:ma-radial-sep", "countable-chain-condition radial ~separable"),
        # Published models without forcing certificates must come last.
        ("prop:dow-radial", "separable radial ~countable-tightness"),
        ("prop:dow-tall", "completely-normal countable-tightness ~hereditarily-paracompact"),
        ("thm:t5-radial", "completely-normal ~radial"),
    ]
    props = m["properties"]
    tests = [
        (label, [(props.index(lit.lstrip("~")), "0" if lit.startswith("~") else "1")
                 for lit in clause.split()])
        for label, clause in rules
    ]
    zfc = {w["pattern"] for w in m["witnesses"]}
    candidates = set(m["candidate_patterns"])
    if not SLALOM_ZFC <= zfc or not set(conditional) <= candidates:
        raise ValueError("Check the slalom recipes and the conditional candidate profiles")
    zfc |= EXTRA_ZFC
    if zfc.intersection(conditional) != EXTRA_ZFC | SLALOM_ZFC:
        raise ValueError("Review the overlap of the two witness appendices")
    groups = defaultdict(list)
    counts = Counter()

    def applicable_labels(pat):
        for name, test in tests:
            if all(pat[i] == bit for i, bit in test):
                yield name

    for pat in sorted(candidates):
        label = next(applicable_labels(pat), None)
        if pat in zfc:
            if pat in conditional:
                groups["sec:extra-zfc"].append(conditional[pat])
            if label:
                raise ValueError(f"{label} conflicts with ZFC witness {pat}")
        elif pat in conditional:
            groups[label].append(conditional[pat])
        else:
            counts[label] += 1
    # Model 2 also covers profiles assigned earlier to a supercompact-relative
    # exclusion. Count ordinary models independently of the first-match order.
    tier_iv = candidates - zfc - conditional.keys()
    supercompact = {"thm:pfa-dow-juhasz", "thm:sequence-closure", "thm:compact-sequentiality"}
    external = {"prop:dow-radial", "prop:dow-tall", "thm:t5-radial"}
    matched = {pat: set(applicable_labels(pat)) for pat in tier_iv}
    ordinary = {pat for pat, labels in matched.items() if labels - supercompact - external}
    cohen = {pat for pat, labels in matched.items() if "prop:dow-cohen" in labels}
    cohen_only = {pat for pat in cohen if matched[pat] - supercompact - external == {"prop:dow-cohen"}}
    certified = sum(len(rows) for label, rows in groups.items()
                    if label and label != "sec:extra-zfc" and label not in external)
    if (len(ordinary), len(cohen), len(cohen_only), certified) != (130, 12, 3, 217):
        raise ValueError("Review the ordinary-model and Cohen exclusions in the frontier chapters")
    # Check the figures quoted in the text, including the overlap with earlier exclusions.
    totals = (len(zfc), len(conditional), len(groups[None]), sum(counts.values()), counts[None],
              len(groups["cor:dyadic-ch"]), len(groups["thm:sequence-closure"]),
              counts["thm:sequence-closure"], len(groups["thm:compact-sequentiality"]),
              len(groups["prop:dow-radial"]), len(groups["prop:dow-tall"]),
              len(groups["thm:t5-radial"]), len(groups["prop:dow-cohen"]),
              len(groups["thm:ma-radial-sep"]))
    if totals != (192, 283, 21, 136, 0, 9, 18, 6, 23, 4, 17, 11, 9, 3):
        raise ValueError(f"Review the exclusion counts in the frontier chapters: {totals}")
    order = ["sec:extra-zfc", *dict(tests), None]
    return {key: groups[key] for key in order if groups[key]}


def generate_conditional_appendix(c, m, cond_by_pat, space_names) -> str:
    props = m["properties"]
    rows = []
    for pat, (rec, axs) in cond_by_pat.items():
        ax_s = ", ".join(AXIOM_SHORT.get(a, tex_escape(a)) for a in axs)
        rec_s = rec if pat in TERMINAL else format_expr_tex(parse_expr(rec), space_names)
        sig = summarize_profile(props, pat)
        rows.append((axs, rec, ax_s, rec_s, sig))
    rows.sort(key=lambda r: (r[0], r[1]))

    lines = [
        "% Auto-generated table of all conditional Compact Hausdorff witnesses",
        f"This appendix lists all {len(rows)} conditional constructions by axiom. The twenty-four using $H$ or $J$ are proved in \\cref{{sec:terminal}}. Thirteen profiles also have unconditional witnesses (\\cref{{sec:extra-zfc}}).",
        "",
        r"\begingroup\scriptsize",
        r"\begin{longtable}{@{}r >{\raggedright\arraybackslash}p{2.9cm} >{\raggedright\arraybackslash}p{6.3cm} >{\raggedright\arraybackslash}p{4.6cm}@{}}",
        r"\toprule",
        r"\textbf{\#} & \textbf{Axiom} & \textbf{Witness construction} & \textbf{Key structural signature} \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"\textbf{\#} & \textbf{Axiom} & \textbf{Witness construction} & \textbf{Key structural signature} \\",
        r"\midrule",
        r"\endhead",
        r"\bottomrule",
        r"\endfoot",
    ]
    for i, (_, _, ax_s, rec_s, sig) in enumerate(rows, 1):
        lines.append(f"{i} & {ax_s} & {rec_s} & {sig} \\\\")
    lines += [r"\end{longtable}", r"\endgroup", ""]
    numbers = {(rec, axs): i for i, (axs, rec, *_) in enumerate(rows, 1)}
    lines += [
        r"\section*{Which witnesses have a conditional exclusion?}",
        r"The first group also has unconditional witnesses. For each other number we list the first applicable",
        r"exclusion in \cref{tab:strict-independence}, followed by three groups using published models.",
        r"The last group has no matching exclusion.",
        r"\begingroup\small",
        r"\begin{description}",
    ]
    groups = exclusion_index(m, cond_by_pat)
    for label in groups:
        ids = sorted(numbers[key] for key in groups[label])
        title = rf"\Cref{{{label}}}" if label else "One-sided YES"
        if label in {"prop:dow-radial", "prop:dow-tall", "thm:t5-radial"}:
            title += " (published model)"
        lines.append(rf"\item[{title} ({len(ids)})] " + ", ".join(map(str, ids)) + ".")
    lines += [r"\end{description}", r"\endgroup", ""]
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
    all_spaces = sorted(
        zfc_spaces | cond_spaces,
        key=lambda sid: (0 if sid in zfc_spaces else 1, space_names[sid].lower(), sid),
    )

    partner_phrase = (
        f"{n_cond_zfc} $\\ZFC$ space used as a partner"
        if n_cond_zfc == 1
        else f"{n_cond_zfc} $\\ZFC$ spaces used as partners"
    )
    lines = [
        "% Auto-generated base-space inventory",
        f"This appendix lists the {len(all_spaces)} catalogue spaces appearing in the {len(m['witnesses'])} $\\ZFC$ witnesses ({len(zfc_spaces)} $\\ZFC$ base spaces) and {len(cond_by_pat)} catalogue constructions ({len(extra_only)} additional spaces appearing only in conditional recipes: {n_cond_ax} requiring axioms beyond $\\ZFC$ and {partner_phrase} in conditional constructions), together with their canonical Lean~4 declarations.",
        "",
        r"\begingroup\scriptsize",
        r"\begin{longtable}{@{}r >{\raggedright\arraybackslash}p{4.8cm} >{\raggedright\arraybackslash}p{2.7cm} >{\raggedright\arraybackslash}p{5.8cm}@{}}",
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
        ax_s = r"$\ZFC$" if not req else ", ".join(AXIOM_SHORT.get(a, tex_escape(a)) for a in sorted(req))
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
            # Exclude theorems requiring ~compact or ~t2 since ambient forces compact & t2
            if any(p in ambient and not v for p, v in t.hypotheses):
                continue
            direct.append(t)

    def lit_tex(p: str, v: bool) -> str:
        sym = PROP_SHORT.get(p, tex_escape(p))
        return sym if v else r"$\neg$" + sym

    def thm_formula(t) -> str:
        non_amb = [(p, v) for p, v in t.hypotheses if p not in ambient]
        if not non_amb:
            hyps = r"$\mathrm{Cmp} \land T_2$"
        else:
            hyps = " $\\land$ ".join(lit_tex(p, v) for p, v in non_amb)
        if t.conclusion is None:
            return f"{hyps} $\\Rightarrow \\bot$"
        return f"{hyps} $\\Rightarrow$ {lit_tex(*t.conclusion)}"

    lines = [
        "% Auto-generated exclusion theorem list",
        f"Under the ambient hypotheses $\\mathrm{{Cmp}} \\land T_2$, the canonical Lean~4 implication library restricts all compact Hausdorff spaces to {len(m['candidate_patterns']):,} candidate combinations (verified in {lean_code_tex('TopologyByExample.Slices.CompactHausdorff.CandidateCoverage')}). The table below lists all {len(direct)} unconditional Lean-verified implication theorems stated directly within the 28 study properties and ambient hypotheses (additional multi-step exclusions pass through auxiliary properties such as normality, paracompactness, second countability, and Lindel\\\"ofness).",
        "",
        r"\begingroup\scriptsize",
        r"\begin{longtable}{@{}r >{\raggedright\arraybackslash}p{5.0cm} >{\raggedright\arraybackslash}p{5.4cm} >{\raggedright\arraybackslash}p{3.1cm}@{}}",
        r"\toprule",
        r"\textbf{\#} & \textbf{Implication (under $\mathrm{Cmp} \land T_2$)} & \textbf{Theorem name} & \textbf{ID} \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"\textbf{\#} & \textbf{Implication (under $\mathrm{Cmp} \land T_2$)} & \textbf{Theorem name} & \textbf{ID} \\",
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
        year = str(e.get("year") or "").strip()
        if e.get("publisher") and year:
            entry_type = "book"
        elif e.get("journal") and year:
            entry_type = "article"
        else:
            entry_type = "misc"
        fields = [
            f"  author = {{{authors}}}",
            f"  title = {{{{{title}}}}}",
        ]
        if year:
            fields.append(f"  year = {{{year}}}")
        if e.get("publisher") and entry_type == "book":
            fields.append(f"  publisher = {{{bib_ascii(str(e['publisher']))}}}")
        if e.get("journal"):
            if entry_type == "article":
                fields.append(f"  journal = {{{bib_ascii(str(e['journal']))}}}")
            else:
                fields.append(f"  howpublished = {{{bib_ascii(str(e['journal']))}}}")
        if e.get("volume"):
            fields.append(f"  volume = {{{bib_ascii(str(e['volume']))}}}")
        if e.get("pages"):
            fields.append(f"  pages = {{{bib_ascii(str(e['pages']))}}}")
        if e.get("edition"):
            fields.append(f"  edition = {{{bib_ascii(str(e['edition']))}}}")
        if e.get("url") and entry_type == "misc" and not e.get("journal"):
            fields.append(f"  howpublished = {{\\url{{{e['url']}}}}}")
        out.append(f"@{entry_type}{{{eid},\n" + ",\n".join(fields) + "\n}\n")
    return "\n".join(out)


def inventory():
    """Use the same candidate words and recipes for the book and the bounty audit."""
    c = load_content()
    sl = c.slices[STUDY_ID]
    m = sl.sparse.manifest
    # Keep the ten constructions in their own section even when the study
    # independently finds named examples for some of the same profiles.
    m = dict(m, witnesses=[w for w in m["witnesses"] if w["pattern"] not in EXTRA_ZFC])
    props = m["properties"]
    ambient = tuple(m.get("ambient") or ())

    cond_by_pat: dict[str, tuple[str, tuple[str, ...]]] = {}
    for cr in sl.sparse.conditional_recipes:
        word, _ = recipe_pattern(c, props, cr.recipe, cr.axioms, ambient=ambient)
        pat = row_str(word, len(props))
        cond_by_pat[pat] = (cr.recipe, cr.axioms)

    catalogue_recipes = cond_by_pat.copy()
    sector = {p for p in m["candidate_patterns"] if p[2:4] == "01" and p[10] == p[12] == "1"}
    if len(TERMINAL) != 24 or TERMINAL.keys() != sector or sector & catalogue_recipes.keys():
        raise ValueError("Review terminal-fibre witnesses")
    cond_by_pat.update(TERMINAL)
    return c, m, catalogue_recipes, cond_by_pat


def build_all() -> dict[str, str]:
    c, m, catalogue_recipes, cond_by_pat = inventory()
    space_names = {sid: sp.name for sid, sp in c.spaces.items()}
    outputs = {
        "meta.tex": generate_meta(),
        "summary_tables.tex": generate_summary_tables(c, m, cond_by_pat),
        "hasse_diagram.tex": generate_hasse_diagram(),
        "operator_table.tex": generate_operator_table(c, m),
        "frontier_table.tex": generate_frontier_table(c, m, cond_by_pat),
        "appendix_zfc.tex": generate_zfc_appendix(c, m, space_names),
        "appendix_conditional.tex": generate_conditional_appendix(c, m, cond_by_pat, space_names),
        "appendix_spaces.tex": generate_spaces_appendix(c, m, catalogue_recipes, space_names),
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
