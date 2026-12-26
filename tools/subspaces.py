"""Explore inclusions Y ⊆ X. The evidence and the two bounds are explained in notes/subspaces."""
from __future__ import annotations

import argparse
from contextlib import ExitStack, closing
from math import log2
from pathlib import Path

from topology_by_example import REPO_ROOT, pair_coverage as pc
from topology_by_example.content import load_content
from topology_by_example.profile_dag import has_pyganak
from topology_by_example.query_kb import compile_kb
from topology_by_example.subspaces import CORE, coordinates
from topology_by_example.subspaces.bounds import (
    block_bound, distinct, index_rows, joint_bound, marginal_cubes,
)
from topology_by_example.subspaces.core import core_bounds
from topology_by_example.subspaces.examples import examples, witnesses
from topology_by_example.subspaces.paired_sums import sum_bound
from topology_by_example.subspaces.search import (
    RECIPES, load_recipes, replay_recipes, save_recipes, search,
)
from topology_by_example.subspaces.survey import (
    EXTRA_RECIPES, gap_report, survey, write_cells, write_refutations, write_rules,
)
from topology_by_example.subspaces.theory import doubled, embeddings


def inventory(content, kb, recipes):
    """Use the same unconditional evidence as the ordinary signed-pair audit."""
    variables, rules = pc.canonical_rules(content)
    profiles = dict(pc.named_profiles(content))
    named = set(profiles)
    # Check the saved queries against the unaugmented library.
    with closing(pc.Theory(variables, rules)) as ordinary:
        replays = list(replay_recipes(content, ordinary, profiles, kb, recipes))
    print('Query replay', sum(len(r.goals) for r in recipes), 'goals in', len(replays), 'recipes')
    guards = pc.supplemental_rules(variables, profiles, REPO_ROOT / 'notes/forbidden-triples')
    rules.extend(guards[''])
    pc.catalogue_evidence(content, variables, profiles, rules)  # Leave both conditional outputs aside.
    expressions = {k.replace(', ', ',') for k in
                   pc.recipes(content)[()] | set(EXTRA_RECIPES.read_text().splitlines())}
    expressions.update(key for r in recipes for key in (r.ambient, r.subspace))
    expressions.update(('countable-power(sierpinski-space)', 'countable-power(fort-two-to-c)',
                        'product(unit-interval,countable-star)'))
    with closing(pc._joint_theory(content, variables, rules, guards)) as ordinary:
        built = pc.constructions(content, ordinary, profiles, expressions)
        closed = {k: ordinary.consequences(f, k) for k, f in profiles.items()}
    # A stronger context may add signs but cannot discard the replayed goals.
    closed.update(built)
    for recipe, _, _, x, y in replays:
        if not x <= closed[recipe.ambient] or not y <= closed[recipe.subspace]:
            raise ValueError(f'Lost replay evidence on {recipe}')
    print(len(named), 'named profiles,', len(closed), 'ordinary profiles in total', flush=True)
    return variables, rules, closed, examples(content, closed, kb, named, replays)


