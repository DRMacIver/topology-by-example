"""Fixed-point reasoning about answers, witnesses and single-carrier clauses.

Only the Lean replay layer can certify an answer. A hypothetical run starts
from a fresh copy of the snapshot and never writes back to discovery.
"""
from __future__ import annotations

from collections import defaultdict, deque
from contextlib import closing
from dataclasses import dataclass
from itertools import combinations

from .content import Literal
from .discovery import IncrementalSAT, Support, join, signed
from .problem_links import graph_from_checked, negate, paths, path_to
from .reconstruction import opposite


@dataclass(frozen=True)
class Question:
    """A statement about a particular carrier, an existential, or an opaque proposition."""
    key: str
    facts: tuple[Literal, ...] = ()
    carrier: str | None = None
    counterexample: bool = False
    necessary_only: bool = False

    def __post_init__(self):
        if (self.counterexample or self.necessary_only) and (self.carrier is not None or not self.facts):
            raise ValueError('A counterexample requires a witness profile')
        if self.carrier is not None and len(self.facts) != 1:
            raise ValueError('A cell requires exactly one literal')

    @property
    def kind(self):
        if self.carrier is not None:
            return 'cell'
        if self.necessary_only:
            return 'projection'
        return 'existence' if self.facts else 'opaque'


def clause(variables, forbidden):
    return tuple(sorted(-variables[p] if yes else variables[p] for p, yes in forbidden))


def answer_id(key, yes):
    return key if yes else negate(key)


def untag(answer):
    return answer.removeprefix('~')


@dataclass
class Closure:
    answers: dict
    profiles: dict
    clauses: set
    rounds: int

    def delta(self, baseline):
        return {k: self.answers[k] for k in sorted(self.answers.keys() - baseline.answers.keys())}


