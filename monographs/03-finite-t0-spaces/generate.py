"""Deterministic generator for data-backed LaTeX tables, TikZ diagrams, and
bibliography of Topology by Example 3: Finite T0 Spaces.

Reads canonical metadata from monograph.yaml, Lean witness statistics from
lean/TopologyByExample/Slices/FiniteT0/Witnesses/, and generates pure-ASCII
LaTeX tables and bundled Hasse diagrams under generated/.
"""
from __future__ import annotations

import argparse
import datetime as dt
import re
import sys
from collections import Counter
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
    """Table of the 32 study properties (23 projected + 9 homotopy/homology)."""
    rows_23 = [
        (1, "Discrete", r"\texttt{discrete}", "Every singleton is open (antichain)"),
        (2, "Indiscrete", r"\texttt{indiscrete}", "Only $\\emptyset$ and $X$ are open ($|X|\\le 1$)"),
        (3, "Empty", r"\texttt{empty}", "$|X| = 0$"),
        (4, "Singleton", r"\texttt{sizeOne}", "$|X| = 1$"),
        (5, "Almost discrete", r"\texttt{almostDiscrete}", "Every open set is closed (here: discrete)"),
        (6, "Uniquely homogeneous", r"\texttt{uniquelyHomogeneous}", "Transitive free $\\mathrm{Aut}(P)$-action"),
        (7, "Rigid", r"\texttt{rigid}", "$|\\mathrm{Aut}(P)| = 1$"),
        (8, "Abelian homeo.\\ group", r"\texttt{abelianHomeomorphismGroup}", "$\\mathrm{Aut}(P)$ is abelian"),
        (9, "Normal", r"\texttt{normal}", "Unique minimal element below every $x$"),
        (10, "Completely normal", r"\texttt{completelyNormal}", "Every subspace is normal (down-sets are chains)"),
        (11, "Semiregular", r"\texttt{semiregular}", "Regular open sets form a basis"),
        (12, "Extremally disconnected", r"\texttt{extremallyDisconnected}", "Unique maximal element above every $x$"),
        (13, "Covering dim.\\ $\\le 1$", r"\texttt{dimAtMostOne}", "Minimal-element cover criterion"),
        (14, "Connected", r"\texttt{connected}", "Connected comparability graph"),
        (15, "Hereditarily connected", r"\texttt{hereditarilyConnected}", "Total order (chain)"),
        (16, "Hyperconnected", r"\texttt{hyperconnected}", "Unique maximum (top element $\\top$)"),
        (17, "Ultraconnected", r"\texttt{ultraconnected}", "Unique minimum (bottom element $\\bot$)"),
        (18, "Biconnected", r"\texttt{biconnected}", "Connected, no two disjoint non-trivial conn.\\ subspaces"),
        (19, "Dispersion point", r"\texttt{hasDispersionPoint}", "Point whose removal leaves a totally disconnected space"),
        (20, "Fixed-point property", r"\texttt{fixedPointProperty}", "Every order-preserving $f\\colon P\\to P$ has a fixed point"),
        (21, "Homeo.\\ FPP", r"\texttt{homeomorphismFixedPointProperty}", "Every $h\\in\\mathrm{Aut}(P)$ has a fixed point"),
        (22, "$H$-space", r"\texttt{hSpace}", "Some component has a 1-point Stong core"),
        (23, "Euler char.\\ zero", r"\texttt{eulerCharacteristicZero}", "$\\chi(X) = \\sum_{k\\ge 0}(-1)^k c_k(P) = 0$"),
    ]
    rows_9 = [
        (24, "Simply connected", r"\texttt{simplyConnected}", "Nonempty, path-connected, $\\pi_1(X) = 1$"),
        (25, "Aspherical", r"\texttt{aspherical}", "$\\pi_n(X, x) = 0$ for all $n\\ge 2$ and $x\\in X$"),
        (26, "Abelian $\\pi_1$", r"\texttt{abelianFundamentalGroup}", "$\\pi_1(X, x)$ is abelian for every $x\\in X$"),
        (27, "Finite $\\pi_1$", r"\texttt{finiteFundamentalGroup}", "$\\pi_1(X, x)$ is finite for every $x\\in X$"),
        (28, "Torsion-free $\\pi_1$", r"\texttt{torsionFreeFundamentalGroup}", "$\\pi_1(X, x)$ is torsion-free for every $x\\in X$"),
        (29, "Acyclic", r"\texttt{acyclic}", "Nonempty, path-connected, $\\tilde{H}_*(X;\\Z) = 0$"),
        (30, "Rationally acyclic", r"\texttt{rationallyAcyclic}", "Nonempty, path-connected, $\\tilde{H}_*(X;\\Q) = 0$"),
        (31, "Torsion-free homology", r"\texttt{torsionFreeHomology}", "$H_n(X;\\Z)$ is torsion-free for all $n\\ge 0$"),
        (32, "Trivial $H_1$", r"\texttt{trivialFirstHomology}", "$H_1(X;\\Z) = 0$"),
    ]
    lines = [
        r"\begin{longtable}{rlll}",
        r"\caption{The thirty-two properties of the finite $T_0$ classification (\texttt{Slices/FiniteT0/Profile.lean}).}\label{tab:properties-32}\\",
        r"\toprule",
        r"\# & Property & Lean Coordinate & Order / Topological Meaning \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"\# & Property & Lean Coordinate & Order / Topological Meaning \\",
        r"\midrule",
        r"\endhead",
        r"\midrule",
        r"\multicolumn{4}{r}{\footnotesize\itshape Continued on next page}\\",
        r"\bottomrule",
        r"\endfoot",
        r"\bottomrule",
        r"\endlastfoot",
        r"\multicolumn{4}{l}{\textbf{Part I: The 23 Projected Properties (Exact 230-Row Lean Classification)}} \\",
        r"\midrule",
    ]
    for idx, name, lean_id, desc in rows_23:
        lines.append(f"{idx} & {name} & {lean_id} & {desc} \\\\")
    lines.extend([
        r"\midrule",
        r"\multicolumn{4}{l}{\textbf{Part II: The 9 Homotopy and Homology Properties (Full 32-Property Study)}} \\",
        r"\midrule",
    ])
    for idx, name, lean_id, desc in rows_9:
        lines.append(f"{idx} & {name} & {lean_id} & {desc} \\\\")
    lines.append(r"\end{longtable}")
    return "\n".join(lines) + "\n"


