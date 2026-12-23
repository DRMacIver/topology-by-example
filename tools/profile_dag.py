"""CLI for profile reachability DAG, SCC condensation, and #SAT bounds analysis.

Examples:
    uv run --python 3.13 --with pyganak python tools/profile_dag.py slice compact-hausdorff
    uv run --python 3.13 --with pyganak python tools/profile_dag.py all-slices
    uv run --python 3.13 --with pyganak python tools/profile_dag.py region --props main --assume metrizable
    uv run --python 3.13 --with pyganak python tools/profile_dag.py global
"""
from __future__ import annotations

import argparse
import json
import math
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "src"))

from topology_by_example.content import load_content
from topology_by_example.profile_dag import (
    ObstructionInfo,
    OperatorEngine,
    ProfileDAGReport,
    analyze_obstructions,
    assess_global_bounds,
    build_profile_dag,
    decode_profile,
    discover_symbolic_reductions,
    extract_theory_cnf,
    has_pyganak,
    precompute_space_rows,
    profile_family_counts,
)


def _format_profile_short(bits: int, props: tuple[str, ...], limit: int = 8) -> str:
    trues = [p for i, p in enumerate(props) if (bits >> i) & 1]
    if len(trues) <= limit:
        return "{" + ", ".join(trues) + "}"
    return "{" + ", ".join(trues[:limit]) + f", ... (+{len(trues) - limit})}}"


def _print_dag_report(rep: ProfileDAGReport, *, verbose: bool = False) -> None:
    trunc = " [TRUNCATED]" if rep.truncated else ""
    print(f"\n=== {rep.label} ({len(rep.target_props)} props, ambient={list(rep.ambient)}){trunc} ===")
    print(
        f"  Upper bounds: U_ZFC = {rep.u_zfc:,} ({rep.log2_u_zfc():.3f} bits), "
        f"U_cons = {rep.u_cons:,} ({rep.log2_u_cons():.3f} bits)"
    )
    print(
        f"  Lower bounds: L_named = {rep.witnessed_zfc_named:,}, "
        f"L_closure = {rep.witnessed_zfc_closure:,} ({rep.log2_l_zfc():.3f} bits), "
        f"L_cons_extra = {rep.witnessed_cons_extra:,}"
    )
    print(
        f"  Conditional:  two-sided independent = {rep.independent_two_sided:,}, "
        f"excluded-cons-only = {rep.excluded_cons_only:,}"
    )
    print(
        f"  Unresolved (ZFC): {rep.unresolved_count:,} rows -> "
        f"{rep.scc_count:,} SCCs (collapsed {rep.scc_collapsed_rows:,} rows across "
        f"{len(rep.nontrivial_sccs)} nontrivial SCCs, max size {max((len(c) for c in rep.sccs), default=0)})"
    )
    print(
        f"  DAG edges: {rep.edge_count:,} directed edges | "
        f"sources = {len(rep.sources):,}, sinks = {len(rep.sinks):,} | "
        f"by op: {rep.edge_by_operator}"
    )
    if rep.effective_independent_rows is not None:
        saved_edges = rep.scc_count - rep.effective_independent_rows
        print(
            f"  Meta-#SAT ({rep.meta_backend}): effective independent rows = "
            f"{rep.effective_independent_rows:.3f} (vs {rep.unresolved_count} raw / "
            f"{rep.scc_count} SCCs; 1-way DAG edges save {saved_edges:.3f} effective rows)"
        )
    if rep.sccs:
        top_src = sorted(
            rep.sources,
            key=lambda q: (-rep.cone_row_count(rep.up_cones[q]), -len(rep.sccs[q]), q),
        )[:5]
        top_snk = sorted(
            rep.sinks,
            key=lambda q: (-rep.cone_row_count(rep.down_cones[q]), -len(rep.sccs[q]), q),
        )[:5]
        print(
            "  Top sources (up-cone rows): "
            + ", ".join(f"SCC#{q}(sz={len(rep.sccs[q])}, up={rep.cone_row_count(rep.up_cones[q])})" for q in top_src)
        )
        print(
            "  Top sinks (down-cone rows): "
            + ", ".join(f"SCC#{q}(sz={len(rep.sccs[q])}, down={rep.cone_row_count(rep.down_cones[q])})" for q in top_snk)
        )
        if verbose and rep.nontrivial_sccs:
            print("  Nontrivial SCCs (up to 5):")
            for comp in rep.nontrivial_sccs[:5]:
                sample = _format_profile_short(rep.unresolved_zfc_rows[comp[0]], rep.target_props)
                print(f"    size {len(comp)}: rep={sample}")
    print(f"  Elapsed: {rep.elapsed_seconds:.2f}s")