class Engine:
    def __init__(self, variables, clauses, profiles, questions, graph, known=(), guarded=None, consistency=()):
        self.variables = variables
        self.properties = [p for p in variables if not p.startswith('?')]
        self.clauses = {tuple(c) for c in clauses}
        self.profiles = {k: frozenset(map(tuple, v)) for k, v in profiles.items()}
        self.questions = {q.key: q for q in questions}
        self.graph = graph
        self.known = sorted(known)
        self.guarded = {k: frozenset(map(tuple, v)) for k, v in (guarded or {}).items()}
        self.consistency = set(consistency)
        self.screen = Support(self.guarded)
        self.conditional_witnesses = {q.key: next(self.screen.members(bits)) for q in self.questions.values()
                            if q.kind == 'existence'
                            and (bits := self.screen.containing(q.facts))}
        self.conditional = {k: v for k, v in self.conditional_witnesses.items() if k in self.consistency}

    @classmethod
    def load(cls, data):
        questions = [Question(k, tuple(map(tuple, v['facts'])), v.get('carrier'),
                              v.get('counterexample', False), v.get('necessary_only', False))
                     for k, v in data['questions'].items()]
        return cls(data['variables'], data['clauses'], data['profiles'], questions,
                   graph_from_checked(data['links']), data['known'],
                   data['guarded'], data['consistency'])

    def close(self, *, assume=(), forbidden=(), witness=(), preclosed=False):
        """Alternate exact SAT closure with propagation of signed answers.

        A positive existential creates its own carrier. A negative one
        forbids that entire conjunction on every carrier. Only a named cell
        can refine the facts on an already designated carrier directly.
        """
        clauses = self.clauses.copy()
        sources = self.profiles.copy()
        if forbidden:
            if bits := self.screen.containing(forbidden):
                raise ValueError('Conditional counterexample: ' + next(self.screen.members(bits)))
            clauses.add(clause(self.variables, forbidden))
        if witness:
            sources['$witness'] = frozenset(witness)
        answers = {}
        pending = deque()

        def learn(answer, reason, apply=True):
            if negate(answer) in answers:
                raise ValueError(f'Inconsistent answers for {untag(answer)}')
            if answer not in answers:
                answers[answer] = reason
                pending.append((answer, apply))

        for a in self.known:
            learn(a, dict(record=a))
        for a in assume:
            if untag(a) not in self.questions:
                raise ValueError(f'Unknown question: {a}')
            learn(a, dict(assumption=a))
        for a in sorted(self.graph):
            parents = paths(self.graph, a)
            if negate(a) in parents:
                learn(negate(a), dict(contradiction=path_to(parents, negate(a))))

        rounds = 0
        refresh_all = not preclosed or bool(forbidden)
        modified = {'$witness'} if witness else set()
        while True:
            while pending:
                a, apply = pending.popleft()
                for b in sorted(self.graph.get(a, ())):
                    learn(b, dict(via=a))
                q = self.questions.get(untag(a))
                if not apply or q is None or q.kind == 'opaque':
                    continue
                if q.carrier is not None:
                    lit, = q.facts
                    fact = lit if a == q.key else opposite(lit)
                    if fact not in sources[q.carrier]:
                        sources[q.carrier] = sources[q.carrier] | {fact}
                        modified.add(q.carrier)
                elif (a == q.key) != q.counterexample:
                    # Never combine two different existential witnesses.
                    if q.key not in sources:
                        sources[q.key] = frozenset(q.facts)
                        modified.add(q.key)
                elif not q.necessary_only:
                    c = clause(self.variables, q.facts)
                    if c not in clauses:
                        clauses.add(c)
                        refresh_all = True
            if rounds and not refresh_all and not modified:
                return Closure(answers, sources, clauses, rounds)
            rounds += 1
            with closing(IncrementalSAT(self.variables, clauses)) as sat:
                if sat.model(()) is None:
                    raise ValueError('Inconsistent theory')
                if refresh_all or modified:
                    for key in sources if refresh_all else sorted(modified):
                        facts = sources[key]
                        try:
                            sources[key] = frozenset(sat.closure(facts, self.properties))
                        except ValueError as exc:
                            raise ValueError(f'Contradiction on {key}') from exc
                refresh_all = False
                modified.clear()
                index = Support(sources)
                for q in self.questions.values():
                    if q.carrier is not None:
                        lit, = q.facts
                        for yes, fact in ((True, lit), (False, opposite(lit))):
                            if fact in sources[q.carrier]:
                                learn(answer_id(q.key, yes), dict(carrier=q.carrier, fact=fact), False)
                    elif q.facts:
                        if sat.model(q.facts) is None:
                            learn(answer_id(q.key, q.counterexample), dict(exclusion=q.facts), False)
                        elif not q.necessary_only and (bits := index.containing(q.facts)):
                            learn(answer_id(q.key, not q.counterexample), dict(witness=next(index.members(bits))), False)

    def open_rows(self, baseline):
        return {k: q.facts for k, q in self.questions.items()
                if q.kind == 'existence' and k not in self.conditional
                and k not in baseline.answers and negate(k) not in baseline.answers}

    def obligations(self, baseline, gaps):
        """Close each single-carrier strengthening before measuring its impact."""
        guarded = defaultdict(set)
        for label, facts in self.guarded.items():
            key = label.partition(' assuming ')[0]
            guarded[key].update(facts)
        targets = self.open_rows(baseline)
        trials = {}
        if gaps is None:
            # Wait until all checked translations and profile extensions
            # have landed. A projection cannot be filled by a near-witness.
            _, gaps = join(baseline.profiles, targets, self.properties)
        with closing(IncrementalSAT(self.variables, baseline.clauses)) as sat:
            for i, gap in enumerate(gaps):
                key, lit = gap['source'], tuple(gap['missing'])
                facts = baseline.profiles[key]
                if lit[0].startswith('@'):
                    continue
                if lit in facts or opposite(lit) in facts or opposite(lit) in guarded[key]:
                    continue
                trials[i] = sat.closure(facts | {lit}, self.properties)
        support = Support(trials)
        gains = defaultdict(list)
        for q, facts in sorted(targets.items()):
            for i in support.members(support.containing(facts)):
                gains[i].append(q)
        result = []
        for i, goals in gains.items():
            gap = gaps[i]
            extra = sorted(set(goals) - set(gap['goals']))
            result.append(dict(gap, goals=goals, indirect=extra))
        return sorted(result, key=lambda item: (-len(item['goals']), item['source'], item['missing']))

    def conjectures(self, baseline, *, width=3, limit=12, hubs=(), classes=None):
        """Rank minimal absent conjunctions drawn from open catalogue rows.

        For consistent G, adding ¬C excludes G iff G entails every literal
        of C. The very same criterion screens all existing sources. Ranking
        counts distinct equivalence classes including signed transfers.
        """
        if not limit:
            return []
        rows = {k: v for k, v in self.open_rows(baseline).items() if '/' not in k}
        rows.update({k: q.facts for k, q in self.questions.items() if q.necessary_only
                     and k not in baseline.answers and negate(k) not in baseline.answers})
        with closing(IncrementalSAT(self.variables, baseline.clauses)) as sat:
            targets = Support({k: sat.closure(v, self.properties) for k, v in rows.items()})
        known = Support({**baseline.profiles, **self.guarded})
        candidates = {c for facts in rows.values() for n in range(1, width + 1)
                      for c in combinations(sorted({lit for lit in facts if not lit[0].startswith('@')}), n)}
        groups = defaultdict(list)
        for c in sorted(candidates, key=lambda t: (len(t), t)):
            if known.containing(c):
                continue
            # Every immediate weakening has a known counterexample.
            if any(not known.containing(c[:i] + c[i+1:]) for i in range(len(c))):
                continue
            hits = targets.containing(c)
            if hits:
                groups[hits].append(c)
        by_id = {h['id']: h for h in hubs}
        classes = classes or {}
        impact = {}
        for mask in groups:
            answers = set()
            for key in targets.members(mask):
                yes = self.questions[key].counterexample
                answers.add(answer_id(key, yes))
                answers.update(by_id.get(key, {}).get('if_proved' if yes else 'if_disproved', {}))
            distinct = {classes.get(untag(a), untag(a)) for a in answers}
            impact[mask] = dict(answers=sorted(answers), distinct_questions=len(distinct))
        ranked = sorted(groups, key=lambda b: (-impact[b]['distinct_questions'], len(groups[b][0]), groups[b][0]))
        result = []
        for mask in ranked[:limit]:
            first, *others = groups[mask]
            result.append(dict(forbid=list(map(signed, first)), goals=list(targets.members(mask)), **impact[mask],
                               alternatives=[list(map(signed, c)) for c in others],
                               counterexamples_to_weaker=[
                                   dict(drop=signed(lit), source=next(known.members(
                                       known.containing(first[:i] + first[i+1:]))))
                                   for i, lit in enumerate(first)]))
        return result


