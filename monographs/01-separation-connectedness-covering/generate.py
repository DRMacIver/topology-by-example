"""Deterministic generator for data-backed LaTeX tables, diagrams, and appendices
of the 30-property monograph (monograph/).

Reads canonical data from content/, data/sources/index.yaml, and
content/certificates/connectedness-separation-covering/manifest.json.
"""
from __future__ import annotations

import argparse
import datetime as dt
import json
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

MONOGRAPH_DIR = Path(__file__).resolve().parent
ROOT = MONOGRAPH_DIR.parents[1]
sys.path.insert(0, str(ROOT / "src"))

from topology_by_example.content import evaluate, load_content, parse_expr
from topology_by_example.monograph_bib import BibliographyError, cited_entries
from topology_by_example.recipe_validation import ConditionalRecipe, validate_unconditional_recipe
from topology_by_example.sparse_studies import solution_id
from topology_by_example.yaml_load import safe_load_yaml

STUDY_ID = "connectedness-separation-covering"
GEN_DIR = MONOGRAPH_DIR / "generated"

# 10 elementary auxiliary properties sufficient with the 30 study properties
# to reproduce all 1,467 candidates via 104 irredundant theorems.
AUX_PROPERTIES = (
    "subsingleton",
    "indiscrete",
    "finite",
    "hyperconnected",
    "ultraconnected",
    "countably-compact",
    "countably-paracompact",
    "r0",
    "weakly-locally-compact",
    "alexandrov",
)

# The monograph follows Steen and Seebach in calling an injective path an arc
# (remark rem:arc-convention); the catalogue calls these properties injective.
PROP_NAME_OVERRIDES = {
    "injectively-path-connected": "Arc connected",
    "locally-injectively-path-connected": "Locally arc connected",
}

PROP_SHORT = {
    "t0": r"$T_0$",
    "t1": r"$T_1$",
    "t2": r"$T_2$",
    "urysohn": r"$T_{2\frac{1}{2}}$",
    "functionally-hausdorff": r"$\mathrm{FH}$",
    "regular": r"$T_3^*$",
    "completely-regular": r"$T_{3\frac{1}{2}}^*$",
    "normal": r"$T_4^*$",
    "completely-normal": r"$T_5^*$",
    "perfectly-normal": r"$T_6^*$",
    "connected": r"$\mathrm{C}$",
    "path-connected": r"$\mathrm{P}$",
    "injectively-path-connected": r"$\mathrm{A}$",
    "locally-connected": r"$\mathrm{LC}$",
    "locally-path-connected": r"$\mathrm{LP}$",
    "locally-injectively-path-connected": r"$\mathrm{LA}$",
    "biconnected": r"$\mathrm{Bic}$",
    "has-dispersion-point": r"$\mathrm{DP}$",
    "strongly-connected": r"$\mathrm{SC}$",
    "totally-path-disconnected": r"$\mathrm{TPD}$",
    "totally-disconnected": r"$\mathrm{TD}$",
    "totally-separated": r"$\mathrm{TS}$",
    "zero-dimensional": r"$\mathrm{ZD}$",
    "scattered": r"$\mathrm{Sc}$",
    "discrete": r"$\mathrm{Disc}$",
    "metrizable": r"$\mathrm{Met}$",
    "completely-metrizable": r"$\mathrm{CMet}$",
    "countably-metacompact": r"$\mathrm{CM}$",
    "compact": r"$\mathrm{Cmp}$",
    "paracompact": r"$\mathrm{Par}$",
    # Auxiliary
    "subsingleton": r"$|X|\le 1$",
    "indiscrete": r"$\mathrm{Ind}$",
    "finite": r"$\mathrm{Fin}$",
    "hyperconnected": r"$\mathrm{Hyp}$",
    "ultraconnected": r"$\mathrm{Ult}$",
    "countably-compact": r"$\mathrm{CC}$",
    "countably-paracompact": r"$\mathrm{CP}$",
    "r0": r"$R_0$",
    "weakly-locally-compact": r"$\mathrm{WLC}$",
    "alexandrov": r"$\mathrm{Alex}$",
}

OP_DISPLAY = {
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
}

AXIOM_SHORT = {
    "diamond": r"$\diamondsuit$",
    "ch": r"$\mathsf{CH}$",
    "binary-souslin-tree": r"$\mathsf{ST}$",
}


# Witness-specific display names for family spaces whose Lean witness is a
# particular concrete member (e.g. Fin 3 or Bool) whose 30-property profile
# is specific to that member rather than the whole family.
SPACE_NAME_OVERRIDES = {
    "indiscrete-pair": "Two-point indiscrete space",
    "right-order-reverse-well-ordered": "Right order topology on the three-point chain",
    "right-order-reals": r"Right order topology on $\mathbb{R}$",
}

SYNTHETIC_THMS = {
    "compact-perfectly-normal-scattered-implies-metrizable": (
        (("compact", True), ("perfectly-normal", True), ("scattered", True)),
        ("metrizable", True),
        "derived via Urysohn metrization (CandidateCoverage)",
    ),
}


def display_space_name(sid: str, fallback: str) -> str:
    return SPACE_NAME_OVERRIDES.get(sid, fallback)


