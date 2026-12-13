"""Budgeted coverage of signed catalogue consequences by hypothetical exclusions."""
from __future__ import annotations

from contextlib import closing

from .discovery import IncrementalSAT, Support, signed
from .problem_links import negate
from .theory_engine import clause, screen_profile, shared_hypotheses, untag


def maximize(sets, budget, *, conflicts=(), node_limit=100_000):
    """Branch and bound over bit masks. Each conflict forbids a set of indices.

    An upper bound on further gain is the sum of the largest remaining
    marginal gains, even when those overlap. The union gives a second bound.
    Visit a greedy path first. Siblings exclude all earlier choices so a
    subset is visited at most once, even though we reorder at each node.
    """
    if budget < 1 or node_limit < 1:
        raise ValueError('Budget and node limit must be positive')
    best, score, nodes = (), 0, 0
    stack = [((), 0, tuple(range(len(sets))), sum(s.bit_count() for s in sets))]
    while stack and nodes < node_limit:
        chosen, covered, remaining, bound = stack.pop()
        if bound <= score:
            continue
        nodes += 1
        size = covered.bit_count()
        if size > score:
            best, score = chosen, size
        slots = budget - len(chosen)
        if not slots:
            continue
        gains = []
        union = covered
        for i in remaining:
            gain = (sets[i] & ~covered).bit_count()
            if gain and not any(c.issubset((*chosen, i)) for c in conflicts):
                gains.append((gain, i))
                union |= sets[i]
        gains.sort(key=lambda pair: (-pair[0], pair[1]))
        ceiling = min(bound, union.bit_count())
        if ceiling <= score:
            continue
        children = []
        indices = tuple(i for _, i in gains)
        for j, (_, i) in enumerate(gains):
            upper = min(ceiling, size + sum(g for g, _ in gains[j:j + slots]))
            if upper <= score:
                break
            children.append(((*chosen, i), covered | sets[i], indices[j+1:], upper))
        stack.extend(reversed(children))
    upper = max([score, *(state[-1] for state in stack)])
    return best, dict(score=score, upper_bound=upper, optimal=score == upper, nodes=nodes)


def _facts(pattern):
    return tuple((untag(s), not s.startswith('~')) for s in pattern)


def _mask(keys, ids):
    mask = 0
    for key in keys:
        mask |= 1 << ids.setdefault(key, len(ids))
    return mask


def _pool(engine, baseline, report, pool_limit, screens, restrict):
    hubs = {h['id']: h for h in report['hubs']}
    classes = {key: hub['representative'] for key, hub in hubs.items()}
    leads = engine.conjectures(baseline, limit=pool_limit, hubs=hubs.values(),
                               classes=classes, explain=False)
    candidates, masks, ids = [], [], {}
    with closing(IncrementalSAT(engine.variables, baseline.clauses)) as sat:
        if sat.model(restrict) is None:
            raise ValueError('Inconsistent restrictions')
        examples = [sat.closure(facts, engine.properties) for facts in screens]
        effects = [dict(profile=list(map(signed, facts)), refuted=[], undecided=0) for facts in screens]
        allowed = {key for key in {k for lead in leads for k in lead['goals']}
                   if all(sat.model((*engine.questions[key].facts, (p, not v))) is None
                          for p, v in restrict)}
        for rank, lead in enumerate(leads, 1):
            goals = [k for k in lead['goals'] if k in allowed]
            if not goals:
                continue
            impact = engine.impact(goals, hubs, classes)
            mask = _mask((classes.get(untag(a), untag(a)) for a in impact['answers']), ids)
            for pattern in [lead['forbid'], *lead['alternatives']]:
                required = tuple(dict.fromkeys((*_facts(pattern), *restrict)))
                forbid = list(map(signed, required))
                blocked = False
                for example, effect in zip(examples, effects):
                    status = screen_profile(example, required)['status']
                    if status == 'counterexample':
                        effect['refuted'].append(dict(rank=rank, forbid=forbid))
                        blocked = True
                    elif status == 'unknown':
                        effect['undecided'] += 1
                if not blocked:
                    candidates.append(dict(rank=rank, forbid=forbid, goals=goals, **impact))
                    masks.append(mask)
    return candidates, masks, effects, hubs, classes, len(leads)


def _trial(engine, baseline, selected, screens):
    """Reject conflicts even if each obstruction passes screening on its own."""
    trial = engine.close(exclusions=[_facts(c['forbid']) for c in selected])
    with closing(IncrementalSAT(engine.variables, trial.clauses)) as sat:
        for name, facts in engine.guarded.items():
            if sat.model(facts) is None:
                raise ValueError(f'Contradiction on conditional profile {name}')
        for i, facts in enumerate(screens, 1):
            if sat.model(facts) is None:
                raise ValueError(f'Contradiction on supplied example {i}')
    delta = trial.delta(baseline)
    if any(a not in delta for c in selected for a in c['answers']):
        raise RuntimeError('Portfolio impact disagrees with signed closure')
    return delta


