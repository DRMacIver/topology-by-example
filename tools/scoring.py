"""CLI for bounds snapshots, logarithmic row-resolution scoring, and obstruction bounties.

Usage:
    uv run tools/scoring.py check
    uv run tools/scoring.py leaderboard [--json]
    uv run tools/scoring.py diff --base <SNAP-ID> --head <SNAP-ID> [--date YYYY-MM-DD]
    uv run tools/scoring.py snapshot --id <ID> --label <LABEL> [--date YYYY-MM-DD] [--parts DIR] [--append]
    uv run tools/scoring.py snapshot-part (--list | --part <PART>) [--commit <SHA>] [--out-dir DIR]
    uv run tools/scoring.py suggest-bounties [--slice <SLICE>] [--top N]
"""

from __future__ import annotations

import argparse
import datetime as dt
import hashlib
import json
import os
import subprocess
import sys
from pathlib import Path

from topology_by_example.content import load_content
from topology_by_example.open_problems import load_open_problems_catalogue
from topology_by_example.profile_dag import (
    OperatorEngine,
    analyze_obstructions,
    build_profile_dag,
    extract_theory_cnf,
    precompute_space_rows,
)
from topology_by_example.scoring import (
    DEFAULT_BOUNTIES_REL,
    DEFAULT_CATALOGUE_BOUNTIES_REL,
    DEFAULT_PROPERTIES_REL,
    DEFAULT_ROW_AWARDS_REL,
    DEFAULT_SNAPSHOTS_REL,
    ORIGINAL_SNAPSHOTS_REL,
    POINTS_PER_BIT,
    award_history,
    SnapshotMeasurement,
    capture_bounds_snapshot,
    compute_unified_leaderboard,
    extract_catalogue_bounties,
    load_bounties,
    load_bounds_history,
    load_catalogue_bounties,
    load_row_awards,
    resolve_all_bounties,
    save_bounds_history,
    save_catalogue_bounties,
    score_award_interval,
    scoring_properties,
    unclaimed_bounds_steps,
    validate_bounties,
)


def _git_head_short() -> str:
    try:
        out = subprocess.check_output(["git", "rev-parse", "--short", "HEAD"], text=True).strip()
        return out
    except Exception:
        return "unknown"


def _load_cat():
    cat_path = Path("notes/open-problems-survey/catalogue.json")
    sol_path = Path("data/open-problems/solutions")
    return load_open_problems_catalogue(cat_path, sol_path) if cat_path.exists() else None


