"""Continuously harvest, check, compose and replay topology results.

Run from the repository root after building the pinned Lean library.
    uv run tools/theory_pipeline.py update --audit
    uv run tools/theory_pipeline.py prove --from dyadic,radial --want metrizable
    uv run tools/theory_pipeline.py prove --solution TBE-OP-5490 --want '~connected'
    uv run tools/theory_pipeline.py prove --recipe 'sum(real-line,real-line)' --want separable
"""
from __future__ import annotations

import argparse
from concurrent.futures import ThreadPoolExecutor
from contextlib import closing
from dataclasses import asdict
import fcntl
import gzip
import json
from pathlib import Path
import re
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'src'))

from topology_by_example.consequences import conditional_exclusion, implication, plan, witness
from topology_by_example.construct import parse_assignment
from topology_by_example.construction_knowledge import lean_only_content
from topology_by_example.construction_lean import discovery_view, render_witnesses
from topology_by_example.content import evaluate, load_content, space_row
from topology_by_example.construction_queries import parse_recipe
from topology_by_example.discovery import Store, changes, inventory, join, signed, solve, study_sources
from topology_by_example.frontier import Theory
from topology_by_example.harvesting import LEAN, Checker, candidates, certificate, harvest_answers, harvest_cells
from topology_by_example.lean_index import LeanIndex
from topology_by_example.open_problems import DEFAULT_CATALOGUE_PATH
from topology_by_example.problem_links import library_links
from topology_by_example.problem_transfers import activate, scan
from topology_by_example.problem_dictionary import check_dictionary, extend
from topology_by_example.problem_constructions import check_constructions
from topology_by_example.portfolios import attach_evidence, portfolio
from topology_by_example.theory_engine import Engine, guidance, guarded_profiles, snapshot
from topology_by_example.reconstruction import (
    canonical_rules, catalogue_targets, _solution, failed_literal, propagate,
)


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


def profiles_to_prove(content, view, catalogue, sources, extra, report, items, unsupported, checker):
    """Replay SAT gains on their original carriers, keeping partial failures visible."""
    rows, _ = catalogue
    rules = [*canonical_rules(content), *extra]
    recipes = []
    unsupported['profiles'] = {}
    for key, gains in report['impact']['added'].items():
        if key in rows:
            known = propagate(rules, sources[key])
            wanted = [l for l in gains if l in known]
            if wanted:
                cert = witness(content, key, wanted, extra, 'profile-' + key, catalogue=catalogue)
                items.append((cert, dict(kind='existential profile', source=key, conclusions=wanted)))
        else:
            gains = [(p, sign) for p, sign in gains if (key, p) not in checker.cell_modules]
            facts = evaluate(view, parse_recipe(key)).derivations
            wanted = [(p, sign) for p, sign in gains if p in facts and facts[p].value == sign]
            if wanted:
                recipes.append(dict(recipe=key, assignment=wanted, query_index=len(recipes)))
        if len(gains) != len(wanted):
            unsupported['profiles'][key] = sorted(set(gains) - set(wanted))
    for q in unsupported['matches'].copy():
        for key in report['matches'][q]:
            if key in rows:
                continue
            facts = evaluate(view, parse_recipe(key)).derivations
            goal = report['matched_goals'][q]
            if all(p in facts and facts[p].value == sign for p, sign in goal):
                recipes.append(dict(recipe=key, assignment=goal, query_index=len(recipes), goal=q))
                unsupported['matches'].remove(q)
                break
    for q, (sid, prop, sign) in report['cell_matches'].items():
        fact = space_row(view, sid).derivations.get(prop)
        if fact and fact.value == sign:
            recipes.append(dict(recipe=sid, assignment=[(prop, sign)], query_index=len(recipes), goal=q))
        else:
            unsupported['matches'].append(q)
    report['named_proofs'] = []
    if recipes:
        replay_recipes(content, checker, extra, recipes, 'Named', report['named_proofs'])