def tex_escape(text: str) -> str:
    """Escape plain prose/identifiers for LaTeX outside math mode."""
    # Preserve inline $...$ segments untouched
    parts = re.split(r"(\$[^$]+\$)", text)
    out = []
    unicode_map = {
        "–": "--",
        "—": "---",
        "’": "'",
        "‘": "`",
        "“": "``",
        "”": "''",
        "é": r"\'e",
        "è": r"\`e",
        "á": r"\'a",
        "í": r"\'\i{}",
        "ó": r"\'o",
        "ö": r'\"o',
        "ő": r"\H{o}",
        "ü": r'\"u',
        "ä": r'\"a',
        "č": r"\v{c}",
        "ř": r"\v{r}",
        "Ř": r"\v{R}",
        "Č": r"\v{C}",
        "ć": r"\'c",
        "ł": r"\l{}",
        "ś": r"\'s",
        "ń": r"\'n",
        "ż": r"\.z",
        "ã": r"\~a",
        "×": r"$\times$",
        "ℕ": r"$\mathbb{N}$",
        "ℝ": r"$\mathbb{R}$",
        "ℚ": r"$\mathbb{Q}$",
        "ℤ": r"$\mathbb{Z}$",
        "ω": r"$\omega$",
        "β": r"$\beta$",
        "γ": r"$\gamma$",
        "λ": r"$\lambda$",
        "κ": r"$\kappa$",
        "ℵ": r"$\aleph$",
        "Ψ": r"$\Psi$",
        "∅": r"$\emptyset$",
        "₀": r"$_0$",
        "₁": r"$_1$",
        "₂": r"$_2$",
        "δ": r"$\delta$",
        "−": r"$-$",
        "≤": r"$\le$",
        "≥": r"$\ge$",
        "≠": r"$\ne$",
    }
    for i, part in enumerate(parts):
        if i % 2 == 1:
            out.append(part)
            continue
        s = part
        s = s.replace("\\", r"\textbackslash{}")
        for ch, rep in [("&", r"\&"), ("%", r"\%"), ("#", r"\#"), ("_", r"\_"),
                        ("{", r"\{"), ("}", r"\}"), ("~", r"\textasciitilde{}"),
                        ("^", r"\textasciicircum{}")]:
            s = s.replace(ch, rep)
        for ch, rep in unicode_map.items():
            s = s.replace(ch, rep)
        out.append(s)
    return "".join(out)


def tex_code_breakable(text: str) -> str:
    """Format a long Lean identifier in \\texttt with clean line-break points."""
    text_cc = re.sub(r"([a-z])([A-Z])", r"\1<BRK>\2", text)
    escaped = tex_escape(text_cc)
    escaped = escaped.replace("<BRK>", r"\allowbreak{}")
    escaped = escaped.replace(r"\_", r"\_\allowbreak{}")
    escaped = escaped.replace(".", r".\allowbreak{}")
    return f"\\texttt{{{escaped}}}"
def format_bitcode(pat: str) -> str:
    """Group 30-bit pattern into 6 visual blocks: 10-6-3-6-2-3."""
    return f"{pat[0:10]}\\,{pat[10:16]}\\,{pat[16:19]}\\,{pat[19:25]}\\,{pat[25:27]}\\,{pat[27:30]}"


def extract_base_spaces(rec: str) -> list[str]:
    if solution_id(rec):
        return []
    out = []
    def _r(x: str):
        x = x.strip()
        if "(" not in x:
            out.append(x)
            return
        i = x.index("(")
        d = 0; cur = []
        for ch in x[i + 1:-1]:
            if ch == "(":
                d += 1
            elif ch == ")":
                d -= 1
            if ch == "," and d == 0:
                _r("".join(cur)); cur = []
            else:
                cur.append(ch)
        if cur:
            _r("".join(cur))
    _r(rec)
    return out


def format_recipe_tex(rec: str, space_names: dict[str, str], with_refs: bool = True,
                      known_labels: set[str] | None = None) -> str:
    """Render a recipe expression cleanly in LaTeX with silent clickable \\hyperref[sp:...]."""
    rec = rec.strip()
    if problem_id := solution_id(rec):
        return f"Witness for {tex_escape(problem_id)}"
    if "(" not in rec:
        name = tex_escape(space_names.get(rec, rec))
        if with_refs and (known_labels is None or rec in known_labels):
            return f"\\hyperref[sp:{rec}]{{{name}}}"
        return name
    i = rec.index("(")
    op = rec[:i].strip()
    d = 0; cur = []; args = []
    for ch in rec[i + 1:-1]:
        if ch == "(":
            d += 1
        elif ch == ")":
            d -= 1
        if ch == "," and d == 0:
            args.append("".join(cur).strip()); cur = []
        else:
            cur.append(ch)
    if cur:
        args.append("".join(cur).strip())
    rendered = [format_recipe_tex(a, space_names, with_refs=with_refs, known_labels=known_labels) for a in args]
    if op == "sum":
        return f"({rendered[0]} $\\oplus$ {rendered[1]})"
    if op == "product":
        return f"({rendered[0]} $\\times$ {rendered[1]})"
    if op == "wedge":
        return f"({rendered[0]} $\\vee$ {rendered[1]})"
    if op == "countable-power":
        return f"({rendered[0]})$^{{\\omega}}$"
    op_sym = OP_DISPLAY.get(op, tex_escape(op))
    return f"${op_sym}$({', '.join(rendered)})"


