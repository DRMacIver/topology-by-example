"""Proof-producing reductions between partially understood statements.

The search runs on underlying propositions. A proof of P → Q is independent
of whether either catalogue entry asks for truth or consistency. Consumers
must select a common reasoning context before using the resulting edges.
"""
from __future__ import annotations

from collections import defaultdict
from contextlib import closing
from itertools import combinations

from .content_lean import _lit
from .discovery import IncrementalSAT, signed
from .harvesting import CATALOGUE_IMPORTS, Certificate
from .problem_terms import Dictionary, Shape, fingerprint, head
from .problem_parameters import split_prefix
from .problem_projections import parameter_projection, project, projection
from .reconstruction import generated_targets, reconstruct


def recognised(facts, properties):
    return [f for f in facts if f[0] in properties]


def bridge(content, name, shape, topological, tag):
    """P ↔ W for existential P, P ↔ ¬W for universal P."""
    def render(atom, sign):
        if atom.startswith('@') and atom not in content.properties:
            prop = atom + (' X t' if atom in topological else ' X')
        else:
            prop = _lit(content, atom, True, 'X')
        return ('' if sign else '¬') + '(' + prop + ')'

    facts = ' ∧ '.join(render(*lit) for lit in shape.literals)
    statement = f'def w{tag} : Prop := ∃ (X : Type) (t : TopologicalSpace X), {facts}\n'
    statement += f'theorem bridge{tag} : {name} ↔ '
    if not shape.universal:
        return statement + f'w{tag} := Iff.rfl\n'
    hs = [f'h{i}' for i in range(len(shape.literals) - 1)]
    call = ' '.join(['@h', 'X', 't', *hs])
    args = ', '.join(['X', 't', *hs, 'f'])
    positive = shape.literals[-1][1]
    first = f'({call}) f' if positive else f'f ({call})'
    last = ('' if positive else 'Classical.byContradiction ') + f'(fun f => h ⟨{args}⟩)'
    return statement + f"""¬ w{tag} := by
  constructor
  · intro h
    rintro ⟨{args}⟩
    exact {first}
  · intro h X t {' '.join(hs)}
    exact {last}
"""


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


def transfer(content, extra, names, shapes, a, b, kind, bridges, *, binders=(), use=0):
    """Compile a proof and record its actual premises and unused inputs."""
    x, y = shapes[a], shapes[b]
    direct = kind in ('residual', 'parameter') and x.universal
    seed = x.literals[:-1] if direct else x.literals
    wanted = y.literals[:-1] if direct else y.literals
    inputs = [f'a{i}' for i in range(len(seed))]
    args = dict(zip(seed, inputs))
    missing = [v for v in wanted if v not in args]
    if missing != recognised(missing, content.properties):
        raise ValueError('Residual mismatch')
    deps, proof, step = [], '', ''
    used = set(wanted)
    if missing:
        base = recognised(seed, content.properties)
        _, proof, deps = reconstruct(content, base, missing, extra=extra, name='derive',
                                     used_inputs=used)
        outputs = [f'n{i}' for i in range(len(missing))]
        lhs = 'have n0' if len(outputs) == 1 else 'obtain ⟨' + ', '.join(outputs) + '⟩'
        step = f'  {lhs} := derive X ' + ' '.join(args[v] for v in base) + '\n'
        args.update(zip(missing, outputs))
    take = ['X', 't', *inputs]
    give = ['X', 't', *(args[v] for v in wanted)]
    source, target = (b, a) if direct else (a, b)
    left, right = names[source], names[target]
    params = [f'p{i}' for i in range(len(binders))]
    take = params + take if direct else take
    give = params[:use] + give if direct else give
    premise = ' '.join(['@h', *params[:use]]) if use else 'h'
    term = '⟨' + ', '.join(give) + '⟩'
    if kind == 'profile':
        if x.universal:
            source = '~' + a
            left = '¬ ' + left
            proof += bridges[a]
            premise = 'Classical.byContradiction (fun n => h (bridge' + a[7:] + '.mpr n))'
        if y.universal:
            target = '~' + b
            right = '¬ ' + right
            proof += bridges[b]
            term = f'(fun p => bridge{b[7:]}.mp p {term})'
    proof += f'\ntheorem result (h : {left}) : {right} := by\n'
    if direct:
        proof += '  intro ' + ' '.join(take) + '\n' + step + '  exact @h ' + ' '.join(give)
    else:
        if params:
            proof += '  intro ' + ' '.join(params) + '\n'
        if x.universal:
            proof += f'  have w : w{a[7:]} := {premise}\n'
            premise = 'w'
        proof += '  obtain ⟨' + ', '.join(take) + '⟩ := ' + premise + '\n' + step + '  exact ' + term
    return proof, dict(kind=kind, source=source, target=target, dependencies=deps,
                       inputs_from=a, unused=[signed(v) for v in seed if v not in used])