def build_summary_tables() -> str:
    """Data-backed tables for the 230-row and 2,260-row Lean witness censuses and bound ladder."""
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

    # Live 2,260-row Lean-certified catalogue sizes from tools/gen_finite_t0_catalogue.py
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
        r"\caption{Size distribution of the 230 Lean-certified projected witnesses (\texttt{Slices/FiniteT0/Witnesses/}).}\label{tab:witness-230-sizes}",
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
        r"\caption{Size distribution of all 2,260 Lean-certified 32-property witnesses (\texttt{Wip/FiniteT0Catalogue.lean}, \texttt{Compact.ncard\_realisedRows = 2260}).}\label{tab:witness-2260-sizes}",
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
        r"\caption{Reduction ladder for the 32-property finite $T_0$ upper bound (\texttt{FullUpperBound.ncard\_realisedRows\_le}).}\label{tab:bound-ladder-32}",
        r"\begin{tabular}{lr}",
        r"\toprule",
        r"Proved Theory Layer Added & Remaining Allowed Profiles \\",
        r"\midrule",
        r"Lean export of 23-property clauses + 17 typed rules & 19,051 \\",
        r"+ Canonical content implications (wrapped for finite $T_0$) & 4,620 \\",
        r"+ Elementary finite order and component rules & 3,146 \\",
        r"+ Aspherical abelian torus Euler rule & 3,082 \\",
        r"+ Hatcher Prop.~2.45 (aspherical $\Rightarrow$ torsion-free $\pi_1$) & 2,428 \\",
        r"+ Prop.~2.45 corollaries (torsion-free homology, $\chi\neq 0$, acyclicity) & 2,332 \\",
        r"+ Hurewicz--Whitehead rule (simply connected $\land$ acyclic $\Rightarrow$ aspherical) & 2,320 \\",
        r"+ Conjecture C1 ($\dim\le 1 \land \mathrm{FPP} \Rightarrow$ simply connected) & \textbf{2,260} \\",
        r"\bottomrule",
        r"\end{tabular}",
        r"\end{table}",
    ])
    return "\n".join(lines) + "\n"