def macro_regime_key(pat: str, idx: dict[str, int]) -> tuple[int, str]:
    if pat[idx["discrete"]] == "1":
        return (0, r"Discrete Spaces (including \texorpdfstring{$\emptyset$}{empty} and \texorpdfstring{$\{*\}$}{singleton})")
    if pat[idx["metrizable"]] == "1":
        return (1, "Non-Discrete Metrizable Spaces")
    if pat[idx["has-dispersion-point"]] == "1":
        return (2, "Non-Metrizable Dispersion-Point Spaces")
    if pat[idx["biconnected"]] == "1":
        return (3, "Non-Metrizable Dispersion-Free Biconnected Spaces")
    if pat[idx["strongly-connected"]] == "1":
        return (4, "Strongly Connected Non-Biconnected Spaces")
    if pat[idx["connected"]] == "1":
        return (5, "General Connected Spaces (Non-Metrizable, Non-Biconnected, Non-SC)")
    if pat[idx["totally-disconnected"]] == "1":
        return (6, "Non-Metrizable Disconnected Totally Disconnected Spaces")
    return (7, "Non-Metrizable Disconnected Non-Totally-Disconnected Spaces")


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

    lines = [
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
    ]
    return "\n".join(lines) + "\n"


def load_source_index() -> list[dict]:
    return safe_load_yaml((ROOT / "data/sources/index.yaml").read_text(encoding="utf-8")) or []


def generate_bibtex(data: list[dict]) -> str:
    """BibTeX for the given entries of data/sources/index.yaml (those the monograph cites)."""
    lines = ["% Auto-generated from data/sources/index.yaml by monograph/generate.py\n"]
    for entry in data:
        eid = entry["id"]
        authors = entry.get("authors") or []
        author_str = " and ".join(tex_escape(a) for a in authors)
        title = tex_escape(entry.get("title") or "")
        year = entry.get("year")
        journal = entry.get("journal")
        publisher = entry.get("publisher")
        volume = entry.get("volume")
        number = entry.get("number")
        pages = entry.get("pages")
        edition = entry.get("edition")
        doi = entry.get("doi")
        url = entry.get("url")
        if journal:
            btype = "article"
        elif publisher or entry.get("isbn") or eid in ("encyclopedia-general-topology",):
            btype = "book"
        else:
            btype = "misc"
        lines.append(f"@{btype}{{{eid},")
        if author_str:
            lines.append(f"  author = {{{author_str}}},")
        if title:
            lines.append(f"  title = {{{{{title}}}}},")
        if journal:
            lines.append(f"  journal = {{{tex_escape(str(journal))}}},")
        if volume:
            lines.append(f"  volume = {{{tex_escape(str(volume))}}},")
        if number:
            lines.append(f"  number = {{{tex_escape(str(number))}}},")
        if pages:
            lines.append(f"  pages = {{{tex_escape(str(pages))}}},")
        if publisher:
            lines.append(f"  publisher = {{{tex_escape(str(publisher))}}},")
        if edition:
            lines.append(f"  edition = {{{tex_escape(str(edition))}}},")
        if year:
            lines.append(f"  year = {{{year}}},")
        if doi:
            lines.append(f"  doi = {{{doi}}},")
        elif url:
            lines.append(f"  howpublished = {{\\url{{{url}}}}},")
        lines.append("}\n")
    return "\n".join(lines)


