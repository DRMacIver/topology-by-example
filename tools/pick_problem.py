#!/usr/bin/env python3
"""Pick one or more open problems from the Topology by Example catalogue.

Supports filtering by tier, difficulty, domain, logical type, provenance, reference source,
Lean module, score range, search substring, and status, plus weighted biasing
modes (uniform, flagship, accessible, frontier, zfc, short) and copy-pasteable
agent prompt output.

Examples:
    uv run tools/pick_problem.py
    uv run tools/pick_problem.py --bias flagship --tier S,A
    uv run tools/pick_problem.py --bias accessible --type zfc --format prompt
    uv run tools/pick_problem.py --domain compacta-homogeneity --bias short -n 3
    uv run tools/pick_problem.py --id TBE-OP-0001 --format prompt
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

from topology_by_example import REPO_ROOT
from topology_by_example.open_problems import (
    DEFAULT_CATALOGUE_PATH,
    DEFAULT_SOLUTIONS_PATH,
    OpenProblemEntry,
    OpenProblemsCatalogue,
    describe_history_and_significance,
    extract_lean_declaration_source,
    filter_problems,
    format_agent_prompt,
    load_open_problems_catalogue,
    model_question_sentence,
    sample_problems,
)


def _split_multi(values: list[str] | None) -> list[str] | None:
    if not values:
        return None
    out: list[str] = []
    for v in values:
        for part in v.split(","):
            part = part.strip()
            if part:
                out.append(part)
    return out or None


def build_parser() -> argparse.ArgumentParser:
    p = argparse.ArgumentParser(
        description="Pick a random open problem from the Topology by Example catalogue.",
        formatter_class=argparse.RawDescriptionHelpFormatter,
    )
    p.add_argument("--catalogue", type=Path, default=DEFAULT_CATALOGUE_PATH, help="Path to catalogue.json")
    p.add_argument(
        "--solutions",
        type=Path,
        default=DEFAULT_SOLUTIONS_PATH,
        help="Path to the solutions directory (data/open-problems/solutions)",
    )
    p.add_argument("--id", dest="problem_id", help="Inspect a specific problem ID (e.g. TBE-OP-0001)")
    p.add_argument("--difficulty", action="append", help="D1 to D5 or unknown (comma-separated or repeatable)")
    p.add_argument("--tier", action="append", help="Filter by tier(s): S, A, B, C (comma-separated or repeatable)")
    p.add_argument("--domain", action="append", help="Filter by domain slug(s) (see --list-domains)")
    p.add_argument(
        "--type",
        dest="logical_type",
        action="append",
        help="Filter by logical type: zfc, conditional, consistency",
    )
    p.add_argument(
        "--provenance",
        action="append",
        help="Filter by provenance: literature, frontier-mined, classification, literature-and-frontier",
    )
    p.add_argument("--source", action="append", help="Filter by bibliographic source_id")
    p.add_argument("--module", action="append", help="Filter by Lean module name (short or qualified)")
    p.add_argument("--status", choices=("open", "solved", "half", "merged", "all"), default="open",
                   help="Filter by status (default: open, which includes half-solved problems; merged "
                        "problems count as solved)")
    p.add_argument("--min-score", type=int, help="Minimum importance score (55..99)")
    p.add_argument("--max-score", type=int, help="Maximum importance score (55..99)")
    p.add_argument("--search", help="Case-insensitive substring match across title, statement, authors, Lean name")
    p.add_argument(
        "--bias",
        choices=("uniform", "flagship", "accessible", "frontier", "zfc", "short"),
        default="uniform",
        help="Sampling bias (default: uniform)",
    )
    p.add_argument(
        "--temperature",
        type=float,
        default=1.0,
        help="Weighting sharpness (>1 flattens bias, <1 sharpens bias; default: 1.0)",
    )
    p.add_argument("-n", "--count", type=int, default=1, help="Number of distinct problems to pick (default: 1)")
    p.add_argument("--seed", type=int, help="Random seed for reproducible selection")
    p.add_argument(
        "--format",
        choices=("text", "json", "prompt"),
        default="text",
        help="Output format: text (default), json, or prompt (agent-ready task brief)",
    )
    p.add_argument(
        "--no-lean",
        action="store_true",
        help="Omit the Lean declaration snippet in text output",
    )
    p.add_argument("--list-domains", action="store_true", help="List available domain slugs and problem counts")
    p.add_argument("--stats", action="store_true", help="Print catalogue & pool summary statistics and exit")
    return p


def _format_text_entry(
    entry: OpenProblemEntry,
    cat: OpenProblemsCatalogue,
    *,
    show_lean: bool,
    repo_root: Path,
) -> str:
    cit = cat.source_citation(entry.source_id)
    hist = describe_history_and_significance(entry, cit)
    lines = [
        f"{entry.id} — {entry.title}",
        f"  Bounty {entry.points:,} points | Importance {entry.tier} | Difficulty {entry.difficulty} | "
        f"{entry.logical_type} | {entry.provenance_label} | Status: {entry.status.upper()}",
        *([f"  Assessment: {entry.difficulty_reason}"] if entry.difficulty_reason else []),
        f"  Domain: {entry.domain_label} ({entry.domain})",
        f"  Origin: {cit.formatted(entry.locator)}",
        f"  Lean:   {entry.lean_name} ({entry.lean_file}:{entry.lean_line})",
        f"  Page:   {entry.page_path}",
        "",
        f"  Statement: {entry.statement_prose}",
        f"  Context:   {hist['origin_summary']}",
    ]
    if entry.axioms_or_forcing_note:
        lines.append(f"  Axioms:    {entry.axioms_or_forcing_note}")
    if entry.is_model_question:
        lines.append(f"  Model question: {model_question_sentence(entry)}")
    if entry.follow_up_to:
        parent = cat.follow_up_parent(entry)
        parent_desc = f"{entry.follow_up_to} — {parent.title}" if parent else entry.follow_up_to
        lines.append(f"  Follow-up: follows up on {parent_desc}")
    follow_ups = cat.follow_ups(entry.id)
    if follow_ups:
        fu_str = ", ".join(f"{fu.id} ({fu.status.upper()})" for fu in follow_ups)
        lines.append(f"  Follow-ups: {fu_str}")
    if entry.status_notes:
        lines.append(f"  Notes:     {entry.status_notes}")
    for a in entry.half_awards:
        lines.append(
            f"  Half:      {a.side_label} by {a.contributor} ({a.agent_label}) on {a.date} "
            f"[{a.lean_declaration}]"
        )
    if entry.is_half_solved:
        lines.append(f"  Remaining: {entry.remaining_points:,} of {entry.rating:,} bounty points (half solved; still open)")
    if entry.is_merged:
        lines.append(f"  Merged:    equivalent to {entry.merged_into}; survivor {entry.survivor} "
                     f"({entry.survivor_state})")
    if entry.solution is not None:
        s = entry.solution
        lines.append(
            f"  Solved:    {s.resolution_label} by {s.contributor} ({s.agent_label}) on {s.date} "
            f"[{s.lean_declaration}]"
        )
    if show_lean:
        lean_src = extract_lean_declaration_source(entry, repo_root)
        lines.append("")
        lines.append("  Lean 4 declaration:")
        for ln in lean_src.splitlines():
            lines.append(f"    {ln}")
    return "\n".join(lines)


def _entry_to_json(entry: OpenProblemEntry, cat: OpenProblemsCatalogue, repo_root: Path) -> dict:
    cit = cat.source_citation(entry.source_id)
    hist = describe_history_and_significance(entry, cit)
    lean_src = extract_lean_declaration_source(entry, repo_root)
    return {
        "id": entry.id,
        "rank": entry.rank,
        "slug": entry.slug,
        "page_path": entry.page_path,
        "title": entry.title,
        "domain": entry.domain,
        "domain_label": entry.domain_label,
        "tier": entry.tier,
        "difficulty": entry.difficulty,
        "difficulty_reason": entry.assessment,
        "points": entry.points,
        "importance_score": entry.importance_score,
        "logical_type": entry.logical_type,
        "provenance": entry.provenance,
        "status": entry.status,
        "model_question": entry.model_question or None,
        "awards": [
            {"side": a.side, "resolution": a.resolution, "date": a.date, "contributor": a.contributor,
             "model": a.model, "lean_declaration": a.lean_declaration, "points": entry.award_points(a),
             **({"equivalent_to": a.equivalent_to, "negated": a.negated} if a.is_equivalence else {})}
            for a in entry.awards
        ],
        "survivor": entry.survivor or None,
        "statement_prose": entry.statement_prose,
        "standing_assumptions": list(entry.standing_assumptions),
        "origin_authors": list(entry.origin_authors),
        "source_id": entry.source_id,
        "citation": cit.formatted(entry.locator),
        "locator": entry.locator,
        "axioms_or_forcing_note": entry.axioms_or_forcing_note,
        "status_notes": entry.status_notes,
        "follow_up_to": entry.follow_up_to or None,
        "follow_ups": [fu.id for fu in cat.follow_ups(entry.id)],
        "history_and_significance": hist,
        "lean_name": entry.lean_name,
        "lean_module": entry.lean_module,
        "lean_file": entry.lean_file,
        "lean_line": entry.lean_line,
        "lean_source": lean_src,
        "solution": None
        if entry.solution is None
        else {
            "resolution": entry.solution.resolution,
            "date": entry.solution.date,
            "contributor": entry.solution.contributor,
            "github": entry.solution.github,
            "agent": entry.solution.agent,
            "model": entry.solution.model,
            "lean_declaration": entry.solution.lean_declaration,
            "forcing_declaration": entry.solution.forcing_declaration,
            "pr_url": entry.solution.pr_url,
            "notes": entry.solution.notes,
        },
    }


def main(argv: list[str] | None = None) -> int:
    parser = build_parser()
    args = parser.parse_args(argv)
    cat = load_open_problems_catalogue(args.catalogue, args.solutions, REPO_ROOT)

    if args.list_domains:
        print(f"Domains in catalogue ({cat.total} problems; {cat.open_count} open, {cat.solved_count} solved):")
        for dom, label in sorted(cat.domain_labels.items(), key=lambda kv: -len(cat.by_domain.get(kv[0], ()))):
            items = cat.by_domain.get(dom, ())
            open_n = sum(1 for x in items if not x.is_solved)
            print(f"  {dom:32s} {open_n:4d} open / {len(items):4d} total  ({label})")
        return 0

    if args.problem_id:
        pid = args.problem_id.strip().upper()
        entry = cat.by_id.get(pid) or cat.by_slug.get(args.problem_id.strip().lower())
        if entry is None:
            print(f"Error: unknown problem id {args.problem_id!r}", file=sys.stderr)
            return 2
        picked = [entry]
        pool_size = 1
    else:
        pool = filter_problems(
            cat,
            tiers=_split_multi(args.tier),
            difficulties=_split_multi(args.difficulty),
            domains=_split_multi(args.domain),
            logical_types=_split_multi(args.logical_type),
            provenances=_split_multi(args.provenance),
            sources=_split_multi(args.source),
            modules=_split_multi(args.module),
            status=args.status,
            min_score=args.min_score,
            max_score=args.max_score,
            search=args.search,
        )
        pool_size = len(pool)
        if args.stats:
            tiers = {"S": 0, "A": 0, "B": 0, "C": 0}
            for x in pool:
                tiers[x.tier] = tiers.get(x.tier, 0) + 1
            print(
                f"Matching pool: {pool_size} / {cat.total} problems "
                f"(S={tiers['S']}, A={tiers['A']}, B={tiers['B']}, C={tiers['C']}; "
                f"catalogue open={cat.open_count}, solved={cat.solved_count})"
            )
            return 0
        if not pool:
            print("Error: no problems match the given filters.", file=sys.stderr)
            return 1
        picked = sample_problems(
            pool,
            count=args.count,
            bias=args.bias,
            temperature=args.temperature,
            seed=args.seed,
            repo_root=REPO_ROOT,
        )

    if args.format == "json":
        payload = {
            "pool_size": pool_size,
            "bias": args.bias,
            "problems": [_entry_to_json(p, cat, REPO_ROOT) for p in picked],
        }
        print(json.dumps(payload, indent=2, ensure_ascii=False))
        return 0

    if args.format == "prompt":
        blocks = []
        for p in picked:
            cit = cat.source_citation(p.source_id)
            lean_src = extract_lean_declaration_source(p, REPO_ROOT)
            blocks.append(format_agent_prompt(p, cit, lean_src, follow_up_parent=cat.follow_up_parent(p)))
        print("\n---\n\n".join(blocks))
        return 0

    show_lean = not args.no_lean and len(picked) == 1
    if not args.problem_id:
        print(f"Picked {len(picked)} of {pool_size} matching problem(s) [bias={args.bias}]:\n")
    blocks = [_format_text_entry(p, cat, show_lean=show_lean, repo_root=REPO_ROOT) for p in picked]
    print("\n\n".join(blocks))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