def run(args):
    content = load_content()
    kb = compile_kb(content, include_open_problems=False)
    for table in ('relational_transfers', 'operator_relations', 'concrete_relations',
                  'universal_relations'):
        print('Unconditional embedding records', table, len(list(embeddings(kb[table]))))
    props = sorted(p for p, prop in content.properties.items() if args.all or prop.counted)

    def sums():
        with ExitStack() as stack:
            stream = stack.enter_context(args.sums.open('w')) if args.sums else None
            families, axes, laws = sum_bound(content, props, kb['operator_relations'], output=stream)
        lower = sum(families.values())
        print('Disjoint families', families)
        print('Sum family', lower, log2(lower), 'on', len(axes), 'axes with', len(laws),
              'neutral sum laws', flush=True)
        return lower

    if args.sums_only:
        sums()
        return
    with args.recipes.open() as stream:
        recipes = list(load_recipes(stream))
    variables, rules, profiles, placements = inventory(content, kb, recipes)
    with ExitStack() as stack:
        theory = stack.enter_context(closing(doubled(variables, rules, kb['relational_transfers'])))
        if args.rules:
            with args.rules.open('w') as out:
                write_rules(out, theory)
        rows = list(witnesses(theory, profiles, placements))
        print(len(rows), 'inclusions,', len(theory.rules), 'clauses', flush=True)
        names = coordinates(props)
        ids = {theory.variables[p] for p in names}
        support = index_rows(rows, ids)
        small = {theory.variables[p] for p in coordinates(CORE)} & ids
        core = stack.enter_context(args.core.open('w')) if args.core else None
        print('Core', len(small), *core_bounds(theory, core), flush=True)
        gaps, exclusions = [], []
        report = stack.enter_context(args.report.open('w')) if args.report else None
        counts, conflicts = survey(theory, names, rows, support, report, gaps=gaps,
                                   exclusions=exclusions)
        for group, count in counts.items():
            print(group, dict(count), flush=True)
        if args.refutations:
            with args.refutations.open('w') as stream:
                write_refutations(stream, theory, exclusions)
            print('Rechecked exclusions', len(exclusions), flush=True)
        if args.gaps:
            with args.gaps.open('w') as stream:
                gap_report(stream, gaps, content if args.ordinary else None)
        packed = distinct(rows, ids, support)
        print('Packed', packed, flush=True)
        lower = sums()
        upper = block_bound(ids, conflicts, size=args.block_size)
        print('Block bound', upper, log2(upper), flush=True)
        if args.projected_upper or args.cells:
            cells = list(marginal_cubes(variables, rules, props))
            if args.cells:
                with args.cells.open('w') as out:
                    write_cells(out, variables, cells)
            print('Ordinary models', sum(n for _, n in cells), 'in', len(cells), 'cells', flush=True)
            joint = joint_bound(theory, variables, props, cells)
            print('Joint bound', joint, log2(joint))
            upper = min(upper, joint)
        print('Full', len(ids), max(packed, lower), upper, log2(upper))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--report', type=Path, help='TSV of all mixed pairs with example references')
    parser.add_argument('--gaps', type=Path, help='TSV of only the unanswered mixed pairs')
    parser.add_argument('--ordinary', action='store_true', help='compare gaps to ordinary pair evidence')
    parser.add_argument('--rules', type=Path, help='TSV of clause provenance and signed literals')
    parser.add_argument('--refutations', type=Path, help='TSV of sufficient rules for each exclusion')
    parser.add_argument('--core', type=Path, help='TSV of all core models and construction steps')
    parser.add_argument('--core-only', action='store_true', help='construct and count just the core')
    parser.add_argument('--sums', type=Path, help='TSV of the extra subspace changes for the sum bound')
    parser.add_argument('--sums-only', action='store_true', help='only replay and count the sum construction')
    parser.add_argument('--all', action='store_true', help='include uncounted properties')
    parser.add_argument('--recipes', type=Path, default=RECIPES, help='query recipes to replay')
    parser.add_argument('--block-size', type=int, default=160, help='variables per binary block')
    parser.add_argument('--projected-upper', action='store_true',
                        help='also count marginal projections with pyganak (slower)')
    parser.add_argument('--cells', type=Path, help='also save --projected-upper cells as TSV')
    parser.add_argument('--search', type=Path, help='instead search XY gaps in this TSV')
    parser.add_argument('--verify', action='store_true',
                        help='check each fresh yes/no proof with Lean during --search')
    parser.add_argument('--replies', type=Path, help='save structured proof replies as JSONL')
    parser.add_argument('--save-recipes', type=Path, help='write candidate recipes from --replies')
    parser.add_argument('--timeouts', nargs='+', type=int, default=(220, 1800), metavar='MS',
                        help='time limits per query, retrying unknowns and timeouts')
    args = parser.parse_args()
    if args.verify and not args.search:
        parser.error('--verify needs --search')
    if args.core_only:
        with ExitStack() as stack:
            out = stack.enter_context(args.core.open('w')) if args.core else None
            print('Core', len(coordinates(CORE)), *core_bounds(output=out))
        return
    if args.search or args.save_recipes or args.replies:
        if not args.replies or not (args.search or args.save_recipes):
            parser.error('use --replies with --search and/or --save-recipes')
        if args.search:
            from topology_by_example.query import QueryEngine, verify_lean_proof
            engine = QueryEngine.from_content()
            with args.search.open() as report, args.replies.open('w') as out:
                for ms, counts in search(engine, report, out, timeouts=args.timeouts,
                                         verify=verify_lean_proof if args.verify else None):
                    print(ms, 'ms', dict(counts), flush=True)
        if args.save_recipes:
            with args.replies.open() as replies, args.save_recipes.open('w') as out:
                save_recipes(replies, out)
        return
    if args.ordinary and not args.gaps:
        parser.error('--ordinary needs --gaps')
    if (args.projected_upper or args.cells) and not has_pyganak():
        parser.error('use uv run --with pyganak==2.11.0 for --projected-upper')
    run(args)


if __name__ == '__main__':
    main()
