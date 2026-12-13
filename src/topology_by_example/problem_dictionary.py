"""Checked local vocabulary for reasoning about catalogue-only predicates.

Each entry is an equivalence on the *same* Type and topology. Its conjuncts
can be negative. Both projections and the converse have to elaborate before
the clauses become available. These aliases never become grid properties.
"""
from __future__ import annotations

from dataclasses import dataclass, replace
from pathlib import Path

from .content import Property
from .content_lean import _lit
from .harvesting import CATALOGUE_IMPORTS, certificate
from .reconstruction import Rule


@dataclass(frozen=True)
class Definition:
    name: str
    conditions: tuple[str, ...]
    proof: str

    @property
    def atom(self):
        return '@' + self.name

    @property
    def facts(self):
        return tuple((p.removeprefix('~'), not p.startswith('~')) for p in self.conditions)

    def rules(self, content):
        """Generate directional rules from a single typed equivalence."""
        whole = (self.atom, True)
        rhs = ' ∧ '.join('(' + _lit(content, *lit, 'X') + ')' for lit in self.facts)
        equiv = f"by\n  have eqv : {self.name} X ↔ {rhs} := " + self.proof.replace('\n', '\n  ')
        def rule(premises, conclusion, direction, term):
            return Rule('dictionary/' + self.name + '/' + direction, premises, conclusion,
                        equiv + '\n  exact ' + term, CATALOGUE_IMPORTS, 'dictionary', True)
        for i, lit in enumerate(self.facts):
            path = '.2' * i + ('.1' if i < len(self.facts) - 1 else '')
            yield rule((whole,), lit, str(i), '(eqv.mp h0)' + path)
        args = ', '.join(f'h{i}' for i in range(len(self.facts)))
        yield rule(self.facts, whole, 'intro', 'eqv.mpr ' + ('⟨' + args + '⟩' if len(self.facts) > 1 else args))


OP = 'TopologyByExample.OpenProblems.'
DEFINITIONS = (
    Definition(OP + 'IsHomogeneousSpace', ('homogeneous',), '⟨fun h => ⟨h⟩, fun h => h.out⟩'),
    Definition(OP + 'IsCountablyDenseHomogeneous', ('separable', 'countable-dense-homogeneous'),
               '⟨fun h => ⟨h.1, ⟨h.2⟩⟩, fun h => ⟨h.1, h.2.out⟩⟩'),
    Definition(OP + 'IsDowkerSpace', ('normal', 't1', '~countably-paracompact'), 'Iff.rfl'),
    Definition('TopologyByExample.CardinalityAtMostContinuum', ('cardinality-at-most-c',), 'Iff.rfl'),
    Definition('T35Space', ('completely-regular', 't1'), """by
  constructor
  · intro h
    exact ⟨inferInstance, inferInstance⟩
  · rintro ⟨hc, ht⟩
    exact { toT0Space := inferInstance, toCompletelyRegularSpace := hc }"""),
    Definition(OP + 'IsMetricContinuum', ('@Nontrivial', 'compact', 'connected', 't2', 'metrizable'), """by
  constructor
  · rintro ⟨⟨hn, hk, hc, ht⟩, hm⟩
    exact ⟨hn, hk, inferInstance, ht, hm⟩
  · rintro ⟨hn, hk, hc, ht, hm⟩
    exact ⟨⟨hn, hk, { toPreconnectedSpace := hc, toNonempty := inferInstance }, ht⟩, hm⟩"""),
)


def vocabulary(content, definitions=DEFINITIONS):
    properties = dict(content.properties)
    for atom in ['@Nontrivial', *(d.atom for d in definitions)]:
        properties[atom] = Property(atom, atom[1:], (), {}, atom[1:] + ' X', '', Path(__file__), role='secondary')
    return replace(content, properties=properties)


def check_dictionary(content, checker, definitions=DEFINITIONS):
    view = vocabulary(content, definitions)
    groups = {d: [(r, certificate(view, r)) for r in d.rules(view)] for d in definitions}
    checker.check([c for group in groups.values() for _, c in group], 'Dictionary')
    accepted, rules, proofs = [], [], {}
    for d, group in groups.items():
        if all(c.label in checker.files for _, c in group):
            accepted.append(d)
            for rule, cert in group:
                proofs[rule.source] = checker.files[cert.label]
                rules.append(rule)
    return vocabulary(content, accepted), rules, proofs


def extend(data, rules, proofs, properties=()):
    """Insert verified definitional clauses and refresh existing carriers.

    The old variables and clauses keep their numbers. As a conservative
    vocabulary extension, only new coordinates need to be queried.
    """
    from contextlib import closing
    from .discovery import IncrementalSAT

    variables = dict(data['variables'])
    for prop in sorted(properties):
        if prop.startswith('@') and prop not in variables:
            variables[prop] = max(variables.values(), default=0) + 1
    clauses = set(map(tuple, data['clauses']))
    for rule in rules:
        if rule.source not in proofs:
            raise ValueError(f'Missing certificate for {rule.source}')
        for prop, _ in rule.forbidden:
            if prop.startswith('@') and prop not in variables:
                variables[prop] = max(variables.values(), default=0) + 1
        clauses.add(tuple(sorted(-variables[p] if yes else variables[p] for p, yes in rule.forbidden)))
    new = sorted(variables.keys() - data['variables'].keys())
    result = dict(data, variables=variables, clauses=sorted(clauses), dictionary=proofs)
    with closing(IncrementalSAT(variables, clauses)) as sat:
        for group in ('profiles', 'guarded'):
            result[group] = {k: sorted(sat.closure(tuple(map(tuple, facts)), new))
                             for k, facts in data[group].items()}
    return result
