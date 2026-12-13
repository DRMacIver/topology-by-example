"""Deterministic generator for data-backed LaTeX tables, TikZ diagrams, and
bibliography of Topology by Example 3: Finite T0 Spaces.

Reads canonical metadata from monograph.yaml, computes exact witness size
statistics from the 230-row and 2,260-row catalogues, and generates pure-ASCII
LaTeX tables and bundled Hasse diagrams under generated/.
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
sys.path.insert(0, str(MONOGRAPH_DIR))

import diagrams  # noqa: E402
from topology_by_example.monograph_bib import BibliographyError, cited_entries  # noqa: E402
from topology_by_example.yaml_load import safe_load_yaml  # noqa: E402

GEN_DIR = MONOGRAPH_DIR / "generated"
WITNESS_DIR = ROOT / "lean" / "TopologyByExample" / "Slices" / "FiniteT0" / "Witnesses"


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
    """Clean mathematical catalogue of all 32 study properties."""
    rows_23 = [
        (1, "Discrete", r"$\mathrm{Disc}$", "Every singleton is open (antichain)"),
        (2, "Indiscrete", r"$\mathrm{Ind}$", "Only $\\emptyset$ and $X$ are open ($|X|\\le 1$)"),
        (3, "Empty", r"$\emptyset$", "$|X| = 0$"),
        (4, "Singleton", r"$|X|=1$", "$|X| = 1$"),
        (5, "Almost discrete", r"$\mathrm{ADisc}$", "Every open set is closed (equivalently, discrete)"),
        (6, "Uniquely homogeneous", r"$\mathrm{UH}$", "Transitive free $\\Aut(P)$-action ($D_n$, $n\\le 2$)"),
        (7, "Rigid", r"$\mathrm{Rig}$", "$|\\Aut(P)| = 1$"),
        (8, "Abelian homeo.\\ group", r"$\mathrm{AbAut}$", "$\\Aut(P)$ is abelian"),
        (9, "Normal", r"$T_4^*$", "Unique minimal element below every $x$"),
        (10, "Completely normal", r"$T_5^*$", "Every subspace is normal (principal down-sets are chains)"),
        (11, "Semiregular", r"$\mathrm{SR}$", "Regular open sets form a basis"),
        (12, "Extremally disconnected", r"$\mathrm{ED}$", "Unique maximal element above every $x$"),
        (13, "Covering dim.\\ $\\le 1$", r"$\dim\le 1$", "Every point lies above at most two minimal elements"),
        (14, "Connected", r"$\mathrm{C}$", "Connected comparability graph (iff path-connected)"),
        (15, "Hereditarily connected", r"$\mathrm{HC}$", "Total order (finite chain)"),
        (16, "Hyperconnected", r"$\mathrm{Hyp}$", "Nonempty with unique maximum $\\top$"),
        (17, "Ultraconnected", r"$\mathrm{Ult}$", "Nonempty with unique minimum $\\bot$"),
        (18, "Biconnected", r"$\mathrm{Bic}$", "Connected, no two disjoint non-trivial conn.\\ subspaces"),
        (19, "Dispersion point", r"$\mathrm{DP}$", "Connected, $|X|\\ge 2$, some $X\\setminus\\{p\\}$ an antichain"),
        (20, "Fixed-point property", r"$\FPP$", "Every order-preserving $f\\colon P\\to P$ has a fixed point"),
        (21, "Homeo.\\ FPP", r"$\HFPP$", "Every $h\\in\\Aut(P)$ has a fixed point"),
        (22, "$H$-space", r"$H$-sp.", "Some connected component has a 1-point Stong core"),
        (23, "Euler char.\\ zero", r"$\chi=0$", "$\\chi(P) = \\sum_{k\\ge 0}(-1)^k c_k(P) = 0$"),
    ]
    rows_9 = [
        (24, "Simply connected", r"$\mathrm{SC}$", "Nonempty, path-connected, $\\pi_1(X) = 1$"),
        (25, "Aspherical", r"$\mathrm{Asph}$", "$\\pi_n(X, x) = 0$ for all $n\\ge 2$ and $x\\in X$"),
        (26, "Abelian $\\pi_1$", r"$\mathrm{Ab}\pi_1$", "$\\pi_1(X, x)$ is abelian for every $x\\in X$"),
        (27, "Finite $\\pi_1$", r"$\mathrm{Fin}\pi_1$", "$\\pi_1(X, x)$ is finite for every $x\\in X$"),
        (28, "Torsion-free $\\pi_1$", r"$\mathrm{TF}\pi_1$", "$\\pi_1(X, x)$ is torsion-free for every $x\\in X$"),
        (29, "Acyclic", r"$\mathrm{Acyc}$", "Nonempty, path-connected, $\\tilde{H}_*(X;\\Z) = 0$"),
        (30, "Rationally acyclic", r"$\Q\text{-Acyc}$", "Nonempty, path-connected, $\\tilde{H}_*(X;\\Q) = 0$"),
        (31, "Torsion-free homology", r"$\mathrm{TF}H$", "$H_n(X;\\Z)$ is torsion-free for all $n\\ge 0$"),
        (32, "Trivial $H_1$", r"$H_1=0$", "$H_1(X;\\Z) = 0$"),
    ]
    lines = [
        r"\begin{longtable}{rlll}",
        r"\caption{The thirty-two properties of the finite $T_0$ classification.}\label{tab:properties-32}\\",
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
        r"\multicolumn{4}{l}{\textbf{Part I: The 23 Projected Properties (Exact 230-Profile Classification)}} \\",
        r"\midrule",
    ]
    for idx, name, sym, desc in rows_23:
        lines.append(f"{idx} & {name} & {sym} & {desc} \\\\")
    lines.extend([
        r"\midrule",
        r"\multicolumn{4}{l}{\textbf{Part II: The 9 Homotopy and Homology Properties (Full 2,260-Profile Classification)}} \\",
        r"\midrule",
    ])
    for idx, name, sym, desc in rows_9:
        lines.append(f"{idx} & {name} & {sym} & {desc} \\\\")
    lines.append(r"\end{longtable}")
    return "\n".join(lines) + "\n"


def build_operator_table() -> str:
    """Master operator transfer table for Part III."""
    rows = [
        ("Connected", r"$\mathbf{F}$", r"$\leftrightarrow$", r"$\mathbf{T}$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$"),
        ("Normal ($T_4^*$)", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\mathbf{F}^*$ ", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\mathbf{F}^*$"),
        ("Semiregular", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\mathbf{F}$", r"$\ast$", r"$\mathbf{T}$", r"$\ast$", r"$\mathbf{F}$"),
        (r"$\dim \le 1$", r"$\leftrightarrow$", r"$\ast$", r"$\ast$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\leftrightarrow$", r"$\ast$"),
        (r"Rigid", r"$\ast$", r"$\ast$", r"$\mathbf{F}$", r"$\ast$", r"$\leftrightarrow^*$", r"$\mathbf{F}_{r\ge 2}$", r"$\mathbf{T}$"),
        (r"Abelian $\Aut$", r"$\ast$", r"$\ast$", r"$\ast$", r"$\ast$", r"$\leftrightarrow^*$", r"$\mathbf{F}_{r=3}$", r"$\mathbf{T}$"),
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
        r"\caption{Master transfer behaviour of the principal finite-poset operators (for nonempty inputs). Symbols: $\mathbf{T}$/$\mathbf{F}$ forced true/false, $\leftrightarrow$ preserved and reflected, $\Rightarrow$ preserved, $\vee$ holds iff some factor has it, $\ast$ conditional on auxiliary structure.}\label{tab:operator-transfers}",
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


def build_summary_tables() -> str:
    """Data-backed tables for the 230-row and 2,260-row witness censuses and bound ladder."""
    sizes: list[int] = []
    if WITNESS_DIR.is_dir():
        for f in sorted(WITNESS_DIR.glob("Batch*.lean")):
            txt = f.read_text(encoding="utf-8")
            for m in re.finditer(r"def w(\d+) : Code := .\[([^\]]*)\]", txt):
                arr = m.group(2).strip()
                n = 0 if not arr else len(arr.split(","))
                sizes.append(n)
    total_w = len(sizes)
    total_pts = sum(sizes)
    max_pts = max(sizes) if sizes else 0

    buckets = [
        ("0--4 points", sum(1 for n in sizes if 0 <= n <= 4)),
        ("5--7 points", sum(1 for n in sizes if 5 <= n <= 7)),
        ("8--10 points", sum(1 for n in sizes if 8 <= n <= 10)),
        ("11--20 points", sum(1 for n in sizes if 11 <= n <= 20)),
        ("21--40 points", sum(1 for n in sizes if 21 <= n <= 40)),
        ("41--120 points", sum(1 for n in sizes if 41 <= n <= 120)),
        ("121--213 points", sum(1 for n in sizes if n > 120)),
    ]

    tools_dir = str(ROOT / "tools")
    if tools_dir not in sys.path:
        sys.path.insert(0, tools_dir)
    import gen_finite_t0_catalogue as cat  # noqa: E402
    import gen_finite_t0_compact as compact  # noqa: E402
    plan = compact.plan()
    _, costs = cat.smaller_plan(plan)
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
        r"\caption{Cardinality distribution of the 230 witnesses of the 23-property projected classification.}\label{tab:witness-230-sizes}",
        r"\begin{tabular}{lrr}",
        r"\toprule",
        r"Cardinality band & Witnesses & Share of 230 \\",
        r"\midrule",
    ]
    for label, cnt in buckets:
        pct = 100.0 * cnt / total_w if total_w else 0.0
        lines.append(f"{label} & {cnt} & {pct:.1f}\\% \\\\")
    lines.extend([
        r"\midrule",
        f"\\textbf{{Total}} (max {max_pts} pts, {total_pts:,} pts combined) & \\textbf{{{total_w}}} & \\textbf{{100.0\\%}} \\\\",
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
        "",
        r"\begin{table}[htbp]",
        r"\centering",
        r"\caption{Cardinality distribution of all 2,260 witnesses of the complete 32-property classification.}\label{tab:witness-2260-sizes}",
        r"\begin{tabular}{lrr}",
        r"\toprule",
        r"Cardinality band & Witnesses & Share of 2,260 \\",
        r"\midrule",
    ])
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
        r"Obstruction Layer Added & Remaining Consistent Profiles \\",
        r"\midrule",
        r"The 52 projected clauses + 17 elementary algebraic rules & 19,051 \\",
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
        (r"FPP Klein bottle", 23, 46, "5--11--7", r"$K^2$ (FPP)", r"$\Z\rtimes\Z$", r"$0$", r"Fig.~\ref{fig:klein23-acyclic84}"),
        (r"Klein bottle (pres.)", 24, 48, "8--11--5", r"$K^2$", r"$\Z\rtimes\Z$", r"$0$", r"Fig.~\ref{fig:rigid-surfaces}"),
        (r"$\R P^2$ face poset", 31, 60, "6--15--10", r"$\R P^2$", r"$\Z/2$", r"$1$", r"Fig.~\ref{fig:rp2-moore}"),
        (r"Moore $M(\Z/2,2)$", 33, 72, "2--6--15--10", r"$\Sigma\R P^2$", r"$1$", r"$1$", r"Fig.~\ref{fig:rp2-moore}"),
        (r"Balanced $S_3$ ($S_{3b}$)", 37, 80, "14--17--6", r"$\Q$-acyclic", r"$S_3$", r"$1$", r"Fig.~\ref{fig:s3b-genus2}"),
        (r"Genus-2 surface", 46, 96, "16--21--9", r"$\Sigma_2$", r"$\pi_1(\Sigma_2)$", r"$-2$", r"Fig.~\ref{fig:s3b-genus2}"),
        (r"Torus bundle", 70, 213, "9--27--26--8", r"Asph.\ bdl", r"Nonab.\ tf", r"$0$", r"Fig.~\ref{fig:seifert-bundle}"),
        (r"$P(2I)$", 77, 178, "34--37--6", r"Acyclic", r"$2I$ ($120$)", r"$1$", r"Fig.~\ref{fig:acyclic-complexes}"),
        (r"Seifert sphere", 80, 255, "10--30--30--10", r"Asph.\ 3-mfd", r"Seifert", r"$0$", r"Fig.~\ref{fig:seifert-bundle}"),
        (r"Acyclic non-asph.", 84, 231, "25--37--11--8--3", r"Acyclic, $\pi_2\neq 0$", r"$G$ (Higman)", r"$1$", r"Fig.~\ref{fig:klein23-acyclic84}"),
        (r"$X_{93}$ (open)", 93, 213, "42--45--6", r"Acyclic", r"Open", r"$1$", r"Fig.~\ref{fig:open-22851dff}"),
        (r"Higman $K$", 97, 216, "40--45--12", r"Acyclic", r"$G$ (Higman)", r"$1$", r"Fig.~\ref{fig:acyclic-complexes}"),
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


def build_all() -> dict[str, str]:
    out: dict[str, str] = {}
    out["meta.tex"] = build_meta_tex()
    out["properties_table.tex"] = build_properties_table()
    out["operator_table.tex"] = build_operator_table()
    out["summary_tables.tex"] = build_summary_tables()
    out["base_spaces_table.tex"] = build_base_spaces_table()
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