def _print_obstructions(label: str, sinks: list[ObstructionInfo], sources: list[ObstructionInfo]) -> None:
    print(f"\n=== OBSTRUCTIONS & GENERATORS: {label} ===")
    print(f"  Top sinks (refuting kills entire down-cone):")
    for o in sinks:
        inv_fmt = [p if v else f"~{p}" for p, v in o.cone_invariant_literals]
        print(
            f"    Sink #{o.rank}: SCC#{o.scc_id} (size={o.scc_size}, down-cone={o.cone_rows} rows / "
            f"{o.cone_sccs} SCCs, in-deg={o.in_degree})"
        )
        print(f"      TRUE  ({len(o.representative_true)}): {', '.join(o.representative_true)}")
        print(f"      FALSE ({len(o.representative_false)}): {', '.join(o.representative_false)}")
        print(f"      Cone-invariant ({len(inv_fmt)}): {', '.join(inv_fmt[:14])}"
              + (f" ... (+{len(inv_fmt) - 14})" if len(inv_fmt) > 14 else ""))
        if o.minimal_excluding_tuples:
            tup_strs = [
                "(" + " & ".join(p if v else f"~{p}" for p, v in tup) + ")"
                for tup in o.minimal_excluding_tuples
            ]
            print(f"      Minimal witness-excluding tuples: {', '.join(tup_strs)}")
    print(f"  Top sources (constructing builds entire up-cone):")
    for o in sources:
        print(
            f"    Source #{o.rank}: SCC#{o.scc_id} (size={o.scc_size}, up-cone={o.cone_rows} rows / "
            f"{o.cone_sccs} SCCs, out-deg={o.out_degree})"
        )
        print(f"      TRUE  ({len(o.representative_true)}): {', '.join(o.representative_true)}")


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description="Profile DAG, SCC condensation, and #SAT bounds analysis.")
    parser.add_argument("--json", action="store_true", help="Output JSON summary instead of human-readable text.")
    sub = parser.add_subparsers(dest="cmd", required=True)

    p_slice = sub.add_parser("slice", help="Analyze one named slice from content/slices/.")
    p_slice.add_argument("slice_id")
    p_slice.add_argument("--max-rows", type=int, default=10_000)
    p_slice.add_argument("--backbone", action="store_true", help="Use full SAT backbone checks (slower, stronger).")
    p_slice.add_argument("--verbose", action="store_true")

    p_all = sub.add_parser("all-slices", help="Analyze all slices in content/slices/.")
    p_all.add_argument("--max-rows", type=int, default=10_000)
    p_all.add_argument("--verbose", action="store_true")

    p_reg = sub.add_parser("region", help="Analyze a custom property set and ambient assumptions.")
    p_reg.add_argument("--props", default="main", help="'main', 'all' (both without uncounted properties), or comma-separated property IDs.")
    p_reg.add_argument("--assume", default="", help="Comma-separated ambient literals (prefix ~ for false).")
    p_reg.add_argument("--max-rows", type=int, default=10_000)
    p_reg.add_argument("--backbone", action="store_true")
    p_reg.add_argument("--verbose", action="store_true")

    p_glob = sub.add_parser("global", help="Compute global #SAT bounds, symbolic SCC reductions, and closure.")
    p_glob.add_argument("--closure", action="store_true", help="Run fast multi-operator closure on main-68.")
    p_glob.add_argument("--closure-cap", type=int, default=500_000)

    p_families = sub.add_parser("families", help="Count distinct profiles from certified union families.")
    p_families.add_argument("--verbose", action="store_true", help="List every input and its proof.")

    p_obs = sub.add_parser("obstructions", help="Inspect top obstruction sinks and generator sources.")
    p_obs.add_argument("--slice", dest="slice_id", default="", help="Named slice ID from content/slices/.")
    p_obs.add_argument("--props", default="main", help="'main', 'all' (both without uncounted properties), or comma-separated props (if no --slice).")
    p_obs.add_argument("--assume", default="", help="Comma-separated ambient literals (if no --slice).")
    p_obs.add_argument("--top", type=int, default=5)
    p_obs.add_argument("--max-rows", type=int, default=10_000)

    p_red = sub.add_parser("reductions", help="Discover SAT-verified symbolic Kolmogorov/blow-up reductions.")
    p_red.add_argument("--slice", dest="slice_id", default="", help="Named slice ID from content/slices/.")
    p_red.add_argument("--props", default="main", help="'main', 'all' (both without uncounted properties), or comma-separated props (if no --slice).")
    p_red.add_argument("--assume", default="", help="Comma-separated ambient literals (if no --slice).")

    args = parser.parse_args(argv)
    c = load_content(study_manifests=args.cmd != "families")
    if c.problems:
        parser.error("\n".join(c.problems))
    if args.cmd == "families":
        counts = profile_family_counts(c, tuple(c.counted_properties))
        report = {}
        for fid, family in c.profile_families.items():
            profiles = [
                {"lean": g.lean, "axiom": g.axiom,
                 "changes": [family.initial[i - 1][0] for i in g.changes]}
                for g in family.generators
            ]
            report[fid] = {"counts": counts[fid], "generators": len(profiles)}
            if args.verbose:
                report[fid]["initial"] = dict(family.initial)
                report[fid]["inputs"] = profiles
            if not args.json:
                print(f"{fid} ({len(profiles)} generators)")
                for assumption, n in counts[fid].items():
                    print(f"  {assumption}  {n:,}")
                if args.verbose:
                    print("  Initial signs  " + ", ".join(("" if v else "~") + k for k, v in family.initial))
                    for p in profiles:
                        print(f"  {p['axiom'] or 'zfc'}  {p['lean']}  {', '.join(p['changes'])}")
        if args.json:
            print(json.dumps(report, indent=2))
        return 0
    theory = extract_theory_cnf(c)

    if not args.json:
        print(f"Backend: {'pyganak' if has_pyganak() else 'modelcount (fallback)'} | "
              f"{len(c.properties)} properties, {len(c.spaces)} spaces, {len(theory.zfc_clauses)} ZFC clauses")

    with OperatorEngine(c, theory) as engine:
        if args.cmd == "slice":
            if args.slice_id not in c.slices:
                print(f"Unknown slice: {args.slice_id}. Available: {sorted(c.slices)}", file=sys.stderr)
                return 2
            s = c.slices[args.slice_id]
            rep = build_profile_dag(
                c, s.properties, s.ambient,
                label=f"slice:{args.slice_id}",
                theory=theory, engine=engine,
                max_rows=args.max_rows,
                full_sat_backbone=args.backbone,
            )
            if args.json:
                print(json.dumps(rep.to_summary_dict(), indent=2))
            else:
                _print_dag_report(rep, verbose=args.verbose)
            return 0

        if args.cmd == "all-slices":
            summaries = []
            srows = precompute_space_rows(c)
            for sid in sorted(c.slices):
                s = c.slices[sid]
                rep = build_profile_dag(
                    c, s.properties, s.ambient,
                    label=f"slice:{sid}",
                    theory=theory, engine=engine, space_rows=srows,
                    max_rows=args.max_rows,
                )
                summaries.append(rep.to_summary_dict())
                if not args.json:
                    _print_dag_report(rep, verbose=args.verbose)
            if args.json:
                print(json.dumps(summaries, indent=2))
            return 0

        if args.cmd == "region":
            if args.props == "main":
                t_props = sorted(pid for pid, p in c.counted_properties.items() if p.main)
            elif args.props == "all":
                t_props = sorted(c.counted_properties)
            else:
                t_props = [x.strip() for x in args.props.split(",") if x.strip()]
            amb = [x.strip() for x in args.assume.split(",") if x.strip()]
            rep = build_profile_dag(
                c, t_props, amb,
                label=f"region:{args.props}[{','.join(amb)}]",
                theory=theory, engine=engine,
                max_rows=args.max_rows,
                full_sat_backbone=args.backbone,
            )
            if args.json:
                print(json.dumps(rep.to_summary_dict(), indent=2))
            else:
                _print_dag_report(rep, verbose=args.verbose)
            return 0

        if args.cmd == "global":
            main_props = sorted(pid for pid, p in c.properties.items() if p.main and p.counted)
            all_props = sorted(c.counted_properties)
            srows = precompute_space_rows(c)
            g68 = assess_global_bounds(
                c, main_props, scope=f"main-{len(main_props)}", theory=theory, engine=engine, space_rows=srows,
                run_symbolic_reductions=True,
                run_unary_and_sum_closure=args.closure,
                run_profile_families=args.closure,
                closure_cap=args.closure_cap,
            )
            g305 = assess_global_bounds(
                c, all_props, scope="all-305", theory=theory, engine=engine, space_rows=srows,
                run_symbolic_reductions=True,
                run_unary_and_sum_closure=False,
                run_profile_families=args.closure,
            )
            out = {"main_68": g68.to_summary_dict(), "all_305": g305.to_summary_dict()}
            if args.json:
                print(json.dumps(out, indent=2))
            else:
                for key, g in [("main-68", g68), ("all-305", g305)]:
                    d = g.to_summary_dict()
                    print(f"\n=== GLOBAL: {key} ({g.n_props} props, backend={g.backend}) ===")
                    print(f"  U_ZFC          = {g.u_zfc:,} ({d['log2_u_zfc']} bits)")
                    if g.u_zfc_reduced is not None:
                        saved = g.u_zfc - g.u_zfc_reduced
                        pct = 100.0 * saved / g.u_zfc if g.u_zfc else 0.0
                        print(
                            f"  U_ZFC_reduced  = {g.u_zfc_reduced:,} ({d['log2_u_zfc_reduced']} bits; "
                            f"symbolic reductions collapse {saved:,} rows / {pct:.2f}%)"
                        )
                    for red in g.symbolic_reductions:
                        g_str = " & ".join(p if v else f"~{p}" for p, v in red.guard)
                        kind_str = "exact 1-1 SCC" if red.profile_deterministic_forward else "disjunctive det."
                        print(
                            f"    reduction [{red.canonical_op} <-> {red.inverse_op}] ({kind_str}): "
                            f"{g_str} -> {red.collapsed_rows_zfc:,} rows"
                        )
                    print(f"  U_cons         = {g.u_cons:,} ({d['log2_u_cons']} bits)")
                    print(f"  Named L (complete ZFC / distinct partial ZFC): {g.l_named_complete_zfc:,} / {g.l_named_distinct_zfc:,}")
                    if g.l_closure_zfc is not None:
                        print(f"  Closure L (ZFC): {g.l_closure_zfc:,} ({d['log2_best_l_zfc']} bits) {d['l_closure_details']}")
                    for fid, counts in g.family_counts.items():
                        print(f"  {fid}  {counts}")
                    print(
                        f"  Remaining gap (ZFC, vs best L): {d['remaining_bits_zfc']} bits raw | "
                        f"{d['remaining_bits_zfc_reduced']} bits reduced"
                    )
                    print("  Separation strata (ZFC):")
                    for sname, sdata in d["strata_zfc"].items():
                        print(f"    {sname:12s}: {sdata['count']:26,} ({sdata['pct']:5.1f}%, {sdata['log2']} bits)")
            return 0

        if args.cmd == "obstructions":
            if args.slice_id:
                if args.slice_id not in c.slices:
                    print(f"Unknown slice: {args.slice_id}", file=sys.stderr)
                    return 2
                s = c.slices[args.slice_id]
                t_props, amb, lbl = s.properties, s.ambient, f"slice:{args.slice_id}"
            else:
                if args.props == "main":
                    t_props = sorted(pid for pid, p in c.counted_properties.items() if p.main)
                elif args.props == "all":
                    t_props = sorted(c.counted_properties)
                else:
                    t_props = [x.strip() for x in args.props.split(",") if x.strip()]
                amb = [x.strip() for x in args.assume.split(",") if x.strip()]
                lbl = f"region:{args.props}[{','.join(amb)}]"
            rep = build_profile_dag(
                c, t_props, amb, label=lbl, theory=theory, engine=engine, max_rows=args.max_rows
            )
            sinks, sources = analyze_obstructions(rep, c=c, top_k=args.top)
            if args.json:
                print(json.dumps({
                    "summary": rep.to_summary_dict(),
                    "top_sinks": [o.to_dict() for o in sinks],
                    "top_sources": [o.to_dict() for o in sources],
                }, indent=2))
            else:
                _print_dag_report(rep)
                _print_obstructions(lbl, sinks, sources)
            return 0

        if args.cmd == "reductions":
            if args.slice_id:
                if args.slice_id not in c.slices:
                    print(f"Unknown slice: {args.slice_id}", file=sys.stderr)
                    return 2
                s = c.slices[args.slice_id]
                t_props, amb, lbl = s.properties, s.ambient, f"slice:{args.slice_id}"
            else:
                if args.props == "main":
                    t_props = sorted(pid for pid, p in c.counted_properties.items() if p.main)
                elif args.props == "all":
                    t_props = sorted(c.counted_properties)
                else:
                    t_props = [x.strip() for x in args.props.split(",") if x.strip()]
                amb = [x.strip() for x in args.assume.split(",") if x.strip()]
                lbl = f"region:{args.props}[{','.join(amb)}]"
            proj = None if len(t_props) == theory.nvars else t_props
            u_raw, backend = theory.count_zfc(proj, ambient=amb)
            reds = discover_symbolic_reductions(engine, t_props, ambient=amb, count_collapsed=True)
            blocks = [r.blocking_clause for r in reds]
            u_red, _ = theory.count_zfc(proj, ambient=amb, extra_clauses=blocks) if blocks else (u_raw, backend)
            if args.json:
                print(json.dumps({
                    "label": lbl,
                    "u_zfc": u_raw,
                    "u_zfc_reduced": u_red,
                    "saved_rows": u_raw - u_red,
                    "reductions": [r.to_dict() for r in reds],
                }, indent=2))
            else:
                saved = u_raw - u_red
                pct = 100.0 * saved / u_raw if u_raw else 0.0
                print(f"\n=== SYMBOLIC REDUCTIONS: {lbl} ({len(t_props)} props) ===")
                print(f"  U_ZFC = {u_raw:,} -> U_ZFC_reduced = {u_red:,} (collapsed {saved:,} rows / {pct:.2f}%)")
                for red in reds:
                    g_str = " & ".join(p if v else f"~{p}" for p, v in red.guard)
                    kind_str = "exact 1-1 SCC" if red.profile_deterministic_forward else "disjunctive det."
                    print(f"    [{red.canonical_op} <-> {red.inverse_op}] ({kind_str}): {g_str} -> {red.collapsed_rows_zfc:,} rows")
            return 0

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