def guarded_profiles(view, variables, clauses):
    """Keep conditional evidence separate. It can veto a conjecture, never seed ZFC."""
    from .construction_queries import parse_recipe
    from .content import consistency_covered, evaluate, space_requirements
    from .neighborhood import _row_bool_map
    from .recipe_validation import validate_recipe

    inputs = {(e.recipe, tuple(sorted(e.axioms))) for s in view.slices.values() if s.sparse
              for e in s.sparse.conditional_recipes}
    for sid, sp in view.spaces.items():
        if not sp.lean:
            continue
        required = set(space_requirements(view, sid))
        if required:
            inputs.add((sid, tuple(sorted(required))))
        for value in sp.values.values():
            for case in value.cases:
                inputs.add((sid, tuple(sorted(required.union(case.axioms)))))
    result = {}
    with closing(IncrementalSAT(variables, clauses)) as sat:
        for key, axioms in sorted(inputs):
            if not axioms or not consistency_covered(view, axioms):
                continue
            expr = parse_recipe(key)
            validate_recipe(view, expr, axioms)
            row = evaluate(view, expr, axioms)
            if row.contradictions:
                raise ValueError(f'Inconsistent conditional source: {key}, {axioms}')
            facts = set(_row_bool_map(row).items())
            label = key + ' assuming ' + ','.join(axioms)
            result[label] = sorted(sat.closure(facts, view.properties))
    return result