def build_base_spaces_table() -> str:
    """Summary inventory of the principal base spaces illustrated in Monograph 3."""
    rows = [
        (r"$C_4$", 4, 4, "2--2", r"$S^1$", r"$\Z$", "Lean", r"Fig.~\ref{fig:elementary-zoo}"),
        (r"$\Sigma C_4$", 6, 8, "2--2--2", r"$S^2$", r"$1$", "Lean", r"Fig.~\ref{fig:elementary-zoo}"),
        (r"$\Sigma^2 C_4$", 8, 12, "2--2--2--2", r"$S^3$", r"$1$", "Lean", r"Fig.~\ref{fig:elementary-zoo}"),
        (r"$C_{11}$ (FPP circle)", 11, 17, "4--4--3", r"$S^1$ (FPP)", r"$\Z$", "Lean", r"Fig.~\ref{fig:small-models}"),
        (r"Minimal $\R P^2$", 13, 24, "4--6--3", r"$\R P^2$", r"$\Z/2$", "Lean", r"Fig.~\ref{fig:small-models}"),
        (r"Circle model", 14, 26, "4--6--4", r"$S^1$ (FPP)", r"$\Z$", "Lean", r"Fig.~\ref{fig:small-models}"),
        (r"\texttt{z3-sweep-242}", 14, 14, "5--7--2", r"$S^1\sqcup S^1$", r"$\Z,\Z$", "Lean", r"Fig.~\ref{fig:small-models}"),
        (r"Rooted tree", 14, 18, "1--6--7", r"$\{*\}$", r"$1$", "Lean", r"Fig.~\ref{fig:rigid-surfaces}"),
        (r"Torus $C_4\times C_4$", 16, 32, "4--8--4", r"$T^2$", r"$\Z^2$", "Lean", r"Fig.~\ref{fig:rigid-surfaces}"),
        (r"Bicycle", 17, 18, "9--8", r"$S^1\vee S^1$", r"$F_2$", "Lean", r"Fig.~\ref{fig:rigid-surfaces}"),
        (r"$M(\Z/3,1)$", 17, 34, "6--8--3", r"$M(\Z/3,1)$", r"$\Z/3$", "Lean", r"Sec.~\ref{sec:atlas-surfaces}"),
        (r"FPP Klein bottle", 23, 46, "5--11--7", r"$K^2$ (FPP)", r"$\Z\rtimes\Z$", "Lean", r"Fig.~\ref{fig:klein23-acyclic84}"),
        (r"Klein bottle (pres.)", 24, 48, "8--11--5", r"$K^2$", r"$\Z\rtimes\Z$", "Lean", r"Fig.~\ref{fig:rigid-surfaces}"),
        (r"$\R P^2$ face poset", 31, 60, "6--15--10", r"$\R P^2$", r"$\Z/2$", "Lean (\texttt{core00})", r"Fig.~\ref{fig:rp2-moore}"),
        (r"\texttt{z3-trial-dim-1}", 33, 72, "2--6--15--10", r"$M(\Z/2,2)$", r"$1$", "Lean (\texttt{core02})", r"Fig.~\ref{fig:rp2-moore}"),
        (r"$S_{3b}$", 37, 80, "14--17--6", r"Pres.\ $S_3$", r"$S_3$", "Lean", r"Fig.~\ref{fig:s3b-genus2}"),
        (r"Genus-2 surface", 46, 96, "16--21--9", r"$\Sigma_2$", r"$\pi_1(\Sigma_2)$", "Lean", r"Fig.~\ref{fig:s3b-genus2}"),
        (r"Torus bundle", 70, 213, "9--27--26--8", r"Asph.\ bdl", r"Nonab.\ tf", "Lean", r"Fig.~\ref{fig:seifert-bundle}"),
        (r"$P(2I)$", 77, 178, "34--37--6", r"Acyclic", r"$2I$ ($120$)", "Lean", r"Fig.~\ref{fig:acyclic-complexes}"),
        (r"Seifert sphere", 80, 255, "10--30--30--10", r"Asph.\ 3-mfd", r"Seifert", "Lean", r"Fig.~\ref{fig:seifert-bundle}"),
        (r"Acyclic non-asph.", 84, 231, "25--37--11--8--3", r"Acyclic, $\pi_2\neq 0$", r"$G$ (Higman)", "Lean", r"Fig.~\ref{fig:klein23-acyclic84}"),
        (r"\texttt{22851dff}", 93, 213, "42--45--6", r"Acyclic", r"Open", "Lean (partial)", r"Fig.~\ref{fig:open-22851dff}"),
        (r"Higman $K$ / block", 97, 216, "40--45--12", r"Acyclic asph.", r"$G$ (Higman)", "Lean (161-pt)", r"Fig.~\ref{fig:acyclic-complexes}"),
    ]
    lines = [
        r"\begin{longtable}{lrrlllll}",
        r"\caption{Principal base finite $T_0$ spaces of Monograph~3, with cardinality, cover count, height-layer profile, weak homotopy type, fundamental group, verification status, and diagram reference.}\label{tab:base-spaces}\\",
        r"\toprule",
        r"Base Space & $|X|$ & Covers & Layers & Type & $\pi_1$ & Status & Figure \\",
        r"\midrule",
        r"\endfirsthead",
        r"\toprule",
        r"Base Space & $|X|$ & Covers & Layers & Type & $\pi_1$ & Status & Figure \\",
        r"\midrule",
        r"\endhead",
        r"\bottomrule",
        r"\endlastfoot",
    ]
    for name, n, cov, layers, htype, pi1, status, fig in rows:
        lines.append(f"{name} & {n} & {cov} & {layers} & {htype} & {pi1} & {status} & {fig} \\\\")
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
