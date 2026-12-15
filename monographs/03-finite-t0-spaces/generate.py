"""Deterministic generator for data-backed LaTeX tables, TikZ diagrams, and
bibliography of Topology by Example 3: Finite T0 Spaces.

Reads canonical metadata from monograph.yaml, computes exact witness size
statistics from the 2,260-row catalogue, and generates pure-ASCII
LaTeX tables and cover diagrams under generated/.
"""
from __future__ import annotations

import argparse
import ast
import datetime as dt
import re
import sys
from pathlib import Path

MONOGRAPH_DIR = Path(__file__).resolve().parent
ROOT = MONOGRAPH_DIR.parents[1]
sys.path.insert(0, str(ROOT / "src"))
sys.path.insert(0, str(MONOGRAPH_DIR))

import diagrams  # noqa: E402
from topology_by_example.monograph_bib import BibliographyError, cited_entries  # noqa: E402
from topology_by_example.yaml_load import safe_load_yaml  # noqa: E402

GEN_DIR = MONOGRAPH_DIR / "generated"


def _tex_escape(s: str) -> str:
    return (
        s.replace("\\", r"\textbackslash{}")
        .replace("_", r"\_")
        .replace("&", r"\&")
        .replace("%", r"\%")
        .replace("#", r"\#")
    )


def build_meta_tex() -> str:
    meta = safe_load_yaml((MONOGRAPH_DIR / "monograph.yaml").read_text(encoding="utf-8"))
    vol = int(meta["volume"])
    series = str(meta["series"])
    title = str(meta["title"])
    subtitle = str(meta["subtitle"])
    version = str(meta["version"])
    date_str = str(meta["date"])
    year = dt.date.fromisoformat(date_str).year
    full_title = f"{series} {vol}: {title}"
    series_header = f"{series.upper()} \\textbullet\\ VOLUME {vol}"
    return "\n".join([
        "% Auto-generated from monograph.yaml -- do not edit by hand.",
        rf"\newcommand{{\MonographTitle}}{{{_tex_escape(title)}}}",
        rf"\newcommand{{\MonographSubtitle}}{{{_tex_escape(subtitle)}}}",
        rf"\newcommand{{\MonographFullTitle}}{{{_tex_escape(full_title)}}}",
        rf"\newcommand{{\MonographSeriesHeader}}{{{series_header}}}",
        rf"\newcommand{{\MonographVersion}}{{{_tex_escape(version)}}}",
        rf"\newcommand{{\MonographDate}}{{{_tex_escape(date_str)}}}",
        rf"\newcommand{{\MonographYear}}{{{year}}}",
        "",
    ])