def cmd_check(args: argparse.Namespace) -> int:
    c = load_content()
    cat = _load_cat()
    errors: list[str] = []

    snaps = load_bounds_history(DEFAULT_SNAPSHOTS_REL)
    try:
        tracked, admit = scoring_properties(c, snaps)
    except ValueError as e:
        print(f"ERROR: {e}", file=sys.stderr)
        return 1
    if admit:
        print("To admit at next snapshot: " + ", ".join(admit))
    if pending := sorted(set(c.counted_properties).difference(tracked, admit)):
        print("Awaiting scoring review: " + ", ".join(pending))
    snap_ids = [s.id for s in snaps]
    if len(snap_ids) != len(set(snap_ids)):
        errors.append("Duplicate snapshot IDs in data/bounds-history/snapshots.yaml")

    standalone = load_bounties(DEFAULT_BOUNTIES_REL)
    since, cat_entries = load_catalogue_bounties(DEFAULT_CATALOGUE_BOUNTIES_REL)
    if cat is not None:
        for ce in cat_entries:
            if ce.problem_id not in cat.by_id:
                errors.append(f"catalogue bounty {ce.problem_id}: not found in catalogue.json")
    bounties = resolve_all_bounties(cat, standalone, cat_entries, bounty_since=since)
    errors.extend(validate_bounties(bounties, c))

    row_awards = load_row_awards(DEFAULT_ROW_AWARDS_REL)
    snap_id_set = set(snap_ids)
    for ra in row_awards:
        if ra.delta_bits_cooldown != 0:
            errors.append(f"row award {ra.id}: delta_bits_cooldown must be zero")
        if ra.base_snapshot and ra.base_snapshot not in snap_id_set:
            errors.append(f"row award {ra.id}: unknown base_snapshot {ra.base_snapshot!r}")
        if ra.head_snapshot and ra.head_snapshot not in snap_id_set:
            errors.append(f"row award {ra.id}: unknown head_snapshot {ra.head_snapshot!r}")

    if errors:
        for e in errors:
            print(f"ERROR: {e}", file=sys.stderr)
        return 1

    open_b = [b for b in bounties if b.status in ("open", "half_claimed")]
    print(
        f"Scoring data OK: {len(snaps)} bounds snapshot(s), "
        f"{len(bounties)} obstruction bounties ({len(standalone)} standalone + "
        f"{len(cat_entries)} catalogue-linked; {len(open_b)} open/half-claimed, "
        f"{sum(b.remaining_points for b in open_b):,} pts pool), "
        f"{len(row_awards)} row award(s)."
    )
    missing = unclaimed_bounds_steps(snaps, row_awards, load_bounds_history(ORIGINAL_SNAPSHOTS_REL))
    if missing:
        prefix = "::warning::" if os.environ.get("GITHUB_ACTIONS") else "Warning: "
        print(f"{prefix}Unclaimed bounds gains. Check who contributed before recording credit in data/row-awards/.")
        print("For mixed contributions, use tools/attribute_bounds.py with the reviewed PR list and --plan.")
        for base, head, report in missing:
            print(f"  {base} -> {head}: {report.effective_delta_bits:.6f} bits ({report.points:,} points)")
    return 0


def cmd_sync_bounties(args: argparse.Namespace) -> int:
    c = load_content()
    cat = _load_cat()
    if cat is None:
        print("ERROR: notes/open-problems-survey/catalogue.json not found", file=sys.stderr)
        return 1
    prev_since, prev_entries = load_catalogue_bounties(DEFAULT_CATALOGUE_BOUNTIES_REL)
    since = args.since or prev_since or dt.date.today().isoformat()
    entries = extract_catalogue_bounties(c, cat, include_ids=(e.problem_id for e in prev_entries))
    save_catalogue_bounties(entries, DEFAULT_CATALOGUE_BOUNTIES_REL, bounty_since=since)
    standalone = load_bounties(DEFAULT_BOUNTIES_REL)
    all_b = resolve_all_bounties(cat, standalone, entries, bounty_since=since)
    open_b = [b for b in all_b if b.status in ("open", "half_claimed")]
    print(
        f"Synced {len(entries)} catalogue-linked obstruction bounties to {DEFAULT_CATALOGUE_BOUNTIES_REL} "
        f"(bounty_since={since}; total open/half pool with {len(standalone)} standalone: "
        f"{sum(b.remaining_points for b in open_b):,} pts)."
    )
    return 0


def cmd_leaderboard(args: argparse.Namespace) -> int:
    cat = _load_cat()
    standalone = load_bounties(DEFAULT_BOUNTIES_REL)
    since, cat_entries = load_catalogue_bounties(DEFAULT_CATALOGUE_BOUNTIES_REL)
    bounties = resolve_all_bounties(cat, standalone, cat_entries, bounty_since=since)
    row_awards = load_row_awards(DEFAULT_ROW_AWARDS_REL)
    rows = compute_unified_leaderboard(cat, row_awards=row_awards, bounties=bounties)

    if args.json:
        print(
            json.dumps(
                [
                    {
                        "rank": r.rank,
                        "contributor": r.contributor,
                        "github": r.github,
                        "total_points": r.total_points,
                        "open_problem_points": r.open_problem_points,
                        "row_points": r.row_points,
                        "bounty_points": r.bounty_points,
                        "bonus_points": r.bonus_points,
                        "solved_problems": r.solved_problems,
                        "row_bits": round(r.row_bits, 4),
                        "bounties_claimed": r.bounties_claimed,
                        "latest_date": r.latest_date,
                    }
                    for r in rows
                ],
                indent=2,
            )
        )
        return 0

    print(
        f"{'Rank':<5} {'Contributor':<26} {'Total':>9} {'OpenProb':>9} "
        f"{'Rows':>8} {'Bounty':>8} {'Bonus':>7}"
    )
    print("-" * 78)
    for r in rows:
        print(
            f"#{r.rank:<4} {r.contributor:<26} {r.total_points:>9,} "
            f"{r.open_problem_points:>9,} {r.row_points:>8,} "
            f"{r.bounty_points:>8,} {r.bonus_points:>7,}"
        )
    return 0