def generate_hasse_diagram(content, props: list[str], all_pats: list[str]) -> str:
    """Clean, readable 4-pillar TikZ Hasse diagram of the 30-property implication poset."""
    p30 = set(props)
    idx = {p: i for i, p in enumerate(props)}
    # True single-property positive implications across the exact 1,467 realisable profiles
    true_edges = set()
    for u in props:
        iu = idx[u]
        for v in props:
            if u == v:
                continue
            iv = idx[v]
            if all(p[iv] == "1" for p in all_pats if p[iu] == "1"):
                true_edges.add((u, v))
    # Direct single-property positive theorems in content.theorems (to style auxiliary-factored edges dashed)
    direct_edges = set()
    for t in content.theorems.values():
        if t.operator or not t.conclusion or t.conditions:
            continue
        if len(t.hypotheses) == 1 and t.hypotheses[0][1] and t.conclusion[1]:
            u, v = t.hypotheses[0][0], t.conclusion[0]
            if u in p30 and v in p30 and u != v:
                direct_edges.add((u, v))
    # Transitive reduction of true_edges
    reduced = []
    for u, v in sorted(true_edges):
        if any(w != u and w != v and (u, w) in true_edges and (w, v) in true_edges for w in props):
            continue
        reduced.append((u, v, (u, v) in direct_edges))

    # Hand-tuned coordinates (x, y, pillar_color, short_label) for crisp zero-overlap portrait layout
    coords = {
        # Pillar 1: Separation (x = 0.0 .. 2.1)
        "t0":                     (0.0,  0.0, "sep", r"$T_0$"),
        "t1":                     (0.0,  1.2, "sep", r"$T_1$"),
        "t2":                     (0.0,  2.4, "sep", r"$T_2$"),
        "urysohn":                (0.0,  3.6, "sep", r"Urysohn"),
        "functionally-hausdorff": (0.0,  4.8, "sep", r"Func.\ $T_2$"),
        "regular":                (2.1,  2.4, "sep", r"Regular"),
        "completely-regular":     (2.1,  3.8, "sep", r"Comp.\ Reg."),
        "normal":                 (2.1,  5.2, "sep", r"Normal"),
        "completely-normal":      (2.1,  6.5, "sep", r"Comp.\ Norm."),
        "perfectly-normal":       (2.1,  7.8, "sep", r"Perf.\ Norm."),
        # Pillar 2: Metrizability & Covering (x = 4.5)
        "countably-metacompact":  (4.5,  0.6, "cov", r"Ct.\ Metacomp."),
        "paracompact":            (4.5,  2.4, "cov", r"Paracompact"),
        "compact":                (4.5,  4.2, "cov", r"Compact"),
        "metrizable":             (4.5,  6.5, "met", r"Metrizable"),
        "completely-metrizable":  (4.5,  8.2, "met", r"Comp.\ Metr."),
        # Pillar 3: Disconnectedness & Scatteredness (x = 7.1)
        "totally-path-disconnected": (7.1, 1.2, "dis", r"Tot.\ Path-Disc."),
        "totally-disconnected":      (7.1, 2.6, "dis", r"Tot.\ Disconn."),
        "totally-separated":         (7.1, 4.0, "dis", r"Tot.\ Sep."),
        "zero-dimensional":          (7.1, 5.4, "dis", r"Zero-Dim."),
        "scattered":                 (7.1, 6.8, "dis", r"Scattered"),
        "discrete":                  (7.1, 9.6, "dis", r"Discrete"),
        # Pillar 4: Connectedness & Local Connectedness (x = 9.6 .. 11.7)
        "connected":              (10.1, 0.0, "con", r"Connected"),
        "path-connected":         (9.6,  1.6, "con", r"Path-Conn."),
        "injectively-path-connected":          (9.6,  3.2, "con", r"Arc-Conn."),
        "biconnected":            (11.7, 1.6, "ext", r"Biconnected"),
        "has-dispersion-point":   (11.7, 3.2, "ext", r"Disp.\ Point"),
        "strongly-connected":     (11.7, 4.6, "ext", r"Strongly Conn."),
        "locally-connected":      (10.3, 6.0, "con", r"Loc.\ Conn."),
        "locally-path-connected": (10.3, 7.3, "con", r"Loc.\ Path-C."),
        "locally-injectively-path-connected":  (10.3, 8.6, "con", r"Loc.\ Arc-C."),
    }

    lines = [
        "% Auto-generated TikZ Hasse diagram of the 30 study properties",
        r"\begin{tikzpicture}[",
        r"  x=0.95cm, y=0.92cm,",
        r"  prop/.style={draw, rounded corners=2pt, font=\scriptsize\sffamily, inner sep=2.5pt, minimum width=1.65cm, align=center},",
        r"  sep/.style={prop, fill=blue!8, draw=blue!55!black},",
        r"  cov/.style={prop, fill=teal!10, draw=teal!55!black},",
        r"  met/.style={prop, fill=violet!10, draw=violet!55!black},",
        r"  dis/.style={prop, fill=amber!12, draw=orange!60!black},",
        r"  con/.style={prop, fill=green!10, draw=green!50!black},",
        r"  ext/.style={prop, fill=red!9, draw=red!55!black},",
        r"  imp/.style={-{Stealth[length=4pt,width=3pt]}, thin, draw=black!65},",
        r"  impaux/.style={imp, dashed, draw=black!55},",
        r"]",
    ]
    for p in props:
        x, y, style, label = coords[p]
        lines.append(f"  \\node[{style}] ({p}) at ({x:.2f}, {y:.2f}) {{{label}}};")
    lines.append("")
    # Custom bends for long or overlapping cross-pillar edges
    custom_bends = {
        ("perfectly-normal", "completely-regular"): "bend right=24",
        ("perfectly-normal", "countably-metacompact"): "bend right=14",
        ("metrizable", "functionally-hausdorff"): "bend right=12",
        ("discrete", "totally-separated"): "bend left=28",
        ("discrete", "zero-dimensional"): "bend right=24",
        ("totally-separated", "functionally-hausdorff"): "bend right=14",
        ("totally-path-disconnected", "t1"): "bend left=12",
        ("scattered", "t0"): "bend left=14",
    }
    for u, v, is_dir in reduced:
        edge_style = "imp" if is_dir else "impaux"
        if (u, v) in custom_bends:
            lines.append(f"  \\draw[{edge_style}] ({u}) to[{custom_bends[(u, v)]}] ({v});")
        else:
            lines.append(f"  \\draw[{edge_style}] ({u}) -- ({v});")
    lines.append(r"\end{tikzpicture}")
    return "\n".join(lines) + "\n"


def generate_macro_regime_table(props: list[str], all_pats: list[str],
                                zfc: dict[str, str], cond_only: dict[str, str]) -> str:
    idx = {p: i for i, p in enumerate(props)}
    buckets = defaultdict(list)
    for pat in all_pats:
        buckets[macro_regime_key(pat, idx)].append(pat)

    lines = [
        "% Auto-generated macro-regime summary table",
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{Partition of the $1{,}467$ candidate combinations into eight disjoint macro-regimes.}",
        r"\label{tab:macro-regimes}",
        r"\footnotesize",
        r"\begin{tabular}{@{}lrrrrr@{}}",
        r"\toprule",
        r"Regime & Total & ZFC & Cond. & $T_0$ & $\neg T_0$ \\",
        r"\midrule",
    ]
    tot_all = tot_z = tot_c = tot_t0 = tot_nt0 = 0
    for key in sorted(buckets):
        ps = buckets[key]
        nz = sum(1 for p in ps if p in zfc)
        nc = len(ps) - nz
        nt0 = sum(1 for p in ps if p[idx["t0"]] == "1")
        nnt0 = len(ps) - nt0
        tot_all += len(ps); tot_z += nz; tot_c += nc; tot_t0 += nt0; tot_nt0 += nnt0
        lines.append(f"R{key[0]}. {key[1]} & {len(ps)} & {nz} & {nc} & {nt0} & {nnt0} \\\\")
    lines.extend([
        r"\midrule",
        f"\\textbf{{Total}} & \\textbf{{{tot_all:,}}} & \\textbf{{{tot_z:,}}} & \\textbf{{{tot_c}}} & \\textbf{{{tot_t0}}} & \\textbf{{{tot_nt0}}} \\\\",
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
    ])
    return "\n".join(lines) + "\n"


