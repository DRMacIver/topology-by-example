"""Mine candidate profiles from elaborated catalogue definitions.

Bound variables are de Bruijn indices. The index erases universe levels and
binder names, so structural equality here is only a search hint. Every use
for inference requires a Lean proof against the original declaration.
"""
from __future__ import annotations

from dataclasses import dataclass
import json

from .catalogue import claim, modules, run_checks
from .mathlib_crosswalk import LEAN_DIR as LEAN, load_mathlib_crosswalk


def extract(content, records):
    """Index definitions and property expressions in the same compiled environment."""
    checks = [claim(key, [], None, p["lean_name"]) for key, p in records.items()]
    checks.extend(claim(key, [], "Prop", p.lean) for key, p in content.properties.items())
    imports = [*modules(load_mathlib_crosswalk()), "TopologyByExample.OpenProblems"]
    values = run_checks(checks, imports, "terms")
    if len(values) != len(checks):
        raise ValueError("Incomplete catalogue term extraction")
    probes = {key: values.pop(key) for key in content.properties}
    return values, probes


def head(term):
    if not isinstance(term, list):
        return str(term)
    return term[0] if isinstance(term[0], str) else 'app'


def quantifier(term):
    if head(term) == 'all':
        return term[1], term[2]
    if head(term) == 'Exists' and head(term[2]) == 'lam':
        return term[1], term[2][2]
    return None, None


def lower(term, count, depth=0):
    """Remove unused outer binders, refusing to capture a dependent variable."""
    if isinstance(term, int):
        if term < depth:
            return term
        if term < depth + count:
            raise ValueError('Dependent binder')
        return term - count
    if not isinstance(term, list):
        return term
    binder = head(term) in ('all', 'lam')
    return [lower(child, count, depth + (binder and i == 2))
            for i, child in enumerate(term)]


def space_body(term):
    carrier, inner = quantifier(term)
    topology, body = quantifier(inner)
    if carrier == 'Type' and topology == ['TopologicalSpace', 0] and head(term) == head(inner):
        return body
    return None


def fingerprint(term):
    return json.dumps(term, ensure_ascii=False, separators=(',', ':'))


@dataclass(frozen=True)
class Shape:
    """Literals describe the witness, or a counterexample for a universal."""
    category: str
    universal: bool
    literals: tuple[tuple[str, bool], ...] = ()

    @property
    def flat(self):
        return self.category in ('exact', 'one gap', 'many gaps')


def structure(term):
    """Classify other quantifier spines for specialist search passes."""
    binders = []
    universal_prefix = True
    while True:
        arg, body = quantifier(term)
        if arg is None:
            break
        binders.append(head(arg))
        universal_prefix = universal_prefix and head(term) == 'all'
        if universal_prefix and len(binders) <= 4 and 'Type' not in binders:
            if space_body(body) is not None:
                return 'guarded'
        term = body
    algebra = {'Group', 'CommGroup', 'AddGroup', 'AddCommGroup', 'NormedAddCommGroup',
               'NormedSpace', 'Ring', 'Field', 'Monoid', 'Semigroup'}
    if algebra.intersection(binders):
        return 'algebra'
    if binders.count('Type') >= 2:
        return 'multi-type'
    if {'MetricSpace', 'UniformSpace', 'PseudoMetricSpace'}.intersection(binders):
        return 'metric'
    return 'other type' if 'Type' in binders else 'no type prefix'


class Dictionary:
    """Recognise a property before decomposing its conjunctions or arrows.

    @ denotes a unary predicate applied to the same carrier (and optionally
    topology). $ denotes a whole residual expression in that binding context.
    Neither is a canonical property or may be silently dropped from a goal.
    """

    def __init__(self, probes):
        self.properties = {}
        for key, probe in probes.items():
            body = space_body(probe)
            if body is None:
                raise ValueError(f'Bad property probe for {key}')
            self.properties[fingerprint(body)] = key

    def literal(self, term, sign=True):
        key = fingerprint(term)
        if key in self.properties:
            return self.properties[key], sign
        if head(term) == 'Not':
            return self.literal(term[1], not sign)
        if isinstance(term, list) and isinstance(term[0], str):
            if term[1:] in ([1, 0], [1]):
                return '@' + term[0], sign
        return '$' + key, sign

    def describe(self, term):
        universal = head(term) == 'all'
        body = space_body(term)
        if body is None:
            return Shape(structure(term), universal)
        pieces = []
        if universal:
            while head(body) == 'all' and fingerprint(body) not in self.properties:
                try:
                    rest = lower(body[2], 1)
                except ValueError:
                    break
                pieces.append(self.literal(body[1]))
                body = rest
            pieces.append(self.literal(body, False))
        else:
            # Keep the actual right-associated witness destructuring order.
            while head(body) == 'And' and fingerprint(body) not in self.properties:
                pieces.append(self.literal(body[1]))
                body = body[2]
            pieces.append(self.literal(body))
        gaps = {p for p, _ in pieces if p.startswith('@')}
        category = ('exact', 'one gap', 'many gaps')[min(2, len(gaps))]
        if any(p.startswith('$') for p, _ in pieces):
            category = 'complex single prefix'
        return Shape(category, universal, tuple(pieces))


def audit_cohort():
    """Frozen guidance.coverage.opaque at 3b59270d1, as inclusive ID ranges."""
    text = (LEAN.parent / 'notes/theory-cohort.txt').read_text()
    for token in text.split():
        first, _, last = token.partition('-')
        for i in range(int(first), int(last or first) + 1):
            yield f'TBE-OP-{i:04d}'