def cmd_diff(args: argparse.Namespace) -> int:
    history = award_history(load_bounds_history(DEFAULT_SNAPSHOTS_REL),
                            load_bounds_history(ORIGINAL_SNAPSHOTS_REL), args.head)
    try:
        rep = score_award_interval(
            history, args.base, args.head, scope=args.scope, eval_date=args.date,
            points_per_bit=POINTS_PER_BIT,
        )
    except ValueError as e:
        print(f"ERROR: {e}", file=sys.stderr)
        return 1
    if args.json:
        print(json.dumps(rep.to_dict(), indent=2))
    else:
        print(f"Diff {args.base} -> {args.head} (scope={args.scope}, eval_date={rep.eval_date}, "
              f"rate={rep.points_per_bit:,} pts/bit; measured from the record low at or before the base):")
        if rep.pending:
            print("  Awaiting scoring review  : " + ", ".join(rep.pending))
        if rep.added_properties_excluded:
            print("  Admitted at zero credit  : " + ", ".join(rep.added_properties_excluded))
        print(f"  Base record (eff. bits)  : {rep.base_remaining_bits:.4f}")
        print(f"  Head remaining eff. bits : {rep.head_remaining_bits:.4f}")
        print(f"  Credited eff. bits       : {rep.effective_delta_bits:+.6f}")
        print(f"  Raw score                : {rep.points:,} pts")
    return 0


def _measured_inputs() -> str:
    """Fingerprint the content, the history and the code, which the commit does not determine
    in a working tree with changes."""
    root = Path(__file__).resolve().parent.parent
    digest = hashlib.sha256()
    paths = [root / DEFAULT_SNAPSHOTS_REL, root / DEFAULT_PROPERTIES_REL,
             root / "notes/open-problems-survey/catalogue.json", Path(__file__).resolve()]
    for directory, suffixes in (("content", {".md", ".yaml"}), ("data/open-problems/solutions", {".yaml"}),
                                ("lean/TopologyByExample/OpenProblems", {".lean"}),
                                ("src/topology_by_example", {".py", ".txt"}), ("rust", {".rs", ".toml", ".lock"})):
        paths += (p for p in (root / directory).rglob("*")
                  if p.suffix in suffixes and "target" not in p.relative_to(root).parts)
    for path in sorted(paths):
        digest.update(f"{path.relative_to(root)}\0".encode())
        digest.update(hashlib.sha256(path.read_bytes()).digest())
    return digest.hexdigest()


def _part_provenance(commit: str, history: list) -> dict:
    """What all parts of one snapshot must have in common."""
    return {"commit": commit, "previous": history[-1].id if history else None, "inputs": _measured_inputs()}