def generate_metrizable_table(props: list[str], all_pats: list[str],
                              zfc: dict[str, str], cond_only: dict[str, str],
                              cond_axioms: dict[str, tuple[str, ...]],
                              space_names: dict[str, str],
                              known_labels: set[str]) -> str:
    idx = {p: i for i, p in enumerate(props)}
    metr = [p for p in all_pats if p[idx["metrizable"]] == "1"]
    # Interesting properties within metrizable (all sep=1, CM=1, Par=1, Met=1)
    varying = [
        "connected", "path-connected", "injectively-path-connected",
        "locally-connected", "locally-path-connected", "locally-injectively-path-connected",
        "biconnected", "has-dispersion-point", "strongly-connected",
        "totally-path-disconnected", "totally-disconnected", "totally-separated",
        "zero-dimensional", "scattered", "discrete",
        "completely-metrizable", "compact",
    ]
    lines = [
        "% Auto-generated 43-row metrizable miniature study table",
        r"\begingroup\footnotesize\setlength{\tabcolsep}{4pt}",
        r"\begin{longtable}{@{}rl>{\raggedright\arraybackslash}p{5.5cm}>{\raggedright\arraybackslash}p{6.6cm}@{}}",
        r"\caption{Complete classification of the $43$ metrizable combinations (all automatically $T_6^*$, countably metacompact, and paracompact).}\label{tab:metrizable-43}\\",
        r"\toprule",
        r"\# & Status & Held variable properties & Witness recipe \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"\# & Status & Held variable properties & Witness recipe \\",
        r"\midrule",
        r"\endhead",
        r"\bottomrule",
        r"\endfoot",
    ]
    for k, pat in enumerate(metr, 1):
        held = [PROP_SHORT[p] for p in varying if pat[idx[p]] == "1"]
        held_s = ", ".join(held) if held else r"$\emptyset$ (none)"
        if pat in zfc:
            st = "ZFC"
            rec_s = format_recipe_tex(zfc[pat], space_names, with_refs=True, known_labels=known_labels)
        else:
            ax = ", ".join(AXIOM_SHORT.get(a, a) for a in cond_axioms[pat])
            st = ax
            rec_s = format_recipe_tex(cond_only[pat], space_names, with_refs=True, known_labels=known_labels)
        lines.append(f"{k} & {st} & {held_s} & {rec_s} \\\\")
    lines.append(r"\end{longtable}")
    lines.append(r"\endgroup")
    return "\n".join(lines) + "\n"


def generate_operator_table(content, props: list[str]) -> str:
    """Summarize transfer behavior of the 11 operators across the 30 study properties."""
    ops = [
        ("sum", r"$\oplus$"),
        ("product", r"$\times$"),
        ("wedge", r"$\vee$"),
        ("open-extension", r"$\mathrm{Ext}_{\mathrm{op}}$"),
        ("closed-extension", r"$\mathrm{Ext}_{\mathrm{cl}}$"),
        ("one-point-compactification", r"$\alpha$"),
        ("uniform-cone", r"$\mathrm{Cone}$"),
        ("pathless-cone", r"$\mathrm{PCone}$"),
        ("indiscrete-tail-blowup", r"$\mathrm{Tail}$"),
        ("indiscrete-loop-blowup", r"$\mathrm{Loop}$"),
        ("countable-power", r"$(-)^\omega$"),
    ]
    # Inspect transfer clauses to classify each (prop, op) cell cleanly
    clauses_by = defaultdict(list)
    for t in content.theorems.values():
        if not t.operator:
            continue
        has_nontriv = any(cond == "nontrivial" for _, cond in (t.conditions or ()))
        for cl in t.clauses:
            # Find which property is in 'result'
            res_lits = [(prop, pol) for role, prop, pol in cl if role == "result"]
            if len(res_lits) == 1:
                clauses_by[(res_lits[0][0], t.operator)].append((cl, res_lits[0][1], has_nontriv))

    def summarize_cell(prop: str, op_id: str) -> str:
        items = clauses_by.get((prop, op_id), [])
        if not items:
            return r"$\cdot$"
        has_force_t = False
        has_force_f = False
        has_pres = False
        has_refl = False
        has_cond = False
        for cl, res_pol, has_nontriv in items:
            arg_lits = [(role, p, pol) for role, p, pol in cl if role != "result"]
            # Check if unconditional constant (no arg_lits or only has-closed-point)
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
                # Pure preservation or reflection of prop itself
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
        "% Auto-generated 30-property x 11-operator transfer table",
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{Transfer behaviour of the eleven topological operators across the thirty study properties (assuming nonempty inputs, and a closed basepoint for $\vee$, $\mathrm{Tail}$, and $\mathrm{Loop}$). \textbf{T}/\textbf{F}: forced true/false; $\leftrightarrow$: preserved and reflected; $\Rightarrow$: preserved; $\Leftarrow$: reflected; $\Leftarrow^\ast$: reflected with conditional forward transfer; $\ast$: conditional transfer depending on auxiliary or $|X|\ge 2$ hypotheses; $\cdot$: no general transfer law recorded.}",
        r"\label{tab:operator-transfers}",
        r"\scriptsize",
        r"\setlength{\tabcolsep}{3.5pt}",
        r"\begin{tabular}{@{}l" + "c" * len(ops) + "@{}}",
        r"\toprule",
        "Property & " + " & ".join(sym for _, sym in ops) + r" \\",
        r"\midrule",
    ]
    breaks = {10, 16, 19, 25, 27}
    for i, p in enumerate(props):
        if i in breaks:
            lines.append(r"\midrule")
        pname = tex_escape(PROP_NAME_OVERRIDES.get(p, content.properties[p].name))
        cells = [summarize_cell(p, oid) for oid, _ in ops]
        lines.append(f"{pname} ({PROP_SHORT[p]}) & " + " & ".join(cells) + r" \\")
    lines.extend([
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
    ])
    return "\n".join(lines) + "\n"