def parameter_transfers(content, extra, names, shapes, terms, dictionary, sat):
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
                proof, info = transfer(content, extra, names, rows, a, b, 'parameter', {},
                                       binders=domains[target], use=len(prefix))
            except ValueError:
                continue
            yield proof, dict(info, binders=list(map(head, domains[target])), instantiated=len(prefix))


def topology_arguments(term):
    if isinstance(term, list):
        if (len(term) == 3 and isinstance(term[0], str) and isinstance(term[2], int)
                and term[1] == term[2] + 1):
            yield '@' + term[0]
        for child in term:
            yield from topology_arguments(child)


def proposals(content, extra, data, records, terms, probes, active, *, view=None):
    """Emit independent Lean certificates. Never infer from these until checked."""
    dictionary = Dictionary(probes)
    names = {k: p['lean_name'] for k, p in records.items()}
    shapes = {k: dictionary.describe(terms[k]) for k in sorted(active)}
    # SAT stores sorted facts. Destructuring a Lean witness requires declaration order.
    ordered, _, _ = generated_targets(content, list(records.values()))
    for k in sorted(ordered.keys() & data['questions'].keys() - active):
        if data['questions'][k]['facts']:
            shapes[k] = Shape('exact', False, tuple(ordered[k]))
    content = view or content
    topological = {p for k, s in shapes.items() if s.flat for p in topology_arguments(terms[k])}
    bridges = {}

    def item(label, proof, info, theorem='result'):
        return Certificate(label, CATALOGUE_IMPORTS,
                           'set_option linter.unusedVariables false\n' + proof, theorem), info

    for k in sorted(active):
        s = shapes[k]
        if s.flat:
            bridges[k] = bridge(content, names[k], s, topological, k[7:])
            yield item('translate-' + k, bridges[k],
                       dict(kind='translation', key=k, universal=s.universal, facts=s.literals),
                       'bridge' + k[7:])
        elif spec := projection(terms[k], dictionary, content.properties):
            yield project(content, k, names[k], spec)
        elif s.category == 'guarded':
            guarded = parameter_projection(content, k, names[k], terms[k], dictionary)
            if guarded:
                yield guarded
    with closing(IncrementalSAT(data['variables'], data['clauses'])) as sat:
        for proof, info in parameter_transfers(content, extra, names, shapes, terms, dictionary, sat):
            yield item(f"parameter-{info['source']}-{info['target']}", proof, info)
        for a, b, kind in candidates(shapes, active, sat, content.properties):
            try:
                proof, info = transfer(content, extra, names, shapes, a, b, kind, bridges)
            except ValueError:
                continue
            yield item(f'{kind}-{a}-{b}', proof, info)
    groups = defaultdict(list)
    for k in sorted(data['questions'].keys() & records.keys()):
        groups[fingerprint(terms[k])].append(k)
    for group in groups.values():
        for a, b in combinations(group, 2):
            if a in active or b in active:
                yield item(f'identity-{a}-{b}', f'theorem result : {names[a]} ↔ {names[b]} := Iff.rfl',
                           dict(kind='identity', source=a, target=b))


def verified(pairs, checker):
    """Bind each admitted statement to a successful replay in this run."""
    pairs = list(pairs)
    labels = [cert.label for cert, _ in pairs]
    if len(set(labels)) != len(labels) or set(labels).intersection(checker.files):
        raise ValueError('Duplicate transfer certificate labels')
    checker.check([cert for cert, _ in pairs], 'Transfers')
    return [dict(info, certificate=checker.files[cert.label],
                 **({'lemma': cert.body} if info['kind'] == 'projection' else {}))
            for cert, info in pairs if cert.label in checker.files]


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


def scan(content, extra, data, records, active, checker, *, view=None):
    from .problem_terms import audit_cohort, extract

    terms, probes = extract(view or content, records)
    cohort = set(audit_cohort())
    dictionary = Dictionary({k: v for k, v in probes.items() if k in content.properties})
    categories = {k: dictionary.describe(terms[k]).category for k in sorted(cohort & terms.keys())}
    items = verified(proposals(content, extra, data, records, terms, probes, active, view=view), checker)
    errors = {k: v for k, v in checker.errors.items() if v['file'].startswith(('Transfers', 'Dictionary', 'Constructions'))}
    return dict(items=items, errors=errors, categories=categories,
                cohort=coverage(items, records, cohort))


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