def cmd_snapshot_part(args: argparse.Namespace) -> int:
    c = load_content()
    history = load_bounds_history(DEFAULT_SNAPSHOTS_REL)
    tracked, admit = scoring_properties(c, history)
    with SnapshotMeasurement(c, previous=history[-1] if history else None,
                             tracked=tracked, admit=admit) as measured:
        if args.list:
            print(json.dumps(measured.part_names()))
            return 0
        provenance = _part_provenance(args.commit or _git_head_short(), history)
        result = measured.measure_part(args.part)
    out = Path(args.out_dir) / f"{args.part}.json"
    out.parent.mkdir(parents=True, exist_ok=True)
    record = provenance | {"part": args.part, "result": result}
    out.write_text(json.dumps(record), encoding="utf-8")
    print(f"Wrote {out}")
    return 0


def _load_parts(directory: str, commit: str, history: list) -> dict:
    expected = _part_provenance(commit, history)
    parts = {}
    for path in sorted(Path(directory).rglob("*.json")):
        record = json.loads(path.read_text(encoding="utf-8"))
        if not isinstance(record, dict) or not {"part", "result", *expected} <= record.keys():
            raise ValueError(f"{path} is not a measured part")
        for key, value in expected.items():
            if record[key] != value:
                raise ValueError(f"{path} was measured with {key} {record[key]!r}, not {value!r}")
        if record["part"] in parts:
            raise ValueError(f"part {record['part']!r} was measured twice")
        parts[record["part"]] = record["result"]
    return parts


def cmd_snapshot(args: argparse.Namespace) -> int:
    c = load_content()
    now_utc = dt.datetime.now(dt.timezone.utc)
    date_str = args.date or now_utc.date().isoformat()
    ts_str = args.timestamp or (
        now_utc.strftime("%Y-%m-%dT%H:%M:%SZ") if not args.date else f"{date_str}T00:00:00Z"
    )
    commit = args.commit or _git_head_short()
    history = load_bounds_history(DEFAULT_SNAPSHOTS_REL)
    if args.append and (args.no_all or args.no_closure):
        print("ERROR: recorded snapshots require all properties and closure", file=sys.stderr)
        return 1
    if args.append and any(s.id == args.id for s in history):
        print(f"ERROR: snapshot {args.id!r} already exists", file=sys.stderr)
        return 1
    if args.parts and (args.no_all or args.no_closure or args.no_studies or args.closure_cap != 300_000):
        print("ERROR: measured parts always cover a whole snapshot with the default cap", file=sys.stderr)
        return 1
    try:
        tracked, admit = scoring_properties(c, history)
        parts = _load_parts(args.parts, commit, history) if args.parts else None
    except ValueError as e:
        print(f"ERROR: {e}", file=sys.stderr)
        return 1
    snap = capture_bounds_snapshot(
        c,
        snapshot_id=args.id,
        date=date_str,
        timestamp=ts_str,
        commit=commit,
        label=args.label or args.id,
        include_all=not args.no_all,
        include_closure=not args.no_closure,
        include_studies=not args.no_studies,
        closure_cap=args.closure_cap,
        notes=args.notes or "",
        previous=history[-1] if history else None,
        tracked=tracked if not args.no_all else None,
        admit=admit if not args.no_all else (),
        parts=parts,
    )
    if args.append:
        history.append(snap)
        scoring_properties(c, history)
        save_bounds_history(history, DEFAULT_SNAPSHOTS_REL)
        print(f"Saved snapshot {snap.id!r} to {DEFAULT_SNAPSHOTS_REL} ({len(history)} total).")
    else:
        print(json.dumps(snap.to_dict(), indent=2))
    return 0