def generate_appendix_combinations(props: list[str], all_pats: list[str],
                                   zfc: dict[str, str], cond_only: dict[str, str],
                                   cond_axioms: dict[str, tuple[str, ...]],
                                   space_names: dict[str, str],
                                   known_labels: set[str]) -> str:
    idx = {p: i for i, p in enumerate(props)}
    buckets = defaultdict(list)
    for pat in all_pats:
        buckets[macro_regime_key(pat, idx)].append(pat)

    lines = [
        "% Auto-generated Appendix A: Master index of all 1,467 realisable combinations",
        r"Each 30-bit code lists the thirty study properties in canonical order, grouped into six blocks:",
        r"Separation~(10: $T_0,T_1,T_2,T_{2\frac{1}{2}},\mathrm{FH},T_3^*,T_{3\frac{1}{2}}^*,T_4^*,T_5^*,T_6^*$),",
        r"Connectedness~(6: $\mathrm{C},\mathrm{P},\mathrm{A},\mathrm{LC},\mathrm{LP},\mathrm{LA}$),",
        r"Extreme Connectedness~(3: $\mathrm{Bic},\mathrm{DP},\mathrm{SC}$),",
        r"Disconnectedness~(6: $\mathrm{TPD},\mathrm{TD},\mathrm{TS},\mathrm{ZD},\mathrm{Sc},\mathrm{Disc}$),",
        r"Metrizability~(2: $\mathrm{Met},\mathrm{CMet}$), and Covering~(3: $\mathrm{CM},\mathrm{Cmp},\mathrm{Par}$).",
        "",
    ]
    global_k = 0
    for key in sorted(buckets):
        ps = buckets[key]
        lines.append(f"\\section{{Regime R{key[0]}: {key[1]} ({len(ps)} combinations)}}")
        lines.append(r"\begingroup\scriptsize\setlength{\tabcolsep}{3.5pt}")
        lines.append(r"\begin{longtable}{@{}rllp{7.8cm}@{}}")
        lines.append(r"\toprule")
        lines.append(r"\# & Bit-code (10\,6\,3\,6\,2\,3) & Status & Witness recipe \\")
        lines.append(r"\midrule")
        lines.append(r"\endfirsthead")
        lines.append(r"\toprule")
        lines.append(r"\# & Bit-code (10\,6\,3\,6\,2\,3) & Status & Witness recipe \\")
        lines.append(r"\midrule")
        lines.append(r"\endhead")
        lines.append(r"\bottomrule")
        lines.append(r"\endfoot")
        for pat in ps:
            global_k += 1
            bc = f"\\texttt{{{format_bitcode(pat)}}}"
            if pat in zfc:
                st = "ZFC"
                rec = format_recipe_tex(zfc[pat], space_names, with_refs=True, known_labels=known_labels)
            else:
                st = ", ".join(AXIOM_SHORT.get(a, a) for a in cond_axioms[pat])
                rec = format_recipe_tex(cond_only[pat], space_names, with_refs=True, known_labels=known_labels)
            lines.append(f"{global_k} & {bc} & {st} & {rec} \\\\")
        lines.append(r"\end{longtable}")
        lines.append(r"\endgroup")
        lines.append("")
    return "\n".join(lines) + "\n"


