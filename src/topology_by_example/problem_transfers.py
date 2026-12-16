"""Candidate reductions between partially understood statements.

The search runs on underlying propositions. A proof of P → Q is independent
of whether either catalogue entry asks for truth or consistency. Consumers
must select a common reasoning context before using the resulting edges.
"""
from __future__ import annotations

from collections import defaultdict
from contextlib import closing
from itertools import combinations

from .discovery import IncrementalSAT, signed
from .problem_terms import Dictionary, Shape, fingerprint, head
from .problem_parameters import split_prefix
from .problem_projections import parameter_projection, project, projection
from .reconstruction import generated_targets, reconstruct


def recognised(facts, properties):
    return [f for f in facts if f[0] in properties]


def candidates(shapes, active, sat, properties):
    """Find transfers by reusing the same witness, including opaque facts.

    For a compound universal we instead apply the weaker theorem under
    stronger assumptions, leaving the identical final conclusion intact.
    """
    rows = {k: s for k, s in shapes.items() if s.literals}
    wanted = {k: set(s.literals) for k, s in rows.items()}
    for a, x in rows.items():
        base = recognised(x.literals, properties)
        if sat.model(base) is None:
            continue
        available = wanted[a] | sat.closure(base, properties)
        for b, y in rows.items():
            if a == b or (a not in active and b not in active) or not wanted[b] <= available:
                continue
            if x.flat and y.flat:
                yield a, b, 'profile'
            elif x.universal == y.universal:
                if not x.universal or x.literals[-1] == y.literals[-1]:
                    yield a, b, 'residual'


def transfer(content, extra, shapes, a, b, kind):
    """Report the direction, actual premises and unused inputs. This is a proposal."""
    x, y = shapes[a], shapes[b]
    direct = kind in ('residual', 'parameter') and x.universal
    seed = x.literals[:-1] if direct else x.literals
    wanted = y.literals[:-1] if direct else y.literals
    missing = [v for v in wanted if v not in seed]
    if missing != recognised(missing, content.properties):
        raise ValueError('Residual mismatch')
    dependencies = ()
    used = set(wanted)
    if missing:
        trace = reconstruct(content, recognised(seed, content.properties), missing, extra=extra)
        used.update(trace.inputs)
        dependencies = trace.dependencies
    source, target = (b, a) if direct else (a, b)
    if kind == 'profile':
        if x.universal:
            source = '~' + a
        if y.universal:
            target = '~' + b
    return dict(kind=kind, source=source, target=target, dependencies=dependencies,
                inputs_from=a, unused=[signed(v) for v in seed if v not in used])


def parameter_transfers(content, extra, shapes, terms, dictionary, sat):
    """Reuse a statement in the same parameter context, or a stronger one.

    Compare the entire leading telescope including dependent bounds. The
    source is instantiated only with its matching prefix. A new hypothesis
    in the target is introduced locally, never made a global assumption.
    """
    domains, rows = {}, {}
    for k, shape in shapes.items():
        if shape.category == 'guarded':
            prefix, body = split_prefix(terms[k])
            domains[k] = prefix
            rows[k] = dictionary.describe(body)
        elif shape.literals:
            domains[k] = []
            rows[k] = shape
    targets = [k for k in rows if domains[k]]
    closures = {}
    for target in targets:
        for source in rows:
            x, y = rows[source], rows[target]
            if source == target or x.universal != y.universal:
                continue
            prefix = domains[source]
            if prefix != domains[target][:len(prefix)]:
                continue
            if x.universal and x.literals[-1] != y.literals[-1]:
                continue
            a, b = (target, source) if x.universal else (source, target)
            if a not in closures:
                seed = rows[a].literals[:-1] if x.universal else rows[a].literals
                base = recognised(seed, content.properties)
                closures[a] = (set(seed) | sat.closure(base, content.properties)
                               if sat.model(base) is not None else set())
            wanted = rows[b].literals[:-1] if x.universal else rows[b].literals
            if not closures[a].issuperset(wanted):
                continue
            try:
                info = transfer(content, extra, rows, a, b, 'parameter')
            except ValueError:
                continue
            yield dict(info, binders=list(map(head, domains[target])), instantiated=len(prefix))


