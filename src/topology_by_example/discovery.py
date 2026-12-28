"""Incremental consequence search over signed single-carrier predicates.

State is a performance aid, never a Lean certificate. SAT models are indexed
by the complete assumption set. A saved model survives a theory extension
precisely when it satisfies the added clauses. Unsatisfiable queries survive
all extensions. Removals and vocabulary changes force a fresh computation.
"""
from __future__ import annotations

from collections import defaultdict
from contextlib import closing
from hashlib import sha256
import json
from pathlib import Path
import sqlite3
from typing import Iterable
import zlib

from pysat.solvers import Solver

from .construct import Refutations
from .content import space_requirements, space_row
from .neighborhood import _row_bool_map
from .reconstruction import Rule, catalogue_rows, opposite


def encode(data):
    return json.dumps(data, separators=(',', ':'), sort_keys=True)


def digest(data):
    return sha256(encode(data).encode()).hexdigest()


def signed(lit):
    p, yes = lit
    return ('' if yes else '~') + p


def theory_inputs(content, rules: Iterable[Rule]):
    """Use exactly the same side conditions and induced clauses as construction search."""
    with closing(Refutations(content, ())) as ref:
        variables = dict(ref.variables)
        clauses = {tuple(sorted(c)) for c in ref.clauses.values()}
    for rule in rules:
        clauses.add(tuple(sorted(-variables[p] if yes else variables[p] for p, yes in rule.forbidden)))
    return variables, clauses


class IncrementalSAT:
    """Reuse models across runs and between canonical and expanded theory."""
    def __init__(self, variables, clauses, previous=None):
        self.variables = variables
        self.clauses = set(map(tuple, clauses))
        self.constrained = {abs(i) for clause in self.clauses for i in clause}
        self.solver = Solver(name='g4', bootstrap_with=sorted(self.clauses))
        self.calls = self.hits = 0
        self.cache = {}
        self.previous = {}
        self.added = []
        if previous and previous['variables'] == variables:
            old = {tuple(c) for c in previous['clauses']}
            if old <= self.clauses:
                self.previous = previous['models']
                self.added = [self.masks(c) for c in self.clauses - old]

    @staticmethod
    def masks(clause):
        pos = neg = 0
        for n in clause:
            if n > 0:
                pos |= 1 << n
            else:
                neg |= 1 << -n
        return pos, neg

    def close(self):
        self.solver.delete()

    def snapshot(self):
        return {'variables': self.variables, 'clauses': sorted(self.clauses), 'models': self.cache}

    def model(self, facts):
        query = sorted(self.variables[p] * (1 if yes else -1) for p, yes in facts)
        key = ','.join(map(str, query))
        if key in self.cache:
            return self.cache[key]
        if key in self.previous:
            old = self.previous[key]
            if old is None or all(old & pos or ~old & neg for pos, neg in self.added):
                self.hits += 1
                self.cache[key] = old
                return old
        self.calls += 1
        model = None
        if self.solver.solve(assumptions=query):
            model, _ = self.masks(self.solver.get_model())
        self.cache[key] = model
        return model

    def closure(self, facts, properties):
        """One countermodel can certify many unknown coordinates at once."""
        model = self.model(facts)
        if model is None:
            raise ValueError('Inconsistent source profile')
        fixed = dict(facts)
        varying = 0
        for p in properties:
            # A fresh predicate carried through unchanged has no implications
            # until a clause mentions it. Explicit facts are already in fixed.
            if self.variables[p] not in self.constrained:
                continue
            bit = 1 << self.variables[p]
            if p in fixed or varying & bit:
                continue
            yes = bool(bit & model)
            other = self.model([*facts, (p, not yes)])
            if other is None:
                fixed[p] = yes
            else:
                varying |= model ^ other
        return set(fixed.items())


def inventory(content, catalogue=None):
    rows, records = catalogue or catalogue_rows(content)
    goals = {k: set(v) for k, v in rows.items() if k not in records}
    sources = {k: set(rows[k]) for k, record in records.items() if record.resolution == 'proved'}
    skipped = {}
    for sid, space in sorted(content.spaces.items()):
        requirements = space_requirements(content, sid)
        if requirements or not space.lean:
            skipped[sid] = list(requirements) or ['no carrier']
            continue
        row = space_row(content, sid)
        if row.contradictions:
            raise ValueError(f'{sid}: {row.contradictions}')
        sources[sid] = set(_row_bool_map(row).items())
    for study in content.slices.values():
        if study.sparse is None:
            continue
        data = study.sparse.manifest
        witnessed = {w['pattern'] for w in data['witnesses']}
        ambient = {(p, True) for p in study.ambient}
        for bits in data['candidate_patterns']:
            if bits not in witnessed:
                goals[f'{study.id}/{bits}'] = ambient | {
                    (p, b == '1') for p, b in zip(study.properties, bits, strict=True)}
    return goals, sources, skipped


