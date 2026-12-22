"""Necessary conditions for witnesses, including topological group witnesses.

A projection can rule out a witness but cannot construct one. Projection
proofs quantify over the actual operation and topology. Only facts independent
of the operation are passed to the ordinary space calculus.
"""
from __future__ import annotations

from .problem_parameters import specialise, split_prefix
from .problem_terms import head, lower, quantifier, space_body

GROUPABLE = 'admits-topological-group-structure'


def group_body(term):
    binder = head(term)
    for expected in ('Type', ['Group', 0], ['TopologicalSpace', 1]):
        if head(term) != binder:
            return None
        domain, term = quantifier(term)
        if domain != expected:
            return None
    # Leave the group compatibility proof in the spine as input 0.
    if head(term) == ('all' if binder == 'all' else 'And') and term[1] == ['IsTopologicalGroup', 2, 0, 1]:
        return term
    return None


def projection(term, dictionary, properties):
    """Return proof input positions for the ambient conditions of one goal."""
    body = group_body(term)
    group = body is not None
    if not group:
        body = space_body(term)
        if body is None:
            return None
    universal = head(term) == 'all'
    facts = {}
    count = 0
    while True:
        try:
            current = lower(body, count) if universal else body
            if group:
                current = lower(current, 1, depth=1)
            atom = dictionary.literal(current, not universal)
        except ValueError:
            atom = None
        if atom and atom[0] in properties:
            facts.setdefault(atom, count)
            count += 1
            final = atom if universal else None
            break
        if head(body) != ('all' if universal else 'And'):
            final = None
            if not universal:
                count += 1
            break
        if group and count == 0:
            facts[(GROUPABLE, True)] = 0
        else:
            try:
                arg = lower(body[1], count) if universal else body[1]
                if group:
                    arg = lower(arg, 1, depth=1)
                lit = dictionary.literal(arg)
                if lit[0] in properties:
                    facts.setdefault(lit, count)
            except ValueError:
                pass  # Depends on a previous assumption or on the operation.
        count += 1
        body = body[2]
    if not facts:
        return None
    return group, universal, facts, count, final


def parameter_projection(content, key, name, term, dictionary):
    domains, body = split_prefix(term)
    if not domains:
        return None
    spec = projection(body, dictionary, content.properties)
    if not spec:
        return None
    if spec[1]:
        # A counterexample to ∀ g, ∀ X, ... supplies its own parameter values.
        return project(content, key, name, spec, prefix=len(domains))
    instance = specialise(domains)
    if instance:
        args, guard = instance
        return project(content, key, name, spec, instance=args, guard=guard)
    return None


def project(content, key, name, spec, *, prefix=0, instance=(), guard=None):
    group, universal, facts, _, _ = spec
    return dict(key=key, kind='projection', universal=universal, group=group, facts=list(facts),
                parameters=prefix, instance=list(instance), requires=guard)