def _failing_recipe_indices(diagnostic: str, source: str, chunk: list[dict]) -> set[int]:
    """Identify failing query_index values within a rendered witness shard."""
    qis = {entry['query_index'] for entry in chunk}
    bad: set[int] = set()
    for m in re.finditer(r'(?:existsW|w)itness(\d+)\b', diagnostic):
        idx = int(m.group(1))
        if idx in qis:
            bad.add(idx)
    if bad:
        return bad
    # Fall back to matching error line numbers against `theorem witness<N>` headers.
    headers: list[tuple[int, int]] = []
    for lineno, line in enumerate(source.splitlines(), 1):
        if m := re.match(r'\s*(?:private\s+)?theorem\s+(?:existsW|w)itness(\d+)\b', line):
            headers.append((lineno, int(m.group(1))))
    if not headers:
        return set()
    for line in diagnostic.splitlines():
        if 'error' not in line:
            continue
        if m := re.search(r':(\d+):\d+:\s*error(?:\([^)]*\))?:', line):
            err_line = int(m.group(1))
            owner = None
            for h_line, h_idx in headers:
                if h_line <= err_line:
                    owner = h_idx
                else:
                    break
            if owner in qis:
                bad.add(owner)
    return bad


def _run_recipe_chunk(content, checker, extra, chunk, stem):
    path = checker.output / (stem + '.lean')
    source = ''
    try:
        source, manifest = render_witnesses(content, chunk, checked_rules=extra,
                                             cell_modules=checker.cell_modules)
    except ValueError as exc:
        diagnostic = str(exc)
    else:
        imports = tuple(sorted(set(re.findall(r'^import\s+([\w.]+)', source, re.M))))
        hit = checker.cache_lookup(source, imports)
        if hit is not None:
            out = []
            for entry in chunk:
                i = entry['query_index']
                cert = dict(file=hit['file'], sha256=hit['sha256'],
                            theorem=f"{manifest['namespace']}.witness{i}",
                            existence=f"{manifest['namespace']}.existsWitness{i}")
                out.append((i, cert, None, dict(entry, certificate=cert)))
            return out, []
        path.write_text(source)
        proc = checker.run_lean(path)
        diagnostic = proc.stdout + proc.stderr
        path.with_suffix('.log').write_text(diagnostic)
        if 'object file' in diagnostic and 'does not exist' in diagnostic:
            raise RuntimeError(diagnostic[:2000])
        if proc.returncode < 0:
            raise RuntimeError(f'Lean terminated by signal {-proc.returncode}')
        if not proc.returncode:
            checker.cache_store(source, imports, path.name)
            out = []
            for entry in chunk:
                i = entry['query_index']
                cert = dict(file=path.name, sha256=manifest['source_sha256'],
                            theorem=f"{manifest['namespace']}.witness{i}",
                            existence=f"{manifest['namespace']}.existsWitness{i}")
                out.append((i, cert, None, dict(entry, certificate=cert)))
            return out, []
    if len(chunk) == 1:
        entry, = chunk
        i = entry['query_index']
        return [(i, None, diagnostic[:2000], dict(entry, error=diagnostic[:2000]))], []
    bad = _failing_recipe_indices(diagnostic, source, chunk)
    if 0 < len(bad) < len(chunk):
        good = [e for e in chunk if e['query_index'] not in bad]
        follow = [(good, stem + 'G')]
        for e in chunk:
            if e['query_index'] in bad:
                follow.append(([e], f"{stem}E{e['query_index']}"))
        return [], follow
    mid = len(chunk) // 2
    return [], [(chunk[:mid], stem + 'L'), (chunk[mid:], stem + 'R')]