def generate_appendix_spaces(content, props: list[str],
                             zfc_bases: list[str], cond_bases: list[str]) -> str:
    def render_table(title: str, sids: list[str], is_cond: bool) -> list[str]:
        out = [
            f"\\section{{{title} ({len(sids)} spaces)}}",
            r"\begingroup\scriptsize\setlength{\tabcolsep}{3pt}",
            r"\begin{longtable}{@{}p{4.0cm}ll>{\raggedright\arraybackslash}p{4.2cm}@{}}",
            r"\toprule",
            r"Space & 30-property profile (10\,6\,3\,6\,2\,3) & Page & Lean module \\",
            r"\midrule",
            r"\endfirsthead",
            r"\toprule",
            r"Space & 30-property profile (10\,6\,3\,6\,2\,3) & Page & Lean module \\",
            r"\midrule",
            r"\endhead",
            r"\bottomrule",
            r"\endfoot",
        ]
        for sid in sids:
            sp = content.spaces[sid]
            name = tex_escape(display_space_name(sid, sp.name))
            # Evaluate under its own axioms if conditional
            ax = ()
            if is_cond:
                for cand_ax in (("diamond",), ("ch",), ("binary-souslin-tree",)):
                    try:
                        r = evaluate(content, sid, cand_ax)
                        if all(isinstance(r.values.get(p), bool) for p in props):
                            ax = cand_ax
                            break
                    except Exception:
                        pass
            r = evaluate(content, sid, ax)
            pat = "".join("1" if r.values.get(p) is True else ("0" if r.values.get(p) is False else "?") for p in props)
            bc = f"\\texttt{{{format_bitcode(pat)}}}"
            lean_mod = ""
            if isinstance(sp.lean, dict) and sp.lean.get("module"):
                lean_mod = sp.lean["module"].replace("TopologyByExample.", "")
            elif isinstance(sp.lean, dict) and sp.lean.get("type"):
                lean_mod = f"Mathlib ({sp.lean['type']})"
            lean_s = tex_code_breakable(lean_mod) if lean_mod else "---"
            out.append(f"\\hyperref[sp:{sid}]{{{name}}} & {bc} & p.\\,\\pageref{{sp:{sid}}} & {lean_s} \\\\")
        out.append(r"\end{longtable}")
        out.append(r"\endgroup")
        out.append("")
        return out

    lines = [
        "% Auto-generated Appendix B: Base-space profiles and Lean cross-reference",
        r"Profiles use the same 6-block bit-code convention as Appendix~\ref{app:combinations} (`?' denotes a property independent of the space's axiom context or not required for the witness derivation). Lean modules without a \texttt{Mathlib.} prefix live under the \texttt{TopologyByExample} namespace.",
        "",
    ]
    lines.extend(render_table("ZFC Base Spaces in the Simplified Witness Basis", zfc_bases, False))
    lines.extend(render_table("Conditional Seed Spaces", cond_bases, True))
    return "\n".join(lines) + "\n"


def legacy_theorem_key(tid: str) -> str:
    """Sort key giving theorem ids their pre-2026-12-16 spelling.

    The greedy irredundancy pass depends on theorem order; sorting by the
    old ids keeps the appendix basis unchanged by the arc-connectedness rename.
    """
    return tid.replace("injectively-path-connected", "arc-connected")


def compute_irredundant_theorems(content, props: list[str], cand_set: set[str]) -> tuple[list[str], list[str]]:
    plist = list(props) + list(AUX_PROPERTIES)
    pset = set(plist)
    idx = {p: i for i, p in enumerate(plist)}
    thms = []
    thm_vars: dict[str, set[str]] = {}
    for tid, t in sorted(content.theorems.items(), key=lambda kv: legacy_theorem_key(kv[0])):
        if t.operator or not t.conclusion or t.conditions:
            continue
        used = {p for p, _ in t.hypotheses} | {t.conclusion[0]}
        if used <= pset:
            cl = [(idx[p], not v) for p, v in t.hypotheses] + [(idx[t.conclusion[0]], t.conclusion[1])]
            thms.append((tid, cl))
            thm_vars[tid] = used
    for tid, (hyps, concl, _) in sorted(SYNTHETIC_THMS.items()):
        used = {p for p, _ in hyps} | {concl[0]}
        cl = [(idx[p], not v) for p, v in hyps] + [(idx[concl[0]], concl[1])]
        thms.append((tid, cl))
        thm_vars[tid] = used

    from pysat.solvers import Solver

    n_props = len(props)
    sat_clauses = [[(var + 1) if val else -(var + 1) for var, val in cl] for _, cl in thms]

    # Verify the full clause set projects onto exactly cand_set.
    full_models: set[str] = set()
    with Solver(name="g4", bootstrap_with=sat_clauses) as solver:
        while solver.solve():
            model = solver.get_model()
            bits = [model[v] > 0 for v in range(n_props)]
            full_models.add("".join("1" if b else "0" for b in bits))
            solver.add_clause([-(v + 1) if b else (v + 1) for v, b in enumerate(bits)])
    if full_models != cand_set:
        raise RuntimeError(
            f"Exclusion core mismatch: missing={len(cand_set - full_models)}, extra={len(full_models - cand_set)}"
        )

    p30 = set(props)
    order = sorted(
        range(len(thms)),
        key=lambda i: (
            0 if thm_vars[thms[i][0]] <= p30 else 1,
            len(thms[i][1]),
            legacy_theorem_key(thms[i][0]),
        ),
        reverse=True,
    )
    # Dropping a clause can only add projected models; a clause is redundant iff the remaining
    # active clauses together with blocking clauses for every pattern in cand_set are UNSAT.
    blocking = [
        [-(v + 1) if ch == "1" else (v + 1) for v, ch in enumerate(pat)]
        for pat in sorted(cand_set)
    ]
    act_base = len(plist) + 1
    gated = [[-((act_base + j))] + sat_clauses[j] for j in range(len(thms))]
    active = set(range(len(thms)))
    with Solver(name="g4", bootstrap_with=blocking + gated) as solver:
        for i in order:
            assumptions = [act_base + j for j in active if j != i]
            if not solver.solve(assumptions=assumptions):
                active.remove(i)
    kept = [thms[i][0] for i in sorted(active)]
    pure = [tid for tid in kept if thm_vars[tid] <= p30]
    aux = [tid for tid in kept if tid not in pure]
    return pure, aux