def study_sources(view):
    """Re-evaluate every unconditional construction used anywhere in the sparse studies."""
    from .construction_queries import parse_recipe
    from .content import evaluate
    from .recipe_validation import validate_recipe
    from .sparse_studies import solution_ids

    sources = {}
    for study in view.slices.values():
        if study.sparse is None:
            continue
        for witness in study.sparse.manifest['witnesses']:
            key = witness['recipe']
            if key in view.spaces or key in sources or solution_ids(key):
                continue
            expr = parse_recipe(key)
            validate_recipe(view, expr)
            row = evaluate(view, expr)
            if row.contradictions:
                raise ValueError(f'Inconsistent study witness {key}: {row.contradictions}')
            sources[key] = set(_row_bool_map(row).items())
    return sources


class Support:
    """Index a set of profiles by literal. Each bit denotes one whole carrier."""
    def __init__(self, profiles):
        self.keys = sorted(profiles)
        self.all = (1 << len(self.keys)) - 1
        self.bits = defaultdict(int)
        for i, key in enumerate(self.keys):
            for lit in profiles[key]:
                self.bits[tuple(lit)] |= 1 << i

    def containing(self, facts):
        bits = self.all
        for lit in facts:
            bits &= self.bits[lit]
            if not bits:
                break
        return bits

    def members(self, bits):
        while bits:
            bit = bits & -bits
            yield self.keys[bit.bit_length() - 1]
            bits ^= bit


def join(profiles, goals, properties):
    """Match all goals and rank one-fact gaps using prefix and suffix intersections."""
    support = Support(profiles)
    matches = {}
    gaps = defaultdict(list)
    for q, goal in sorted(goals.items()):
        literals = sorted(goal)
        prefix = [support.all]
        for lit in literals:
            prefix.append(prefix[-1] & support.bits[lit])
        if prefix[-1]:
            matches[q] = list(support.members(prefix[-1]))
            continue
        suffix = support.all
        for i in reversed(range(len(literals))):
            lit = literals[i]
            possible = prefix[i] & suffix & ~support.bits[opposite(lit)]
            for key in support.members(possible):
                gaps[key, lit].append(q)
            suffix &= support.bits[lit]
            if not suffix:
                break
    ranking = [dict(source=k, missing=l, goals=qs) for (k, l), qs in gaps.items()]
    ranking.sort(key=lambda r: (-len(r['goals']), r['source'], r['missing']))
    return matches, ranking


def solve(content, rules, goals, sources, previous=None):
    variables, clauses = theory_inputs(content, rules)
    with closing(IncrementalSAT(variables, clauses, previous)) as sat:
        excluded = sorted(q for q in goals if sat.model(goals[q]) is None)
        profiles = {}
        for key, facts in sources.items():
            try:
                profiles[key] = sat.closure(facts, content.properties)
            except ValueError as exc:
                raise ValueError(f'Contradiction on {key}') from exc
        return (dict(excluded=excluded, profiles={k: sorted(v) for k, v in profiles.items()}),
                sat.snapshot(), dict(solves=sat.calls, reused=sat.hits))


def changes(old, current):
    """Distinguish withdrawn queries from newly solved ones."""
    prior = old.get('profiles', {})
    profiles = current['profiles']
    def diff(left, right):
        delta = {}
        for key in sorted(left.keys() & right.keys()):
            extra = sorted(set(map(tuple, left[key])) - set(map(tuple, right[key])))
            if extra:
                delta[key] = extra
        return delta
    return dict(added=diff(profiles, prior), lost=diff(prior, profiles),
                new_sources=sorted(profiles.keys() - prior.keys()),
                removed_sources=sorted(prior.keys() - profiles.keys()),
                new_exclusions=sorted(set(current['excluded']) - set(old.get('excluded', []))))


class Store:
    """One atomic snapshot, with a normalized table for research queries."""
    def __init__(self, path: Path):
        path.parent.mkdir(parents=True, exist_ok=True)
        self.db = sqlite3.connect(path, timeout=60)
        self.db.execute('CREATE TABLE IF NOT EXISTS snapshot (key TEXT PRIMARY KEY, payload TEXT, sha TEXT)')
        self.db.execute('CREATE TABLE IF NOT EXISTS gap (source, property, sign, goal, '
                        'PRIMARY KEY(source, property, sign, goal))')

    def close(self):
        self.db.close()

    def get(self, key):
        row = self.db.execute('SELECT payload, sha FROM snapshot WHERE key=?', (key,)).fetchone()
        if not row:
            return None
        payload, checksum = row
        # Existing databases have plain JSON in a TEXT column. SQLite keeps
        # compressed bytes as BLOBs even in that column.
        raw = payload.encode() if isinstance(payload, str) else payload
        if raw is None or sha256(raw).hexdigest() != checksum:
            return None
        return json.loads(payload if isinstance(payload, str) else zlib.decompress(raw))

    def save(self, payloads, ranking):
        with self.db:
            self.db.execute('DELETE FROM snapshot')
            for k, v in payloads.items():
                # The model index for all study recipes exceeds SQLite's
                # default limit of one billion bytes per record as plain JSON.
                payload = zlib.compress(encode(v).encode(), level=1)
                self.db.execute('INSERT INTO snapshot VALUES(?,?,?)',
                                (k, payload, sha256(payload).hexdigest()))
            self.db.execute('DELETE FROM gap')
            self.db.executemany('INSERT INTO gap VALUES(?,?,?,?)',
                                ((r['source'], *r['missing'], q) for r in ranking for q in r['goals']))