def replay_recipes(content, checker, extra, recipes, stem, results):
    """Check construction proofs in parallel shards, pruning failing recipes in one pass."""
    if not recipes:
        return
    workers = checker._effective_jobs()
    items = list(recipes)
    if len(items) > 24 and workers > 1:
        n_shards = min(max(workers * 4, 1), max(1, (len(items) + 23) // 24))
        q, r = divmod(len(items), n_shards)
        frontier, pos = [], 0
        for k in range(n_shards):
            end = pos + q + (1 if k < r else 0)
            if pos < end:
                frontier.append((items[pos:end], f'{stem}S{k}'))
            pos = end
    else:
        frontier = [(items, stem)]
    collected = []
    if workers == 1:
        while frontier:
            chunk, cstem = frontier.pop(0)
            done, follow = _run_recipe_chunk(content, checker, extra, chunk, cstem)
            collected.extend(done)
            frontier = follow + frontier
    else:
        with ThreadPoolExecutor(max_workers=workers) as pool:
            while frontier:
                futures = [pool.submit(_run_recipe_chunk, content, checker, extra, chunk, cstem)
                           for chunk, cstem in frontier]
                next_frontier = []
                for fut in futures:
                    done, follow = fut.result()
                    collected.extend(done)
                    next_frontier.extend(follow)
                frontier = next_frontier
    checker.save_pass_cache()
    collected.sort(key=lambda row: row[0])
    for i, cert, err, entry in collected:
        if cert is not None:
            checker.files[f'named-{i}'] = cert
        else:
            checker.errors[f'named-{i}'] = err
        results.append(entry)


def refutations(content, checker, extra, requests):
    """Compile failed-literal proofs for targets missed by forward propagation."""
    rules = [*canonical_rules(content), *extra]
    candidates = {}
    for seed, wanted in requests:
        missing = set(wanted) - set(seed)
        if not missing:
            continue
        for goal in sorted(missing - propagate(rules, seed).keys()):
            rule = failed_literal(content, seed, goal, extra)
            if rule is not None:
                candidates[rule] = certificate(content, rule)
    checker.check(list(candidates.values()), 'Refutations')
    accepted = [r for r, c in candidates.items() if c.label in checker.files]
    records = [dict(asdict(r), certificate=checker.files.get(c.label), error=checker.errors.get(c.label))
               for r, c in candidates.items()]
    return accepted, records


def check_conjectures(guide, content, rows, names, extra, checker, questions, projections=None):
    """Check the payoff of a hypothetical lemma, without assuming it in discovery."""
    leads = guide['conjectures']
    _check_variants([(i, lead, lead['goals']) for i, lead in enumerate(leads)], 'Conjectures',
                    content, rows, names, extra, checker, questions, projections)
    variants = [(i, lead['specialization'], lead['goals']) for i, lead in enumerate(leads)
                if 'specialization' in lead]
    _check_variants(variants, 'Specializations', content, rows, names, extra, checker, questions, projections)


def _check_variants(variants, stem, content, rows, names, extra, checker, questions, projections):
    batch = []
    for i, lead, goals in variants:
        lead['proofs'] = {}
        forbidden = parse_assignment(content, ','.join(lead['forbid']))
        for key in goals:
            label = f'{stem.removesuffix("s").lower()}-{i}-{key}'
            try:
                question = questions[key]
                row = rows[key] if key in rows else question['facts']
                cert, deps = conditional_exclusion(
                    content, row, names[key], forbidden, extra, label,
                    counterexample=question.get('counterexample', False),
                    projection=(projections or {})[key] if question.get('necessary_only') else None)
            except ValueError as err:
                lead['proofs'][key] = dict(error=str(err))
                continue
            batch.append(cert)
            lead['proofs'][key] = dict(label=label, dependencies=deps)
    checker.check(batch, stem)
    for _, lead, goals in variants:
        for item in lead['proofs'].values():
            if 'label' in item:
                item['certificate'] = checker.files.get(item['label'])
                if not item['certificate']:
                    item['error'] = checker.errors[item['label']]
        lead['applications_checked'] = bool(goals) and all(
            lead['proofs'][k].get('certificate') for k in goals)


def build_guide(out, models, profiles, goals, cells, known, view, content, rows, extra, checker):
    problems = json.loads(DEFAULT_CATALOGUE_PATH.read_text())['problems']
    names = {p['id']: p['lean_name'] for p in problems}
    consistency = [p['id'] for p in problems if p['logical_type'].startswith('Type C')]
    guarded = guarded_profiles(view, models['variables'], models['clauses'])
    links = library_links(names, LEAN / 'TopologyByExample/OpenProblems/Links.lean')
    data = snapshot(models['variables'], models['clauses'], profiles, goals,
                    cells['open_cells'], names, known, links, guarded, consistency)
    records = {p['id']: p for p in problems}
    # Measure the original opaque population before admitting reductions.
    active = set(guidance(data, limit=0)['coverage'].get('opaque', ()))
    print(f'Checking reductions for {len(active)} opaque questions', flush=True)
    vocabulary, definitions, proofs = check_dictionary(content, checker)
    vocabulary, constructions, applications = check_constructions(vocabulary, checker)
    definitions.extend(constructions)
    proofs.update(applications)
    data = extend(data, definitions, proofs, vocabulary.properties)
    extra = [*extra, *definitions]
    report = scan(content, extra, data, records, active, checker, view=vocabulary)
    report['dictionary'] = proofs
    save(out / 'transfers.json', report)
    data = activate(data, report['items'], records)
    guide = guidance(data, gaps=None)
    guide['transfer_counts'] = {k: v for k, v in report['cohort'].items() if k != 'outside'}
    projections = {i['key']: i['lemma'] for i in report['items'] if i['kind'] == 'projection'}
    check_conjectures(guide, vocabulary, rows, names, extra, checker, data['questions'], projections)
    selection = guide['portfolio'] = portfolio(Engine.load(data), guide)
    existing = {tuple(c['forbid']) for c in guide['conjectures']}
    new = [(i, c, c['goals']) for i, c in enumerate(selection['selected'])
           if tuple(c['forbid']) not in existing]
    _check_variants(new, 'Portfolios', vocabulary, rows, names, extra, checker, data['questions'], projections)
    attach_evidence(selection, guide, data['links'])
    path = out / 'engine.json.gz'
    tmp = out / 'engine.tmp'
    tmp.write_bytes(gzip.compress(json.dumps(data, separators=(',', ':')).encode(), compresslevel=3, mtime=0))
    tmp.replace(path)
    save(out / 'guidance.json', guide)
    return guide


def update(content, enriched, cells, checker, extra, args, catalogue, known):
    out = args.output
    goals, original_sources, skipped = inventory(content, catalogue)
    view, _ = discovery_view(enriched, extra)
    _, sources, _ = inventory(view, catalogue)
    rows, records = catalogue
    print(f'{len(goals)} active goals, {len(sources)} unconditional sources', flush=True)
    with closing(Store(out / 'state.sqlite')) as store:
        previous = store.get('results') or {}
        baseline, base_models, base_stats = solve(content, [], goals, original_sources, store.get('baseline'))
        current, models, stats = solve(content, extra, goals, sources, store.get('expanded') or base_models)
        checks = audit(content, extra, goals, sources, current) if args.audit else None
        recipes = study_sources(view)
        constructions, construction_models, recipe_stats = solve(
            content, extra, {}, recipes, store.get('constructions'))
        if args.audit:
            checks += audit(content, extra, {}, recipes, constructions)
        all_profiles = {**current['profiles'], **constructions['profiles']}
        profiles = {k: set(v) for k, v in all_profiles.items()}
        live = {k: goals[k] for k in goals.keys() - set(current['excluded'])}
        matches, ranking = join(profiles, live, content.properties)
        cell_matches = {q: (sid, prop, sign) for q, (sid, prop) in cells['open_cells'].items()
                        for sign in (True, False) if (prop, sign) in profiles.get(sid, ())}
        report = dict(cell_matches=cell_matches, queries=len(goals), sources=len(sources),
                      recipes=len(recipes), recipe_stats=recipe_stats, omitted_sources=skipped,
                      baseline=base_stats, expanded=stats, cold_audit_calls=checks,
                      excluded=current['excluded'], matches=matches, obligations=ranking,
                      matched_goals={q: rows.get(q, sorted(goals[q])) for q in matches},
                      impact=changes(baseline, current), since_last=changes(previous, current))
        sources.update(recipes)
        requests = [(sources[key], facts) for key, facts in report['impact']['added'].items()]
        requests.extend((sources[key], goals[q]) for q, keys in matches.items() for key in keys)
        learned, report['refutations'] = refutations(content, checker, extra, requests)
        if learned:
            extra = [*extra, *learned]
            view, _ = discovery_view(enriched, extra)
        items, unsupported = plan(content, rows, goals, sources, report, extra, limit=args.limit, catalogue=catalogue)
        profiles_to_prove(enriched, view, (rows, records), sources, extra, report, items, unsupported, checker)
        checker.check([cert for cert, _ in items], 'Consequences')
        report['proofs'] = [dict(info, label=cert.label, certificate=checker.files.get(cert.label),
                                 error=checker.errors.get(cert.label)) for cert, info in items]
        report['unreconstructed'] = unsupported
        report['add_solution'] = [
            f"{q.split('/')[0]}:{i['source']}:{q.split('/')[1]}"
            for i in report['proofs'] if i['kind'] == 'witness' and i['certificate']
            and '/' in (q := i['goal']) and set(i['conclusions']) <=
            propagate(canonical_rules(content), sources[i['source']]).keys()]
        current['matches'] = {**matches, **cell_matches}
        old_matches = previous.get('matches', {})
        report['since_last']['new_matches'] = sorted(current['matches'].keys() - old_matches.keys())
        report['since_last']['removed_matches'] = sorted(old_matches.keys() - current['matches'].keys())
        guide = build_guide(out, models, all_profiles, goals, cells, known, view,
                            content, rows, extra, checker)
        store.save({'baseline': base_models, 'expanded': models,
                    'constructions': construction_models, 'results': current}, ranking)
        save(out / 'report.json', report)
    summary = [
        '# Theory discovery', '',
        f'The witness search also evaluated {len(recipes):,} distinct study constructions.',
        f"Of {len(goals):,} active goals, {len(current['excluded']):,} have SAT exclusions and "
        f"{len(matches):,} have matching profiles.",
        f"Across {len(original_sources):,} unconditional sources, "
        f"{sum(map(len, report['impact']['added'].values())):,} extra signed facts follow from checked proposals.",
        f"The expanded search reused {stats['reused']:,} queries and solved {stats['solves']:,}.",
        f"Lean checked {len(checker.files)} declarations. {len(checker.errors)} proposals failed.",
        f"Of {len(cells['open_cells'])} outstanding named-space questions, "
        f"{len(cell_matches)} have a candidate answer.",
        '', '## Checked witnesses and space facts', '',
    ]
    for item in report['proofs']:
        if item['kind'] == 'witness' and item['certificate']:
            summary.append(f"- `{item['goal']}` from {item['source']}")
    for item in report['named_proofs']:
        if 'goal' in item and 'certificate' in item:
            summary.append(f"- `{item['goal']}` on {item['recipe']}")
    if summary[-1] == '':
        summary.append('No complete witness or named-space answer was reconstructed.')
    summary += [
        '', '## Shared obligations', '',
        'Each row asks for one more fact on a common witness. These are research leads.', '',
    ]
    for gap in guide['obligations'][:10]:
        summary.append(f"- {gap['source']} with `{signed(gap['missing'])}` would cover "
                       + ', '.join(gap['answers']))
    for item in report['proofs']:
        if item['kind'] == 'sufficient condition' and item['certificate']:
            summary.append('\nA witness with ' + ', '.join(map(signed, item['premises'])) +
                           ' suffices for ' + ', '.join(item['goals']) + '.')
    summary += ['', '## Consequences of possible answers', '']
    for hub in guide['hubs'][:5]:
        caveat = (f" A conditional witness is {hub['conditional_witness']}."
                  if 'conditional_witness' in hub else '')
        summary.append(f"- {hub['id']} settles {hub['if_proved_distinct']} other question classes "
                       f"if true and {hub['if_disproved_distinct']} if false." + caveat)
    summary += ['', '## Conjectures to test', '',
                'These exclusions are hypothetical. Each survived screening against the known profiles.', '']
    for lead in guide['conjectures'][:5]:
        summary.append(f"- Ruling out `{','.join(lead['forbid'])}` would settle "
                       f"{lead['distinct_questions']} distinct question classes.")
        if variant := lead.get('specialization'):
            h = lead['shared_hypotheses'][0]
            status = 'Lean checked' if variant['applications_checked'] else 'SAT predicts'
            summary.append(f"  {status} the same applications with `{h['literal']}` added "
                           f"({h['explicit']} explicit, {h['inferred']} inferred).")
    group = guide['portfolio']
    search = group['search']
    summary += ['', '## Conjectures with complementary coverage', '',
                f"Up to {group['budget']} exclusions cover {search['score']} distinct question classes "
                f"among {group['eligible']} candidate exclusions. The upper bound is {search['upper_bound']}.",
                'Lean checked the applications.' if group['applications_checked'] else
                'Some applications lack certificates. Treat the score as exploratory.', '']
    for lead in group['selected']:
        summary.append(f"- `{','.join(lead['forbid'])}` adds {len(lead['marginal'])} classes, "
                       f"including {len(lead['unique'])} covered by this lead alone.")
    (out / 'summary.md').write_text('\n'.join(summary) + '\n')
    print('\n'.join(summary[:7]))


def prove(content, checker, extra, args, catalogue):
    wanted = parse_assignment(content, args.want)
    if args.recipe:
        view, _ = discovery_view(content, extra)
        row = evaluate(view, parse_recipe(args.recipe), args.assume)
        seed = [(p, v.value) for p, v in row.derivations.items()]
    elif args.solution:
        seed, _ = _solution(content, args.solution, catalogue)
    else:
        seed = parse_assignment(content, args.premises)
    learned, records = refutations(content, checker, extra, [(seed, wanted)])
    save(checker.output / 'refutations.json', records)
    extra = [*extra, *learned]
    if args.recipe:
        request = dict(query_index=0, recipe=args.recipe, assignment=wanted)
        source, manifest = render_witnesses(content, [request], assume=args.assume,
                                            checked_rules=extra, cell_modules=checker.cell_modules)
        path = checker.output / 'Recipe.lean'
        path.write_text(source)
        subprocess.run(['lake', 'env', 'lean', '-DwarningAsError=true', str(path)], cwd=LEAN, check=True)
        save(checker.output / 'recipe.json', dict(manifest, status='checked'))
        print(path)
        return
    if args.assume:
        raise ValueError('Set-theoretic assumptions require a guarded recipe proof')
    if args.solution:
        cert = witness(content, args.solution, wanted, extra, 'request', catalogue=catalogue)
    else:
        cert, _ = implication(content, seed, wanted, extra, 'request')
    checker.check([cert], 'Requested')
    if 'request' in checker.errors:
        raise ValueError(checker.errors['request'])
    print(checker.files['request'])


def run(args):
    # Refuse stale oleans. The read-only check cannot start a Mathlib build.
    subprocess.run(['lake', 'build', '--no-build', '--wfail'], cwd=LEAN, check=True)
    content = lean_only_content(load_content())
    if content.problems:
        raise ValueError(content.problems)
    if args.cmd == 'prove':
        args.output = args.output / 'request'
    checker = Checker(args.output / 'proofs', jobs=args.jobs)
    cache = args.output / 'declarations.json'
    index = LeanIndex.build(cache_path=cache)
    targets = catalogue_targets(content)
    rows, _, known, _ = targets
    answers = harvest_answers(index, checker, known)
    known.update(answers)
    catalogue = rows, {k: known[k] for k in rows if k in known}
    proposed, redundant, skipped = candidates(content, cache, index=index, targets=targets)
    accepted = checker.harvest(content, proposed)
    extra = [r for r in accepted if r not in redundant]
    print(f'{len(accepted)}/{len(proposed)} checked, {len(extra)} extend canonical SAT', flush=True)
    records = []
    for r in proposed:
        label = certificate(content, r).label
        records.append(dict(asdict(r), entailed=r in redundant, certificate=checker.files.get(label),
                            error=checker.errors.get(label)))
    if args.cmd == 'update' or args.recipe:
        enriched, cells = harvest_cells(content, index, checker, targets)
    else:
        enriched, cells = content, None
    checked = {k: dict(asdict(a), certificate=checker.files[k + ':' + a.lean_declaration])
               for k, a in answers.items()}
    save(args.output / 'rules.json', dict(proposals=records, skipped=skipped, cells=cells, answers=checked))
    if args.cmd == 'prove':
        return prove(enriched, checker, extra, args, catalogue)
    update(content, enriched, cells, checker, extra, args, catalogue, known)
    if proposed and not accepted:
        raise RuntimeError('No application survived Lean verification. See rules.json.')
    if checker.errors:
        print('See rules.json and report.json for failed applications.', file=sys.stderr)
        if args.strict:
            raise SystemExit(1)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest='cmd', required=True)
    updater = commands.add_parser('update')
    updater.add_argument('--limit', type=int, default=8, help='maximum distinct shared reductions to replay')
    updater.add_argument('--audit', action='store_true', help='compare all results with cold SAT')
    updater.add_argument('--strict', action='store_true', help='fail on rejected applications')
    proof = commands.add_parser('prove')
    mode = proof.add_mutually_exclusive_group(required=True)
    mode.add_argument('--from', dest='premises', help='signed properties on a single space')
    mode.add_argument('--solution', help='proved generated existence problem ID')
    mode.add_argument('--recipe', help='named space or construction expression')
    proof.add_argument('--want', required=True)
    proof.add_argument('--assume', action='append', default=[], help='explicit recipe axiom, repeatable')
    for p in (updater, proof):
        p.add_argument('--jobs', type=int, default=None, help='parallel Lean worker count')
        p.add_argument('--output', type=Path, default=ROOT / 'work/theory')
    args = parser.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    with (args.output / 'lock').open('a') as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        run(args)


if __name__ == '__main__':
    main()