def generate_appendix_theorems(content, pure: list[str], aux: list[str]) -> str:
    def fmt_imp(hyps, concl) -> str:
        hs = r" \wedge ".join((r"\neg " if not v else "") + PROP_SHORT[p].strip("$") for p, v in hyps)
        c_p, c_v = concl
        cs = (r"\neg " if not c_v else "") + PROP_SHORT[c_p].strip("$")
        return f"${hs} \\Rightarrow {cs}$"

    def render_sec(title: str, tids: list[str]) -> list[str]:
        out = [
            f"\\section{{{title} ({len(tids)} theorems)}}",
            r"\begingroup\scriptsize\setlength{\tabcolsep}{3pt}",
            r"\begin{longtable}{@{}r>{\raggedright\arraybackslash}p{4.8cm}l>{\raggedright\arraybackslash}p{5.5cm}@{}}",
            r"\toprule",
            r"\# & Implication & Ref. & Lean declaration \\",
            r"\midrule",
            r"\endfirsthead",
            r"\toprule",
            r"\# & Implication & Ref. & Lean declaration \\",
            r"\midrule",
            r"\endhead",
            r"\bottomrule",
            r"\endfoot",
        ]
        for k, tid in enumerate(tids, 1):
            if tid in SYNTHETIC_THMS:
                hyps, concl, lean_note = SYNTHETIC_THMS[tid]
                imp = fmt_imp(hyps, concl)
                lean_fmt = tex_escape(lean_note)
            else:
                t = content.theorems[tid]
                imp = fmt_imp(t.hypotheses, t.conclusion)
                lean_d = (t.lean or "---").replace("TopologyByExample.", "")
                lean_fmt = tex_code_breakable(lean_d) if lean_d != "---" else "---"
            out.append(f"{k} & {imp} & \\ref{{thm:{tid}}} & {lean_fmt} \\\\")
        out.append(r"\end{longtable}")
        out.append(r"\endgroup")
        out.append("")
        return out

    tot = len(pure) + len(aux)
    lines = [
        f"% Auto-generated Appendix C: Exact irredundant {tot}-theorem exclusion core",
        f"Together, these {tot} unconditional theorems (over the 30 study properties and the 10 elementary auxiliary notions of Section~\\ref{{sec:auxiliary-notions}}) eliminate all $1{{,}}073{{,}}740{{,}}357$ impossible combinations, leaving precisely the $1{{,}}467$ realisable candidates (including $\\emptyset$ and $\\{{*\\}}$).",
        "",
    ]
    lines.extend(render_sec("Pure 30-Property Theorems", pure))
    lines.extend(render_sec("Auxiliary-Bridge Theorems", aux))
    return "\n".join(lines) + "\n"


def build_all() -> dict[str, str]:
    c = load_content()
    s = c.slices[STUDY_ID]
    m = s.sparse.manifest
    props = list(s.properties)
    space_names = {sid: display_space_name(sid, sp.name) for sid, sp in c.spaces.items()}

    zfc = {w["pattern"]: w["recipe"] for w in m["witnesses"]}
    cond_only: dict[str, str] = {}
    cond_axioms: dict[str, tuple[str, ...]] = {}
    for cr in s.sparse.conditional_recipes:
        r = evaluate(c, parse_expr(cr.recipe), cr.axioms)
        pat = "".join("1" if r.values[p] else "0" for p in props)
        if pat not in zfc and pat not in cond_only:
            cond_only[pat] = cr.recipe
            cond_axioms[pat] = cr.axioms

    all_pats = sorted(s.sparse.candidates.values())
    zfc_bases = sorted({sp for rec in zfc.values() for sp in extract_base_spaces(rec)})
    cond_bases = []
    for rec in cond_only.values():
        for sp in extract_base_spaces(rec):
            try:
                validate_unconditional_recipe(c, sp)
            except ConditionalRecipe:
                cond_bases.append(sp)
    cond_bases = sorted(set(cond_bases))

    pure_thms, aux_thms = compute_irredundant_theorems(c, props, set(all_pats))
    known_labels = set(zfc_bases) | set(cond_bases)

    outputs = {
        "meta.tex": generate_meta(),
        "hasse_diagram.tex": generate_hasse_diagram(c, props, all_pats),
        "macro_regime_table.tex": generate_macro_regime_table(props, all_pats, zfc, cond_only),
        "metrizable_table.tex": generate_metrizable_table(props, all_pats, zfc, cond_only, cond_axioms, space_names, known_labels),
        "operator_table.tex": generate_operator_table(c, props),
        "appendix_combinations.tex": generate_appendix_combinations(props, all_pats, zfc, cond_only, cond_axioms, space_names, known_labels),
        "appendix_spaces.tex": generate_appendix_spaces(c, props, zfc_bases, cond_bases),
        "appendix_theorems.tex": generate_appendix_theorems(c, pure_thms, aux_thms),
    }
    outputs["references.bib"] = generate_bibtex(cited_entries(
        MONOGRAPH_DIR.name, MONOGRAPH_DIR, ROOT / "monographs" / "preamble.tex", outputs, load_source_index()))
    return outputs


def main():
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
        for name, expected in outputs.items():
            path = GEN_DIR / name
            if not path.exists() or path.read_text(encoding="utf-8") != expected:
                stale.append(name)
        if stale:
            print("Stale monograph generated files:", ", ".join(stale), file=sys.stderr)
            sys.exit(1)
        print("monograph generated files are up to date.")
        return

    GEN_DIR.mkdir(parents=True, exist_ok=True)
    for name, text in outputs.items():
        path = GEN_DIR / name
        path.write_text(text, encoding="utf-8")
        print(f"wrote {path.relative_to(ROOT)} ({len(text.splitlines())} lines)")


if __name__ == "__main__":
    main()
