"""Compare catalogue evidence and study recipes against the canonical SAT theory.

Run from the repository root after building the pinned Lean library.
    uv run tools/theory_pipeline.py update --audit
    uv run tools/theory_pipeline.py prove --from dyadic,radial --want metrizable
    uv run tools/theory_pipeline.py prove --solution TBE-OP-5490 --want '~connected'
    uv run tools/theory_pipeline.py prove --recipe 'sum(real-line,real-line)' --want separable
"""
from __future__ import annotations

import argparse
from contextlib import closing
import fcntl
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'src'))

from topology_by_example.construct import parse_assignment
from topology_by_example.construction_knowledge import lean_only_content
from topology_by_example.content import evaluate, load_content
from topology_by_example.construction_queries import parse_recipe
from topology_by_example.discovery import Store, changes, inventory, join, solve, study_sources
from topology_by_example.frontier import Theory


def save(path, value):
    tmp = path.with_suffix('.tmp')
    tmp.write_text(json.dumps(value, indent=2, ensure_ascii=False) + '\n')
    tmp.replace(path)


def audit(content, rules, goals, sources, result):
    """Independent cold reference using the repository's original entailment API."""
    with closing(Theory(content)) as theory:
        for rule in rules:
            theory.solver.add_clause([-theory._lit(*l) for l in rule.forbidden])
        excluded = sorted(q for q, goal in goals.items() if not theory.consistent(goal))
        if result['excluded'] != excluded:
            raise ValueError('Incremental exclusions differ from cold search')
        for key, seed in sources.items():
            expected = sorted((p, sign) for p in content.properties for sign in (True, False)
                              if theory.entails(seed, [(p, sign)]))
            if expected != result['profiles'][key]:
                raise ValueError(f'Incremental profile differs from cold search for {key}')
        return theory.calls


def update(content, args):
    goals, sources, skipped = inventory(content)
    recipes = study_sources(content)
    sources.update(recipes)
    with closing(Store(args.output / "state.sqlite")) as store:
        previous = store.get("results") or {}
        current, models, stats = solve(content, [], goals, sources, store.get("models"))
        checks = audit(content, [], goals, sources, current) if args.audit else None
        live = {q: goals[q] for q in goals.keys() - set(current["excluded"])}
        profiles = {k: set(v) for k, v in current["profiles"].items()}
        matches, ranking = join(profiles, live, content.properties)
        report = dict(queries=len(goals), sources=len(sources), recipes=len(recipes),
                      omitted_sources=skipped, stats=stats, cold_audit_calls=checks,
                      excluded=current["excluded"], matches=matches, obligations=ranking,
                      since_last=changes(previous, current))
        save(args.output / "report.json", report)
        store.save({"models": models, "results": current}, ranking)
    print(f"{len(goals)} goals, {len(matches)} matches, {len(current['excluded'])} exclusions")


def run(args):
    content = lean_only_content(load_content())
    if content.problems:
        raise ValueError(content.problems)
    if args.cmd == "update":
        return update(content, args)
    wanted = parse_assignment(content, args.want)
    if args.assume and not args.recipe:
        raise ValueError("Assumptions require a recipe")
    if args.recipe:
        row = evaluate(content, parse_recipe(args.recipe), args.assume)
        if row.contradictions:
            raise ValueError(row.contradictions)
        seed = sorted((p, d.value) for p, d in row.derivations.items())
    elif args.solution:
        _, sources, _ = inventory(content)
        if args.solution not in sources:
            raise ValueError(f"No unconditional witness for {args.solution}")
        seed = sorted(sources[args.solution])
    else:
        seed = parse_assignment(content, args.premises)
    with closing(Theory(content)) as theory:
        if not theory.consistent(seed):
            raise ValueError("Inconsistent premises")
        missing = [lit for lit in wanted if not theory.entails(seed, [lit])]
    result = dict(premises=seed, assumptions=args.assume, target=wanted, missing=missing,
                  recipe=args.recipe, solution=args.solution)
    save(args.output / "request.json", result)
    if missing:
        raise SystemExit(f"Not implied by the recorded rules: {missing}")
    print("Entailed by the recorded rules")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest='cmd', required=True)
    updater = commands.add_parser('update')
    updater.add_argument('--audit', action='store_true', help='compare all results with cold SAT')
    proof = commands.add_parser('prove')
    mode = proof.add_mutually_exclusive_group(required=True)
    mode.add_argument('--from', dest='premises', help='signed properties on a single space')
    mode.add_argument('--solution', help='proved generated existence problem ID')
    mode.add_argument('--recipe', help='named space or construction expression')
    proof.add_argument('--want', required=True)
    proof.add_argument('--assume', action='append', default=[], help='explicit recipe axiom, repeatable')
    for p in (updater, proof):
        p.add_argument('--output', type=Path, default=ROOT / 'work/theory')
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    with (args.output / 'lock').open('a') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        run(args)


if __name__ == '__main__':
    main()