def build_properties_table() -> str:
    """Clean mathematical catalogue of all 32 study properties in five natural families."""
    groups = [
        ("Size, Discreteness, and Separation", [
            (1, "Empty", r"$\emptyset$", "$|X| = 0$"),
            (2, "Singleton", r"$|X|=1$", "$|X| = 1$"),
            (3, "Indiscrete", r"$\mathrm{Ind}$", "Only $\\emptyset$ and $X$ are open ($|X|\\le 1$)"),
            (4, "Discrete", r"$\mathrm{Disc}$", "Every singleton is open (antichain)"),
            (5, "Almost discrete", r"$\mathrm{ADisc}$", "Exactly one non-isolated point (unique nonmaximal element)"),
            (6, "Normal", r"$T_4^*$", "Unique minimal element below every $x$"),
            (7, "Completely normal", r"$T_5^*$", "Every subspace is normal (principal down-sets are chains)"),
            (8, "Semiregular", r"$\mathrm{SR}$", "Regular open sets form a basis"),
            (9, "Extremally disconnected", r"$\mathrm{ED}$", "Unique maximal element above every $x$"),
        ]),
        ("Connectedness and Covering Dimension", [
            (10, "Connected", r"$\mathrm{C}$", "Connected comparability graph (iff path-connected)"),
            (11, "Hereditarily connected", r"$\mathrm{HC}$", "Total order (finite chain)"),
            (12, "Hyperconnected", r"$\mathrm{Hyp}$", "Nonempty with unique maximum $\\top$"),
            (13, "Ultraconnected", r"$\mathrm{Ult}$", "Nonempty with unique minimum $\\bot$"),
            (14, "Biconnected", r"$\mathrm{Bic}$", "Connected, no two disjoint non-trivial conn.\\ subspaces"),
            (15, "Dispersion point", r"$\mathrm{DP}$", "Connected, some $X\\setminus\\{p\\}$ totally disconnected (antichain); holds for $|X|=1$"),
            (16, "Covering dim.\\ $\\le 1$", r"$\dim\le 1$", "Every point lies above at most two minimal elements"),
        ]),
        ("Symmetry and Fixed Points", [
            (17, "Uniquely homogeneous", r"$\mathrm{UH}$", "Transitive free $\\Aut(P)$-action ($D_n$, $n\\le 2$)"),
            (18, "Rigid", r"$\mathrm{Rig}$", "$|\\Aut(P)| = 1$"),
            (19, "Abelian homeo.\\ group", r"$\mathrm{AbAut}$", "$\\Aut(P)$ is abelian"),
            (20, "Homeo.\\ FPP", r"$\HFPP$", "Every $h\\in\\Aut(P)$ has a fixed point"),
            (21, "Fixed-point property", r"$\FPP$", "Every order-preserving $f\\colon P\\to P$ has a fixed point"),
        ]),
        ("Homotopy and Fundamental Groups", [
            (22, "$H$-space", r"$H$-sp.", "Some connected component has a 1-point Stong core"),
            (23, "Simply connected", r"$\mathrm{SC}$", "Nonempty, path-connected, $\\pi_1(X) = 1$"),
            (24, "Aspherical", r"$\mathrm{Asph}$", "$\\pi_n(X, x) = 0$ for all $n\\ge 2$ and $x\\in X$"),
            (25, "Abelian $\\pi_1$", r"$\mathrm{Ab}\pi_1$", "$\\pi_1(X, x)$ is abelian for every $x\\in X$"),
            (26, "Finite $\\pi_1$", r"$\mathrm{Fin}\pi_1$", "$\\pi_1(X, x)$ is finite for every $x\\in X$"),
            (27, "Torsion-free $\\pi_1$", r"$\mathrm{TF}\pi_1$", "$\\pi_1(X, x)$ is torsion-free for every $x\\in X$"),
        ]),
        ("Homology and Euler Characteristic", [
            (28, "Acyclic", r"$\mathrm{Acyc}$", "Nonempty, path-connected, $\\tilde{H}_*(X;\\Z) = 0$"),
            (29, "Rationally acyclic", r"$\Q\text{-Acyc}$", "Nonempty, path-connected, $\\tilde{H}_*(X;\\Q) = 0$"),
            (30, "Torsion-free homology", r"$\mathrm{TF}H$", "$H_n(X;\\Z)$ is torsion-free for all $n\\ge 0$"),
            (31, "Trivial $H_1$", r"$H_1=0$", "$H_1(X;\\Z) = 0$"),
            (32, "Euler char.\\ zero", r"$\chi=0$", "$\\chi(P) = \\sum_{k\\ge 0}(-1)^k c_k(P) = 0$"),
        ]),
    ]
    lines = [
        r"\begingroup\small\setlength{\tabcolsep}{3pt}\begin{longtable}{@{}rll>{\raggedright\arraybackslash}p{0.50\linewidth}@{}}",
        r"\caption{The thirty-two properties of the finite $T_0$ classification, organised into five mathematical families.}\label{tab:properties-32}\\",
        r"\toprule",
        r"\# & Property & Symbol & Order / Topological Characterisation \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"\# & Property & Symbol & Order / Topological Characterisation \\",
        r"\midrule",
        r"\endhead",
        r"\midrule",
        r"\multicolumn{4}{r}{\footnotesize\itshape Continued on next page}\\",
        r"\bottomrule",
        r"\endfoot",
        r"\bottomrule",
        r"\endlastfoot",
    ]
    for g_idx, (gname, rows) in enumerate(groups):
        if g_idx > 0:
            lines.append(r"\midrule")
        lines.append(rf"\multicolumn{{4}}{{l}}{{\textbf{{{gname}}}}} \\")
        lines.append(r"\midrule")
        for idx, name, sym, desc in rows:
            lines.append(f"{idx} & {name} & {sym} & {desc} \\\\")
    lines.append(r"\end{longtable}\endgroup")
    return "\n".join(lines) + "\n"