def snapshot(variables, clauses, profiles, goals, cells, names, records, links, guarded, consistency):
    """Keep proof inputs portable and distinguish opaque problems from empty rows."""
    questions = {k: dict(facts=sorted(facts)) for k, facts in goals.items()}
    questions.update({k: dict(carrier=sid, facts=[(p, True)]) for k, (sid, p) in cells.items()})
    known = []
    for k in names:
        if k in records:
            resolution = records[k].resolution
            if resolution in ('proved', 'disproved'):
                known.append(answer_id(k, resolution == 'proved'))
        else:
            questions.setdefault(k, dict(facts=[]))
    return dict(variables=variables, clauses=sorted(clauses), profiles=profiles, questions=questions,
                links=links, known=sorted(known), guarded=guarded, consistency=sorted(consistency),
                without_direction=sorted(k for k in records if k not in known and negate(k) not in known))


def guidance(data, *, limit=12, gaps=()):
    from .problem_links import consequences

    engine = Engine.load(data)
    baseline = engine.close(preclosed=True)
    records = dict.fromkeys(data['without_direction'], 'other')
    records.update(dict.fromkeys(engine.conditional, 'conditional'))
    records.update({untag(k): 'disproved' if k.startswith('~') else 'proved' for k in baseline.answers})
    links = consequences(data['links'], records)
    hubs = [hub for hub in links['hubs'] if hub['if_proved'] or hub['if_disproved']]
    for hub in hubs:
        hub['equivalent_to'] = sorted(a for a in hub['if_proved'] if negate(a) in hub['if_disproved'])
        if hub['id'] in engine.conditional_witnesses:
            hub['conditional_witness'] = engine.conditional_witnesses[hub['id']]
    classes = {h['id']: min([h['id'], *map(untag, h['equivalent_to'])]) for h in hubs}
    for hub in hubs:
        key = hub['id']
        hub['representative'] = classes[key]
        for direction in ('if_proved', 'if_disproved'):
            targets = {classes.get(untag(k), untag(k)) for k in hub[direction]}
            hub[direction + '_distinct'] = len(targets - {classes[key]})
    # A model with a witness rules out an unconditional exclusion as a
    # research strategy. Retain the logical path for either truth value.
    def score(hub):
        yes, no = hub['if_proved_distinct'], hub['if_disproved_distinct']
        if 'conditional_witness' in hub:
            if engine.questions[hub['id']].counterexample:
                yes = 0
            else:
                no = 0
        return (-max(yes, no), -min(yes, no), hub['id'])
    hubs.sort(key=score)
    connected = {k['id'] for k in hubs}
    coverage = defaultdict(list)
    for key, q in sorted(engine.questions.items()):
        kind = 'study' if '/' in key else q.kind
        if (key in engine.consistency and 'model_context' not in data
                and key in data.get('model_questions', {}) and data['model_questions'][key]['facts']):
            kind = 'model_only'
        if q.counterexample and not q.necessary_only:
            kind = 'counterexample'
        if kind == 'opaque' and key in connected:
            kind = 'links_only'
        coverage[kind].append(key)
    obligations = engine.obligations(baseline, gaps)
    for gap in obligations:
        gap['answers'] = [answer_id(k, not engine.questions[k].counterexample) for k in gap['goals']]
        gap['distinct_questions'] = len({classes.get(k, k) for k in gap['goals']})
    obligations.sort(key=lambda item: -item['distinct_questions'])
    return dict(coverage=dict(coverage), rounds=baseline.rounds, hubs=hubs,
                obligations=obligations,
                conditional_matches=engine.conditional, guarded_profiles=len(engine.guarded),
                derived={k: baseline.answers[k] for k in sorted(baseline.answers.keys() - set(engine.known))},
                conjectures=engine.conjectures(baseline, limit=limit, hubs=hubs, classes=classes))