def proposals(content, extra, data, records, terms, probes, active, *, view=None):
    """Propose statement matches. These have no attached evidence."""
    dictionary = Dictionary(probes)
    names = {k: p['lean_name'] for k, p in records.items()}
    shapes = {k: dictionary.describe(terms[k]) for k in sorted(active)}
    # SAT stores sorted facts. Destructuring a Lean witness requires declaration order.
    ordered, _, _ = generated_targets(content, list(records.values()))
    for k in sorted(ordered.keys() & data['questions'].keys() - active):
        if data['questions'][k]['facts']:
            shapes[k] = Shape('exact', False, tuple(ordered[k]))
    content = view or content
    for k in sorted(active):
        s = shapes[k]
        if s.flat:
            yield dict(kind='translation', key=k, universal=s.universal, facts=s.literals)
        elif spec := projection(terms[k], dictionary, content.properties):
            yield project(content, k, names[k], spec)
        elif s.category == 'guarded':
            guarded = parameter_projection(content, k, names[k], terms[k], dictionary)
            if guarded:
                yield guarded
    with closing(IncrementalSAT(data['variables'], data['clauses'])) as sat:
        yield from parameter_transfers(content, extra, shapes, terms, dictionary, sat)
        for a, b, kind in candidates(shapes, active, sat, content.properties):
            try:
                yield transfer(content, extra, shapes, a, b, kind)
            except ValueError:
                continue
    groups = defaultdict(list)
    for k in sorted(data['questions'].keys() & records.keys()):
        groups[fingerprint(terms[k])].append(k)
    for group in groups.values():
        for a, b in combinations(group, 2):
            if a in active or b in active:
                yield dict(kind='identity', source=a, target=b)


def coverage(items, records, cohort):
    """Measure the union on fixed IDs, counting distinct endpoints only."""
    from collections import Counter

    translations, projected, linked, ordinary = set(), set(), set(), set()
    for item in items:
        if item['kind'] == 'translation':
            translations.add(item['key'])
        elif item['kind'] == 'projection':
            projected.add(item['key'])
        else:
            endpoints = {item[key].removeprefix('~') for key in ('source', 'target')}
            linked.update(endpoints)
            if all(records[k]['logical_type'].startswith('Type A') for k in endpoints):
                ordinary.update(endpoints)
    return dict(statements=dict(Counter(item['kind'] for item in items)),
                translated=len(cohort & translations), linked=len(cohort & linked),
                zfc_linked=len(cohort & ordinary), union=len(cohort & (translations | linked)),
                projected=len(cohort & projected),
                including_partial=len(cohort & (translations | projected | linked)),
                outside=sorted(cohort - translations - projected - linked))


def activate(data, items, records):
    """Keep a separate view of the propositions inside a single model.

    The truth of an underlying Type C formula in one model is never a
    premise for an unconditional answer. A Type B formula includes its
    antecedent. Its consequent alone needs a separate assumption.
    """
    kinds = {k: r['logical_type'].split()[1] for k, r in records.items()}

    def unconditional(a, b):
        x, y = (kinds[k.removeprefix('~')] for k in (a, b))
        return x == y and x != 'C'

    variables = dict(data['variables'])
    model = dict(data['questions'])
    questions = {k: (dict(facts=[]) if kinds.get(k) == 'C' else q) for k, q in model.items()}
    edges = list(data['links']['edges'])
    evidence = defaultdict(list)
    conditional = defaultdict(dict)
    for item in items:
        cert = item['certificate']
        if item['kind'] in ('translation', 'projection'):
            k = item['key']
            evidence[k].append(item)
            for p, sign in item['facts']:
                if p.startswith('@') and p not in variables:
                    variables[p] = max(variables.values(), default=0) + 1
            q = dict(facts=item['facts'], counterexample=item['universal'],
                     necessary_only=item['kind'] == 'projection')
            if guard := item.get('requires'):
                conditional[guard][k] = q
                continue
            model[k] = q
            if kinds[k] == 'A':
                questions[k] = q
            continue
        a, b = item['source'], item['target']
        for key in (a, b):
            evidence[key.removeprefix('~')].append(item)
        edges.append({'from': a, 'to': b, 'proof': cert})
        if item['kind'] == 'identity':
            edges.append({'from': b, 'to': a, 'proof': cert})
    links = dict(data['links'], edges=[e for e in edges if unconditional(e['from'], e['to'])],
                 dual_relations=[e for e in data['links']['dual_relations']
                                 if unconditional(e['universal'], e['existential'])])
    return dict(data, variables=variables, questions=questions, logical_types=kinds, links=links,
                model_links=dict(data['links'], edges=edges), model_questions=model,
                conditional_questions=dict(conditional), reductions=dict(evidence))