def build_operator_table() -> str:
    """Master operator transfer table for Part III."""
    rows = [
        ("Connected", r"$\mathbf{F}$", r"$\leftrightarrow$", r"$\mathbf{T}$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$"),
        ("Normal ($T_4^*$)", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\mathbf{F}^*$ ", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\mathbf{F}^*$"),
        ("Semiregular", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\mathbf{F}$", r"$\ast$", r"$\mathbf{T}$", r"$\ast$", r"$\mathbf{F}$"),
        (r"$\dim \le 1$", r"$\leftrightarrow$", r"$\ast$", r"$\ast$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\ast$"),
        (r"Rigid", r"$\ast$", r"$\dagger$", r"$\mathbf{F}$", r"$\ast$", r"$\leftrightarrow^*$", r"$\mathbf{F}_{r\ge 2}$", r"$\mathbf{T}$"),
        (r"Abelian $\Aut$", r"$\ast$", r"$\dagger$", r"$\ast$", r"$\ast$", r"$\leftrightarrow^*$", r"$\mathbf{F}_{r=3}$", r"$\mathbf{T}$"),
        (r"$\FPP$", r"$\mathbf{F}$", r"$\ast$", r"$\Rightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$"),
        (r"$H$-space", r"$\vee$", r"$\leftrightarrow$", r"$\ast$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$"),
        (r"$\chi = 0$", r"$\chi_1+\chi_2$", r"$\chi_1\chi_2$", r"$2-\chi$", r"$\chi_1+\chi_2-1$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$"),
        ("Simply conn.", r"$\mathbf{F}$", r"$\leftrightarrow$", r"$\mathbf{T}_{\mathrm{conn}}$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$"),
        ("Aspherical", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\mathrm{Acyc}$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$"),
        (r"Abelian $\pi_1$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$|\pi_0|\le 2$", r"$\ast$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$"),
        (r"Finite $\pi_1$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$|\pi_0|\le 1$", r"$\ast$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$"),
        (r"Torsion-free $\pi_1$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\mathbf{T}$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$"),
        ("Acyclic", r"$\mathbf{F}$", r"$\leftrightarrow$", r"$\mathrm{Acyc}$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$"),
        (r"$\Q$-acyclic", r"$\mathbf{F}$", r"$\leftrightarrow$", r"$\Q\text{-Acyc}$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$"),
        ("TF homology", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$"),
        (r"$H_1 = 0$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$|\pi_0|\le 1$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$"),
    ]
    lines = [
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{Master transfer behaviour of the principal finite-poset operators (for nonempty inputs). Symbols: $\mathbf{T}$/$\mathbf{F}$ forced true/false, $\leftrightarrow$ preserved and reflected, $\Rightarrow$ preserved, $\vee$ holds iff some factor has it, $\ast$ conditional on auxiliary structure. For $\dagger$ use the factor multiplicities in \cref{cor:product-aut}, componentwise for disconnected products.}\label{tab:operator-transfers}",
        r"\small",
        r"\begin{tabular}{lccccccc}",
        r"\toprule",
        r"Property & $P\sqcup Q$ & $P\times Q$ & $\Sigma P$ & $P\vee Q$ & $P^{\mathrm{sr}}$ & Fan$_r$ & Zigzag \\",
        r"\midrule",
    ]
    for row in rows:
        lines.append(" & ".join(row) + r" \\")
    lines.extend([
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
    ])
    return "\n".join(lines) + "\n"


_PLAN_CACHE = None


def _load_plan():
    global _PLAN_CACHE
    if _PLAN_CACHE is None:
        tools_dir = str(ROOT / "tools")
        if tools_dir not in sys.path:
            sys.path.insert(0, tools_dir)
        import gen_finite_t0_catalogue as cat  # noqa: E402
        import gen_finite_t0_compact as compact  # noqa: E402
        base_plan = compact.plan()
        p, costs = cat.smaller_plan(base_plan)
        _PLAN_CACHE = (p, costs)
    return _PLAN_CACHE


# Canonical 5-family display permutation of the 32 Lean bit coordinates:
# Block 1 (9): Empty, |X|=1, Ind, Disc, ADisc, T4*, T5*, SR, ED
# Block 2 (7): C, HC, Hyp, Ult, Bic, DP, dim<=1
# Block 3 (5): UH, Rig, AbAut, HFPP, FPP
# Block 4 (6): H-sp, SC, Asph, AbPi1, FinPi1, TFPi1
# Block 5 (5): Acyc, QAcyc, TFH, H1=0, chi=0
DISPLAY_BLOCKS = (
    (2, 3, 1, 0, 4, 8, 9, 10, 11),
    (13, 14, 15, 16, 17, 18, 12),
    (5, 6, 7, 20, 19),
    (21, 22, 23, 24, 25, 26),
    (27, 28, 29, 30, 31),
)

LEAN_PROP_SYMBOLS = (
    r"\mathrm{Disc}", r"\mathrm{Ind}", r"\emptyset", r"|X|=1", r"\mathrm{ADisc}",
    r"\mathrm{UH}", r"\mathrm{Rig}", r"\mathrm{AbAut}", r"T_4^*", r"T_5^*",
    r"\mathrm{SR}", r"\mathrm{ED}", r"\dim\le 1", r"\mathrm{C}", r"\mathrm{HC}",
    r"\mathrm{Hyp}", r"\mathrm{Ult}", r"\mathrm{Bic}", r"\mathrm{DP}", r"\FPP",
    r"\HFPP", r"H\text{-sp.}", r"\mathrm{SC}", r"\mathrm{Asph}", r"\mathrm{Ab}\pi_1",
    r"\mathrm{Fin}\pi_1", r"\mathrm{TF}\pi_1", r"\mathrm{Acyc}", r"\Q\text{-Acyc}",
    r"\mathrm{TF}H", r"H_1=0", r"\chi=0",
)

REGIME_SPECS = (
    ("R0", "Discrete and Indiscrete Spaces"),
    ("R1", "Normal or Extremally Disconnected Non-Discrete Spaces"),
    ("R2", "Disconnected Non-Discrete, Non-Normal, Non-ED Spaces"),
    ("R3", r"Connected Spaces of Covering Dimension $\le 1$"),
    ("R4", r"Connected Simply Connected Spaces ($\dim \ge 2$)"),
    ("R5", r"Connected Aspherical Non-Simply-Connected Spaces ($\dim \ge 2$)"),
    ("R6", r"Connected Non-Aspherical Spaces with Finite Non-Trivial $\pi_1$"),
    ("R7", r"Connected Non-Aspherical Spaces with Infinite $\pi_1$ ($\dim \ge 2$)"),
)


def _format_bitcode(word: int) -> str:
    return r"\,".join(
        "".join("1" if ((word >> i) & 1) else "0" for i in block)
        for block in DISPLAY_BLOCKS
    )


def _regime_id(w: int) -> str:
    bit = lambda i: bool((w >> i) & 1)
    if bit(0) or bit(1):
        return "R0"
    if bit(8) or bit(11):
        return "R1"
    if not bit(13):
        return "R2"
    if bit(12):
        return "R3"
    if bit(22):
        return "R4"
    if bit(23):
        return "R5"
    if bit(25):
        return "R6"
    return "R7"


def _seed_family_label(source) -> str:
    raw = str(getattr(source, "module", "") or getattr(source, "source", "") or source)
    if "SeamRows" in raw:
        return "Exchanged-cylinder seam"
    if "BubbleRows" in raw:
        return "Acyclic non-aspherical"
    if "PairedOrders" in raw:
        return "Exchanged-summand sphere"
    if "SmallKlein" in raw or "KleinCircles" in raw:
        return "FPP / Klein bottle model"
    if "SmallGroups" in raw:
        return "Finite nonabelian $\\pi_1$"
    if "SeifertRows" in raw or "JoinedRow" in raw or "Split" in raw:
        return "Seifert / bundle model"
    if "Fast" in raw or "Higman" in raw or "Double" in raw or "Fixed" in raw or "Perfect" in raw:
        return "Structural / Higman seed"
    return "Direct finite poset seed"


def build_summary_tables() -> str:
    """Data-backed tables for the 2,260-row witness census and deduction ladder."""
    _, costs = _load_plan()
    full_sizes = [n for n, _ in costs.values()]
    full_total = len(full_sizes)
    full_pts = sum(full_sizes)
    full_max = max(full_sizes) if full_sizes else 0
    full_buckets = [
        ("0--10 points", sum(1 for n in full_sizes if 0 <= n <= 10)),
        ("11--25 points", sum(1 for n in full_sizes if 11 <= n <= 25)),
        ("26--50 points", sum(1 for n in full_sizes if 26 <= n <= 50)),
        ("51--100 points", sum(1 for n in full_sizes if 51 <= n <= 100)),
        ("101--200 points", sum(1 for n in full_sizes if 101 <= n <= 200)),
        ("201--500 points", sum(1 for n in full_sizes if 201 <= n <= 500)),
        ("501--987 points", sum(1 for n in full_sizes if n > 500)),
    ]

    lines = [
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{Cardinality distribution of all 2,260 witnesses of the 32-property classification.}\label{tab:witness-2260-sizes}",
        r"\begin{tabular}{lrr}",
        r"\toprule",
        r"Cardinality band & Witnesses & Share of 2,260 \\",
        r"\midrule",
    ]
    for label, cnt in full_buckets:
        pct = 100.0 * cnt / full_total if full_total else 0.0
        lines.append(f"{label} & {cnt} & {pct:.1f}\\% \\\\")
    lines.extend([
        r"\midrule",
        f"\\textbf{{Total}} (max {full_max} pts, {full_pts:,} pts combined) & \\textbf{{{full_total:,}}} & \\textbf{{100.0\\%}} \\\\",
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
        "",
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{Deduction ladder for the 32-property finite $T_0$ upper bound.}\label{tab:bound-ladder-32}",
        r"\begin{tabular}{lr}",
        r"\toprule",
        r"Obstruction Layer Added & Profiles left \\",
        r"\midrule",
        r"Point-set, order, symmetry, and elementary algebraic obstructions & 19,051 \\",
        r"+ Standard homology and homotopy implications & 4,620 \\",
        r"+ Elementary finite-poset component and torsion rules & 3,146 \\",
        r"+ Aspherical abelian torus Euler rule & 3,082 \\",
        r"+ Hatcher Prop.~2.45 (aspherical $\Rightarrow$ torsion-free $\pi_1$) & 2,428 \\",
        r"+ Prop.~2.45 corollaries (torsion-free homology, $\chi\neq 0$, acyclicity) & 2,332 \\",
        r"+ Hurewicz--Whitehead rule (simply connected $\land$ acyclic $\Rightarrow$ aspherical) & 2,320 \\",
        r"+ Dimension-$\le 1$ fixed-point theorem ($\dim\le 1 \land \FPP \Rightarrow$ simply connected) & \textbf{2,260} \\",
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
    ])
    return "\n".join(lines) + "\n"


def build_base_spaces_table() -> str:
    """Summary inventory of the principal base spaces illustrated in Monograph 3."""
    rows = [
        (r"$C_4$", 4, 4, "2--2", r"$S^1$", r"$\Z$", r"$0$", r"Fig.~\ref{fig:elementary-zoo}"),
        (r"$\Sigma C_4$", 6, 8, "2--2--2", r"$S^2$", r"$1$", r"$2$", r"Fig.~\ref{fig:elementary-zoo}"),
        (r"$\Sigma^2 C_4$", 8, 12, "2--2--2--2", r"$S^3$", r"$1$", r"$0$", r"Fig.~\ref{fig:elementary-zoo}"),
        (r"$C_{11}$ (FPP circle)", 11, 17, "4--4--3", r"$S^1$ (FPP)", r"$\Z$", r"$0$", r"Fig.~\ref{fig:small-models}"),
        (r"Minimal $\R P^2$", 13, 24, "4--6--3", r"$\R P^2$", r"$\Z/2$", r"$1$", r"Fig.~\ref{fig:small-models}"),
        (r"Circle model", 14, 26, "4--6--4", r"$S^1$ (FPP)", r"$\Z$", r"$0$", r"Fig.~\ref{fig:small-models}"),
        (r"Two-circle model", 14, 14, "5--7--2", r"$S^1\sqcup S^1$", r"$\Z,\Z$", r"$0$", r"Fig.~\ref{fig:small-models}"),
        (r"Rigid rooted tree", 14, 18, "1--6--7", r"$\{*\}$", r"$1$", r"$1$", r"Fig.~\ref{fig:rigid-surfaces}"),
        (r"Torus $C_4\times C_4$", 16, 32, "4--8--4", r"$T^2$", r"$\Z^2$", r"$0$", r"Fig.~\ref{fig:rigid-surfaces}"),
        (r"Rigid bicycle", 17, 18, "9--8", r"$S^1\vee S^1$", r"$F_2$", r"$-1$", r"Fig.~\ref{fig:rigid-surfaces}"),
        (r"$M(\Z/3,1)$", 17, 34, "6--8--3", r"$M(\Z/3,1)$", r"$\Z/3$", r"$1$", r"Sec.~\ref{sec:atlas-surfaces}"),
        (r"FPP Klein bottle", 23, 46, "5--11--7", r"$K^2$ (FPP)", r"$\Z\rtimes\Z$", r"$0$", r"Fig.~\ref{fig:klein23}"),
        (r"Klein bottle (pres.)", 24, 48, "8--11--5", r"$K^2$", r"$\Z\rtimes\Z$", r"$0$", r"Fig.~\ref{fig:rigid-surfaces}"),
        (r"$\R P^2$ face poset", 31, 60, "6--15--10", r"$\R P^2$", r"$\Z/2$", r"$1$", r"Fig.~\ref{fig:rp2-moore}"),
        (r"Moore $M(\Z/2,2)$", 33, 72, "2--6--15--10", r"$\Sigma\R P^2$", r"$1$", r"$1$", r"Fig.~\ref{fig:rp2-moore}"),
        (r"Balanced $S_3$ ($S_{3b}$)", 37, 78, "14--17--6", r"$\Q$-acyclic", r"$S_3$", r"$1$", r"Fig.~\ref{fig:s3b-genus2}"),
        (r"Genus-2 surface", 46, 96, "16--21--9", r"$\Sigma_2$", r"$\pi_1(\Sigma_2)$", r"$-2$", r"Fig.~\ref{fig:s3b-genus2}"),
        (r"Torus bundle", 70, 213, "9--27--26--8", r"Asph.\ bdl", r"Nonab.\ tf", r"$0$", r"Fig.~\ref{fig:bundle}"),
        (r"$P(2I)$", 77, 178, "34--37--6", r"Acyclic", r"$2I$ ($120$)", r"$1$", r"Fig.~\ref{fig:acyclic-complexes}"),
        (r"Seifert sphere", 80, 255, "10--30--30--10", r"Asph.\ 3-mfd", r"Seifert", r"$0$", r"Fig.~\ref{fig:seifert}"),
        (r"Acyclic non-asph.", 84, 231, "25--37--11--8--3", r"Acyclic, $\pi_2\neq 0$", r"$G$ (Higman)", r"$1$", r"Fig.~\ref{fig:acyclic84}"),
        (r"$X_{93}$ (open)", 93, 218, "42--45--6", r"Acyclic", r"Open", r"$1$", r"Fig.~\ref{fig:open-22851dff}"),
        (r"Higman $K$", 97, 216, "40--45--12", r"Acyclic", r"$G$ (Higman)", r"$1$", r"Fig.~\ref{fig:higman}"),
    ]
    lines = [
        r"\begin{longtable}{lrrllllc}",
        r"\caption{Principal base finite $T_0$ spaces of Volume~3, with cardinality, cover count, height-layer profile, weak homotopy type, fundamental group, Euler characteristic, and diagram reference.}\label{tab:base-spaces}\\",
        r"\toprule",
        r"Base Space & $|X|$ & Covers & Layers & Type & $\pi_1$ & $\chi$ & Figure \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"Base Space & $|X|$ & Covers & Layers & Type & $\pi_1$ & $\chi$ & Figure \\",
        r"\midrule",
        r"\endhead",
        r"\bottomrule",
        r"\endlastfoot",
    ]
    for name, n, cov, layers, htype, pi1, chi, fig in rows:
        lines.append(f"{name} & {n} & {cov} & {layers} & {htype} & {pi1} & {chi} & {fig} \\\\")
    lines.append(r"\end{longtable}")
    return "\n".join(lines) + "\n"


def build_references_bib(generated_tex: dict[str, str]) -> str:
    """Emit generated/references.bib containing only cited entries from data/sources/index.yaml."""
    index_path = ROOT / "data" / "sources" / "index.yaml"
    index_entries = safe_load_yaml(index_path.read_text(encoding="utf-8"))
    preamble = MONOGRAPH_DIR.parent / "preamble.tex"
    entries = cited_entries("03-finite-t0-spaces", MONOGRAPH_DIR, preamble, generated_tex, index_entries)
    if not entries:
        return "% No entries cited from data/sources/index.yaml (all citations resolved via extra_refs.bib).\n"
    blocks = ["% Auto-generated from data/sources/index.yaml -- cited entries only."]
    for e in entries:
        eid = e["id"]
        etype = e.get("bibtex_type", "misc")
        fields = []
        for k in ("author", "title", "journal", "booktitle", "publisher", "year", "volume", "number", "pages"):
            if e.get(k):
                fields.append(f"  {k} = {{{e[k]}}}")
        blocks.append(f"@{etype}{{{eid},\n" + ",\n".join(fields) + "\n}")
    return "\n\n".join(blocks) + "\n"


def build_operator_counts() -> str:
    """Count the last construction used for each witness in the selected plan."""
    p, costs = _load_plan()
    groups = [
        (p.direct, "Direct seeds", r"Base spaces (Part~\ref{part:atlas})"),
        (p.pairs, "Distinct disjoint pairs", r"$P\sqcup Q$ with non-isomorphic components"),
        (p.fans, "Largest-ideal fans", r"$\operatorname{Fan}_r(P)$ controls symmetry"),
        (p.copies, "Self-unions", r"$P\sqcup P$ gives a free involution and doubles $\chi$"),
        (p.caps, "Semiregular caps", r"Sparse semiregular completion"),
        (p.twins, "Twin decorations", r"Beat-point twins control symmetry and $\HFPP$"),
        (p.spheres, "Sphere products", r"$(\Sigma C_4)\times P$ preserves $\pi_1$ and destroys asphericity"),
        (p.circles, "Circle products", r"$C_4\times P$ forces $\chi=0$ and adds a $\Z$ factor to $\pi_1$"),
        (p.rigid, "Rigidifications", "Leaves break automorphisms"),
        (p.fences, "Zigzag fences", "Rigid semiregular decorations"),
    ]
    total = len(costs)
    assert sum(len(group) for group, _, _ in groups) == total
    lines = [
        r"\begin{center}\small",
        r"\begin{tabular}{@{}l>{\raggedright\arraybackslash}p{0.54\linewidth}r@{}}",
        r"\toprule",
        r"Operator family & Action on finite posets & Profiles \\",
        r"\midrule",
    ]
    for group, name, action in groups:
        lines.append(rf"{name} & {action} & {len(group):,} \\")
    lines.extend([
        r"\midrule",
        rf"\textbf{{Total}} & {len(p.direct)} seeds and {total-len(p.direct):,} derived profiles & \textbf{{{total:,}}} \\",
        r"\bottomrule",
        r"\end{tabular}\end{center}",
    ])
    return "\n".join(lines) + "\n"


def build_regime_table() -> str:
    """Data-backed regime decomposition table of all 2,260 realised profiles."""
    p, costs = _load_plan()
    words = sorted(p.words())
    lines = [
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{Macro-regime decomposition of the 2,260 realised finite $T_0$ profiles, showing direct seed counts, operator-derived counts, and maximum witness cardinality per regime.}\label{tab:regimes}",
        r"\small",
        r"\begin{tabular}{@{}l>{\raggedright\arraybackslash}p{0.48\linewidth}rrrr@{}}",
        r"\toprule",
        r"Regime & Description & Profiles & Seeds & Derived & Max $|X|$ \\",
        r"\midrule",
    ]
    tot_p = tot_s = tot_o = max_all = 0
    for rid, title in REGIME_SPECS:
        rw = [w for w in words if _regime_id(w) == rid]
        rs = [w for w in rw if w in p.direct]
        ro = len(rw) - len(rs)
        rmax = max(costs[w][0] for w in rw) if rw else 0
        tot_p += len(rw)
        tot_s += len(rs)
        tot_o += ro
        max_all = max(max_all, rmax)
        lines.append(f"{rid} & {title} & {len(rw):,} & {len(rs)} & {ro:,} & {rmax} \\\\")
    lines.extend([
        r"\midrule",
        f"\\textbf{{Total}} & All realised 32-property profiles & \\textbf{{{tot_p:,}}} & \\textbf{{{tot_s}}} & \\textbf{{{tot_o:,}}} & \\textbf{{{max_all}}} \\\\",
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
    ])
    return "\n".join(lines) + "\n"


def _clause_ref_and_group(idx: int) -> tuple[str, str]:
    """Map each 1-based clause index (1..83) of fullClauses to (group, theorem label)."""
    if idx in (1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 44, 45):
        return ("Size, Discreteness, and Almost-Discreteness", "thm:obs-size-disc")
    if idx in (18, 21, 22, 23, 26, 46, 50, 55, 56, 58):
        return ("Separation and Order Structure", "thm:obs-sep-order")
    if idx in (28, 29, 30, 33, 34, 51, 52, 53, 54, 57, 75, 78):
        return ("Connectedness, Biconnectedness, and Dispersion Points", "thm:obs-conn-bic-dp")
    if idx in (15, 16, 17, 31, 35, 48, 76, 80):
        return ("Symmetry and Fixed-Point Exclusions", "thm:obs-symmetry")
    if idx in (19, 20, 24, 25, 47, 49):
        return ("Contractible Components of Normal and ED Spaces", "thm:obs-normal-ed-homotopy")
    if idx in (32, 37, 38, 40, 41, 42, 43, 62, 63, 67, 68, 69, 70, 71, 72, 73, 74, 81):
        return ("Elementary Homotopy, Homology, and $H$-Space Rules", "thm:obs-elem-alg")
    if idx == 36:
        return ("Finite-Poset Lefschetz Fixed-Point Theorem", "thm:lefschetz-finite")
    if idx == 39:
        return ("Hatcher's Proposition 2.45 and Asphericity", "thm:hatcher-245")
    if idx in (64, 66, 77, 79, 83):
        return ("Hatcher's Proposition 2.45 and Asphericity", "cor:hatcher-245")
    if idx == 65:
        return ("Hurewicz--Whitehead Acyclicity Criterion", "thm:hurewicz-acyclic")
    if idx in (27, 60, 61, 82):
        return (r"Free Fundamental Groups in Dimension $\le 1$", "thm:obs-dim1-alg")
    if idx == 59:
        return (r"Simple Connectedness in Dimension $\le 1$", "thm:conjecture-c1")
    raise ValueError(f"Unmapped clause index: {idx}")


def build_appendix_theorems() -> str:
    """Auto-generated Appendix B: Complete table of all 83 irredundant exclusion clauses."""
    ub_path = ROOT / "lean" / "TopologyByExample" / "Wip" / "FiniteT0FullUpperBound.lean"
    text = ub_path.read_text(encoding="utf-8")
    m = re.search(r"def fullClauses : List \(List \(Literal 32\)\) :=\s*(\[.*?\n\n)", text, re.S)
    if not m:
        raise ValueError("Could not parse fullClauses from FiniteT0FullUpperBound.lean")
    raw = m.group(1).strip().replace("true", "True").replace("false", "False")
    clauses = ast.literal_eval(raw)
    assert len(clauses) == 83, f"Expected 83 clauses, got {len(clauses)}"

    lines = [
        "% Auto-generated Appendix B: Exact irredundant 83-clause exclusion core",
        r"Together, these 83 irredundant clauses over the 32 study properties eliminate all $4{,}294{,}965{,}036$ impossible boolean assignments, leaving precisely the $2{,}260$ realised finite $T_0$ profiles. Every clause is proved in full in Part~\ref{part:obstructions}.",
        "",
        r"\begingroup\scriptsize\setlength{\tabcolsep}{4pt}",
        r"\begin{longtable}{@{}r>{\raggedright\arraybackslash}p{6.6cm}>{\raggedright\arraybackslash}p{4.6cm}l@{}}",
        r"\toprule",
        r"\# & Exclusion Clause & Mathematical Family & Proof \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"\# & Exclusion Clause & Mathematical Family & Proof \\",
        r"\midrule",
        r"\endhead",
        r"\midrule",
        r"\multicolumn{4}{r}{\footnotesize\itshape Continued on next page}\\",
        r"\bottomrule",
        r"\endfoot",
        r"\bottomrule",
        r"\endlastfoot",
    ]
    for idx, cl in enumerate(clauses, 1):
        neg = [LEAN_PROP_SYMBOLS[i] for i, b in cl if not b]
        pos = [LEAN_PROP_SYMBOLS[i] for i, b in cl if b]
        if neg and pos:
            formula = "$" + r" \wedge ".join(neg) + r" \Rightarrow " + r" \vee ".join(pos) + "$"
        elif neg:
            formula = "$" + r" \wedge ".join(neg) + r" \Rightarrow \bot$"
        else:
            formula = "$" + r" \vee ".join(pos) + "$"
        group, ref = _clause_ref_and_group(idx)
        lines.append(f"{idx} & {formula} & {group} & \\cref{{{ref}}} \\\\")
    lines.extend([
        r"\end{longtable}",
        r"\endgroup",
    ])
    return "\n".join(lines) + "\n"


def _canonical_ordering():
    """Return deterministic profile numbers (#1..#2260) and seed numbers (S001..S274)."""
    p, costs = _load_plan()
    reg_rank = {rid: i for i, (rid, _) in enumerate(REGIME_SPECS)}
    ordered_words = sorted(
        p.words(),
        key=lambda w: (reg_rank[_regime_id(w)], _format_bitcode(w), w),
    )
    word_to_idx = {w: i + 1 for i, w in enumerate(ordered_words)}
    ordered_seeds = sorted(
        p.direct.keys(),
        key=lambda w: (reg_rank[_regime_id(w)], costs[w][0], word_to_idx[w]),
    )
    seed_to_id = {w: f"S{i + 1:03d}" for i, w in enumerate(ordered_seeds)}
    return ordered_words, word_to_idx, ordered_seeds, seed_to_id


def build_appendix_spaces() -> str:
    """Auto-generated Appendix C: Complete 274-seed inventory with 32-bit profiles."""
    p, costs = _load_plan()
    _, word_to_idx, ordered_seeds, seed_to_id = _canonical_ordering()
    lines = [
        "% Auto-generated Appendix C: Complete inventory of all 274 direct seed spaces",
        r"The $274$ direct seed spaces below, combined with the nine finite-poset operators of Chapter~\ref{ch:operators}, generate all $2{,}260$ realised profiles with every witness of at most $987$ points. Each 32-bit profile uses the five-block ordering \texttt{9\,7\,5\,6\,5} of Appendix~\ref{app:properties}: Size/Separation~(9), Connectedness/Dimension~(7), Symmetry/Fixed Points~(5), Homotopy/$\pi_1$~(6), and Homology/$\chi$~(5).",
        "",
        r"\begingroup\scriptsize\setlength{\tabcolsep}{3.2pt}",
        r"\begin{longtable}{@{}llllrrl@{}}",
        r"\toprule",
        r"Seed & Profile & 32-bit vector (9\,7\,5\,6\,5) & Reg. & $|X|$ & Max & Family \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"Seed & Profile & 32-bit vector (9\,7\,5\,6\,5) & Reg. & $|X|$ & Max & Family \\",
        r"\midrule",
        r"\endhead",
        r"\midrule",
        r"\multicolumn{7}{r}{\footnotesize\itshape Continued on next page}\\",
        r"\bottomrule",
        r"\endfoot",
        r"\bottomrule",
        r"\endlastfoot",
    ]
    for w in ordered_seeds:
        sid = seed_to_id[w]
        pidx = word_to_idx[w]
        n, m = costs[w]
        rid = _regime_id(w)
        fam = _seed_family_label(p.direct[w])
        bits = _format_bitcode(w)
        lines.append(
            f"\\texttt{{{sid}}} & \\#{pidx} & \\texttt{{{bits}}} & {rid} & {n} & {m} & {fam} \\\\"
        )
    lines.extend([
        r"\end{longtable}",
        r"\endgroup",
    ])
    return "\n".join(lines) + "\n"


def build_appendix_combinations() -> str:
    """Auto-generated Appendix D: Complete master index of all 2,260 realised profiles."""
    p, costs = _load_plan()
    ordered_words, word_to_idx, _, seed_to_id = _canonical_ordering()

    def describe_recipe(w: int) -> str:
        if w in p.direct:
            sid = seed_to_id[w]
            fam = _seed_family_label(p.direct[w])
            return f"Seed \\texttt{{{sid}}} ({fam})"
        if w in p.pairs:
            x, y = p.pairs[w]
            return f"\\#{word_to_idx[x]} $\\sqcup$ \\#{word_to_idx[y]}"
        if w in p.copies:
            x = p.copies[w]
            return f"\\#{word_to_idx[x]} $\\sqcup$ \\#{word_to_idx[x]}"
        if w in p.fans:
            x, r = p.fans[w]
            return f"$\\operatorname{{Fan}}_{{{r}}}$(\\#{word_to_idx[x]})"
        if w in p.caps:
            x = p.caps[w]
            return f"Semiregular cap $\\mathrm{{SR}}$(\\#{word_to_idx[x]})"
        if w in p.twins:
            x = p.twins[w]
            return f"Twin decoration $\\mathrm{{Twin}}$(\\#{word_to_idx[x]})"
        if w in p.spheres or w in p.circles:
            factor, x = (r"\Sigma C_4", p.spheres[w]) if w in p.spheres else ("C_4", p.circles[w])
            suffix = ""
            if w & 64:
                suffix = " (one marked fibre)"
            elif w & x & 1024 and (x & 64 or not x & 128):
                suffix = " (sparse)"
            return rf"${factor} \times$ \#{word_to_idx[x]}{suffix}"
        if w in p.rigid:
            x = p.rigid[w]
            return f"Rigidification $\\mathrm{{Rig}}$(\\#{word_to_idx[x]})"
        if w in p.fences:
            x = p.fences[w]
            return f"Zigzag fence $\\mathrm{{Fence}}$(\\#{word_to_idx[x]})"
        raise ValueError(f"No recipe for word {w}")

    lines = [
        "% Auto-generated Appendix D: Complete master index of all 2,260 realised profiles",
        r"Every one of the $2{,}260$ realised finite $T_0$ profiles is indexed below, partitioned into the eight macro-regimes R0--R7 of Chapter~\ref{ch:macro-reductions}. Each 32-bit code lists the thirty-two study properties in the five-block canonical order \texttt{9\,7\,5\,6\,5} of Appendix~\ref{app:properties}:",
        r"Size/Separation~(9: $\emptyset,|X|=1,\mathrm{Ind},\mathrm{Disc},\mathrm{ADisc},T_4^*,T_5^*,\mathrm{SR},\mathrm{ED}$),",
        r"Connectedness/Dimension~(7: $\mathrm{C},\mathrm{HC},\mathrm{Hyp},\mathrm{Ult},\mathrm{Bic},\mathrm{DP},\dim\le 1$),",
        r"Symmetry/Fixed Points~(5: $\mathrm{UH},\mathrm{Rig},\mathrm{AbAut},\HFPP,\FPP$),",
        r"Homotopy (6: $H\text{-sp.},\mathrm{SC},\mathrm{Asph},\mathrm{Ab}\pi_1,\mathrm{Fin}\pi_1,\mathrm{TF}\pi_1$), and",
        r"Homology (5: $\mathrm{Acyc},\Q\text{-Acyc},\mathrm{TF}H,H_1=0,\chi=0$).",
        "",
    ]
    for rid, title in REGIME_SPECS:
        rw = [w for w in ordered_words if _regime_id(w) == rid]
        lines.extend([
            f"\\section{{Regime {rid}: {title} ({len(rw):,} profiles)}}",
            r"\begingroup\scriptsize\setlength{\tabcolsep}{3.2pt}",
            r"\begin{longtable}{@{}rlrl@{}}",
            r"\toprule",
            r"\# & 32-bit vector (9\,7\,5\,6\,5) & $|X|$ & Constructive witness recipe \\",
            r"\midrule",
            r"\endfirsthead",
            r"\toprule",
            r"\# & 32-bit vector (9\,7\,5\,6\,5) & $|X|$ & Constructive witness recipe \\",
            r"\midrule",
            r"\endhead",
            r"\bottomrule",
            r"\endfoot",
            r"\bottomrule",
            r"\endlastfoot",
        ])
        for w in rw:
            idx = word_to_idx[w]
            n = costs[w][0]
            bits = _format_bitcode(w)
            rec = describe_recipe(w)
            lines.append(f"{idx} & \\texttt{{{bits}}} & {n} & {rec} \\\\")
        lines.extend([
            r"\end{longtable}",
            r"\endgroup",
            "",
        ])
    return "\n".join(lines) + "\n"


def build_all() -> dict[str, str]:
    out: dict[str, str] = {}
    out["meta.tex"] = build_meta_tex()
    out["properties_table.tex"] = build_properties_table()
    out["operator_table.tex"] = build_operator_table()
    out["summary_tables.tex"] = build_summary_tables()
    out["operator_counts.tex"] = build_operator_counts()
    out["regime_table.tex"] = build_regime_table()
    out["base_spaces_table.tex"] = build_base_spaces_table()
    out["appendix_theorems.tex"] = build_appendix_theorems()
    out["appendix_spaces.tex"] = build_appendix_spaces()
    out["appendix_combinations.tex"] = build_appendix_combinations()
    out.update(diagrams.build_all_diagrams())
    out["references.bib"] = build_references_bib(out)
    return out


def main() -> int:
    parser = argparse.ArgumentParser(description="Generate LaTeX/TikZ artifacts for Monograph 3.")
    parser.add_argument("--check", action="store_true", help="Verify generated/ files are up to date.")
    args = parser.parse_args()

    try:
        expected = build_all()
    except BibliographyError as exc:
        print(f"Bibliography error: {exc}", file=sys.stderr)
        return 1

    if args.check:
        stale = []
        for name, content in expected.items():
            path = GEN_DIR / name
            if not path.is_file() or path.read_text(encoding="utf-8") != content:
                stale.append(name)
        if stale:
            print(f"Stale generated files in {GEN_DIR}: {', '.join(stale)}", file=sys.stderr)
            return 1
        print(f"All {len(expected)} generated files in {GEN_DIR.name}/ are up to date.")
        return 0

    GEN_DIR.mkdir(parents=True, exist_ok=True)
    for name, content in expected.items():
        (GEN_DIR / name).write_text(content, encoding="utf-8")
    print(f"Generated {len(expected)} files in {GEN_DIR}.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