def _explain(engine, baseline, selected, candidates, hubs, classes):
    with closing(IncrementalSAT(engine.variables, baseline.clauses)) as sat:
        rows = {k: engine.questions[k].facts for c in selected for k in c['goals']}
        closed = {k: sat.closure(row, engine.properties) for k, row in rows.items()}
        for c in selected:
            targets = Support({k: closed[k] for k in c['goals']})
            c['shared_hypotheses'] = shared_hypotheses(
                sat, targets, rows, targets.all, _facts(c['forbid']))
    counts = {}
    for c in selected:
        c['classes'] = sorted({classes.get(untag(k), untag(k)) for k in c['answers']})
        for key in c['classes']:
            counts[key] = counts.get(key, 0) + 1
    seen = set()
    for c in selected:
        c['marginal'] = sorted(set(c['classes']) - seen)
        c['shared_with_earlier'] = sorted(seen.intersection(c['classes']))
        c['unique'] = [k for k in c['classes'] if counts[k] == 1]
        c['alternatives'] = [alt['forbid'] for alt in candidates
                             if alt['goals'] == c['goals'] and alt['forbid'] != c['forbid']]
        seen.update(c['classes'])
        routes = {}
        for key in c['goals']:
            yes = engine.questions[key].counterexample
            routes[key if yes else negate(key)] = [key if yes else negate(key)]
            for answer, path in hubs.get(key, {}).get('if_proved' if yes else 'if_disproved', {}).items():
                routes.setdefault(answer, path)
        c['routes'] = routes


def _cell_support(engine, baseline, selected, extra):
    """Find one inclusion-minimal SAT explanation on a fixed named carrier.

    Test singletons first. This only measures joint necessity for this
    carrier under baseline clauses, without feedback from signed answers.
    """
    supports = {}
    for answer in extra:
        q = engine.questions.get(untag(answer))
        if q is None or q.carrier not in baseline.profiles:
            continue
        prop, val = q.facts[0]
        seed = [*baseline.profiles[q.carrier], (prop, val == answer.startswith('~'))]

        def forces(indices):
            clauses = baseline.clauses.union(
                clause(engine.variables, _facts(selected[i]['forbid'])) for i in indices)
            with closing(IncrementalSAT(engine.variables, clauses)) as sat:
                return sat.model(seed) is None

        active = list(range(len(selected)))
        if not forces(active):
            continue
        if forces([]):
            active = []
        elif (single := next((i for i in active if forces([i])), None)) is not None:
            active = [single]
        else:
            for i in active.copy():
                smaller = [j for j in active if j != i]
                if forces(smaller):
                    active = smaller
        supports[answer] = dict(carrier=q.carrier, positions=[i + 1 for i in active],
                                joint=len(active) > 1)
    return supports


def portfolio(engine, report, budget=5, *, screens=(), restrict=(), pool_limit=None,
              node_limit=100_000, trial_limit=20):
    """Maximize the union of existing proof routes, without scoring joint effects."""
    if pool_limit is not None and pool_limit < 1:
        raise ValueError('Pool limit must be positive')
    baseline = engine.close(preclosed=True)
    candidates, masks, effects, hubs, classes, groups = _pool(
        engine, baseline, report, pool_limit, screens, restrict)
    conflicts, rejected = [], []
    for _ in range(trial_limit):
        chosen, search = maximize(masks, budget, conflicts=conflicts, node_limit=node_limit)
        selected = [candidates[i].copy() for i in chosen]
        try:
            delta = _trial(engine, baseline, selected, screens) if selected else {}
            break
        except ValueError as exc:
            # These assumptions only add constraints. Every superset of a
            # contradictory combination is contradictory as well.
            conflicts.append(frozenset(chosen))
            rejected.append(dict(reason=str(exc), combination=[c['forbid'] for c in selected]))
    else:
        raise ValueError('No validated selection within the consistency trial limit')
    _explain(engine, baseline, selected, candidates, hubs, classes)
    answers = sorted({a for c in selected for a in c['answers']})
    extra = sorted(k for k in delta if '/' not in k and k not in answers)
    return dict(hypothetical=True, budget=budget, pool_groups=groups, eligible=len(candidates),
                restrictions=list(map(signed, restrict)), screening=effects, rejected=rejected,
                search=search, selected=selected, answers=answers, additional_simulated_answers=extra,
                simulated_cell_support=_cell_support(engine, baseline, selected, extra))


def attach_evidence(result, report, links):
    """Reuse only the same obstruction and direct target in this context."""
    from .problem_links import link_proofs

    edges = link_proofs(links)
    leads = report['conjectures'] + report.get('portfolio', {}).get('selected', [])
    proofs = {frozenset(v['forbid']): v['proofs'] for lead in leads
              for v in (lead, lead.get('specialization', {})) if v.get('proofs')}
    checked = set()
    for lead in result['selected']:
        direct = proofs.get(frozenset(lead['forbid']), {})
        lead['proofs'] = {k: direct[k] for k in lead['goals'] if k in direct}
        lead['applications_checked'] = all(direct.get(k, {}).get('certificate') for k in lead['goals'])
        lead['transfers'] = {}
        for answer, route in lead['routes'].items():
            steps = [edges[a, b] for a, b in zip(route, route[1:])]
            if steps:
                lead['transfers'][answer] = steps
            if direct.get(untag(route[0]), {}).get('certificate') and all(steps):
                checked.add(answer)
    result['unchecked_answers'] = sorted(set(result['answers']) - checked)
    result['applications_checked'] = bool(result['answers']) and not result['unchecked_answers']