def cmd_suggest_bounties(args: argparse.Namespace) -> int:
    c = load_content()
    th = extract_theory_cnf(c)
    rows_cache = precompute_space_rows(c)
    slice_ids = [args.slice] if args.slice else sorted(k for k, s in c.slices.items() if not s.in_progress)
    with OperatorEngine(c, th) as eng:
        for sid in slice_ids:
            s = c.slices[sid]
            rep = build_profile_dag(
                c,
                s.properties,
                s.ambient,
                label=f"slice:{sid}",
                theory=th,
                engine=eng,
                space_rows=rows_cache,
                max_rows=8000,
            )
            if rep.unresolved_count == 0:
                continue
            sinks, _ = analyze_obstructions(rep, c=c, top_k=args.top)
            if not sinks:
                continue
            print(f"\n=== Study: {sid} ({rep.unresolved_count} unresolved / {rep.scc_count} SCCs) ===")
            for sk in sinks:
                tuples_str = [
                    " & ".join(p if v else f"~{p}" for p, v in t)
                    for t in sk.minimal_excluding_tuples[:3]
                ]
                print(
                    f"  Sink #{sk.rank}: down-cone={sk.cone_rows} rows ({sk.cone_sccs} SCCs) | "
                    f"minimal blocking tuples: {tuples_str}"
                )
    return 0


def main() -> int:
    parser = argparse.ArgumentParser(description="Bounds snapshots, logarithmic scoring, and obstruction bounties.")
    sub = parser.add_subparsers(dest="cmd", required=True)

    p_check = sub.add_parser("check", help="Validate snapshots, bounties, and row awards.")
    p_check.set_defaults(func=cmd_check)

    p_lb = sub.add_parser("leaderboard", help="Show unified contributor leaderboard.")
    p_lb.add_argument("--json", action="store_true")
    p_lb.set_defaults(func=cmd_leaderboard)

    p_diff = sub.add_parser("diff", help="Compute logarithmic score delta between two snapshots.")
    p_diff.add_argument("--base", required=True)
    p_diff.add_argument("--head", required=True)
    p_diff.add_argument("--date", default=None)
    p_diff.add_argument("--scope", choices=("all", "main"), default="all")
    p_diff.add_argument("--json", action="store_true")
    p_diff.set_defaults(func=cmd_diff)

    p_snap = sub.add_parser("snapshot", help="Capture a live bounds snapshot.")
    p_snap.add_argument("--id", required=True)
    p_snap.add_argument("--label", default=None)
    p_snap.add_argument("--date", default=None)
    p_snap.add_argument("--timestamp", default=None, help="ISO-8601 UTC timestamp (default: current UTC time).")
    p_snap.add_argument("--commit", default=None)
    p_snap.add_argument("--notes", default="")
    p_snap.add_argument("--no-all", action="store_true")
    p_snap.add_argument("--no-closure", action="store_true")
    p_snap.add_argument("--no-studies", action="store_true")
    p_snap.add_argument("--closure-cap", type=int, default=300_000)
    p_snap.add_argument("--append", action="store_true")
    p_snap.add_argument("--parts", default=None, metavar="DIR",
                        help="Combine the results of snapshot-part in DIR instead of measuring.")
    p_snap.set_defaults(func=cmd_snapshot)

    p_part = sub.add_parser("snapshot-part", help="Measure one independent part of a bounds snapshot.")
    which = p_part.add_mutually_exclusive_group(required=True)
    which.add_argument("--list", action="store_true", help="Print the names of the parts as a JSON list.")
    which.add_argument("--part")
    p_part.add_argument("--commit", default=None, help="Must match the commit later given to snapshot.")
    p_part.add_argument("--out-dir", default="work/snapshot-parts")
    p_part.set_defaults(func=cmd_snapshot_part)

    p_sug = sub.add_parser("suggest-bounties", help="Surface candidate obstruction tuples from open study sinks.")
    p_sug.add_argument("--slice", default=None)
    p_sug.add_argument("--top", type=int, default=3)
    p_sug.set_defaults(func=cmd_suggest_bounties)

    p_sync = sub.add_parser("sync-bounties", help="Extract all exact-shape open problems into catalogue-bounties.yaml.")
    p_sync.add_argument("--since", default=None, help="ISO date YYYY-MM-DD when bounty multipliers take effect.")
    p_sync.set_defaults(func=cmd_sync_bounties)

    args = parser.parse_args()
    return args.func(args)


if __name__ == "__main__":
    raise SystemExit(main())
