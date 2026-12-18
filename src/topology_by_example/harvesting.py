"""Extract candidate implications for research. Only checked catalogue claims supply premises."""
from __future__ import annotations

from collections import defaultdict, deque
from contextlib import closing
import re

from . import REPO_ROOT
from .frontier import Theory
from .lean_index import LeanIndex, harvest_implications
from .reconstruction import Rule, catalogue_targets, opposite, solution_module
from .relational import implications

LEAN = REPO_ROOT / 'lean'
CARDINALS = 'TopologyByExample.Cardinals.Inequalities'
BRIDGES = dict(card='countable', density='separable', weight='second-countable',
               character='first-countable', cellularity='countable-chain-condition',
               tightness='countable-tightness', lindelofDegree='lindelof',
               hereditaryDensity='hereditarily-separable', hereditaryLindelof='hereditarily-lindelof',
               extent='countable-extent')
CARDINAL_MODULES = (CARDINALS, 'TopologyByExample.Cardinals.CountableExtent')
BOUNDS = dict(card='cardinality-at-most-c', weight='weight-at-most-c')


GUARDS = {'T0Space': 't0', 'T1Space': 't1', 'T2Space': 't2', 'RegularSpace': 'regular'}
_CARD_HEADER = (r'^theorem (\w+) \(X : Type u\) \[TopologicalSpace X\]\s*'
                r'(?:\[(T[012]Space|RegularSpace) X\]\s*)?:\s+')


def _nonlinear_bounds(source):
    """Specialize maxima and powers at the two cutoffs represented in content."""
    for lemma, guard, out, left, right in re.findall(
            _CARD_HEADER + r'(\w+) X ≤ max \((\w+) X\) \((\w+) X\) :=', source, re.M):
        if out not in BOUNDS or left not in BRIDGES or right not in BRIDGES:
            continue
        for continuum in (False, True):
            table = BOUNDS if continuum else BRIDGES
            premises = [(GUARDS[guard], True)] if guard else []
            premises.extend((table.get(key, BRIDGES[key]), True) for key in (left, right))
            if len(set(premises)) != len(premises) or (table[out], True) in premises:
                continue
            yield Rule(lemma, tuple(premises), (table[out], True), lemma, CARDINAL_MODULES, 'cardinal')

    power = r'\(2 : Cardinal\.\{u\}\) \^ '
    for lemma, guard, out, one, two in re.findall(
            _CARD_HEADER + rf'(\w+) X ≤ {power}(?:(\w+) X|\({power}(\w+) X\)) :=', source, re.M):
        key = one or two
        if out not in BOUNDS or key not in BRIDGES:
            continue
        guards = ((GUARDS[guard], True),) if guard else ()
        for large in (False, True):
            if large and (out != 'card' or (one and key not in BOUNDS)):
                continue
            if not large and two:
                continue
            premise = BOUNDS[key] if large and one else BRIDGES[key]
            result = 'cardinality-at-most-2-to-c' if large else BOUNDS[out]
            yield Rule(lemma, guards + ((premise, True),), (result, True), lemma,
                       CARDINAL_MODULES, 'cardinal')


def cardinal_rules(source):
    """Retain incomparable guard sets, dropping cycles and strictly stronger paths."""
    graph = defaultdict(list)
    for lemma, guard, a, b in re.findall(_CARD_HEADER + r'(\w+) X ≤ (\w+) X :=', source, re.M):
        graph[b].append((a, lemma, GUARDS.get(guard)))
    for start, prop in BRIDGES.items():
        queue = deque([(start, (), frozenset())])
        paths = defaultdict(dict)
        while queue:
            b, path, guards = queue.popleft()
            if any(old <= guards for old in paths[b]):
                continue
            paths[b] = {old: steps for old, steps in paths[b].items() if not guards < old}
            paths[b][guards] = path
            for a, lemma, guard in graph[b]:
                queue.append((a, (*path, lemma),
                              guards | {guard} if guard else guards))
        for a, alternatives in paths.items():
            if a == start or a not in BRIDGES:
                continue
            for guards, path in alternatives.items():
                premises = ((prop, True),) + tuple((g, True) for g in sorted(guards))
                yield Rule(' / '.join(path), premises, (BRIDGES[a], True),
                           ' / '.join(path), CARDINAL_MODULES, 'cardinal')
    yield from _nonlinear_bounds(source)

    # Require the exact shape of the binders. Any extra premise needs an adapter.
    for lemma, guard, args, output in re.findall(
            r'^theorem (\w+)( \[T[012]Space X\])?\s+((?:\(\w+ : \w+ X ≤ '
            r'\((?:ℵ₀|𝔠) : Cardinal\.\{u\}\)\)\s*)+) ?:'
            r'\s+(\w+) X ≤ \(𝔠 : Cardinal\.\{u\}\) :=', source, re.M):
        inputs = re.findall(r'\(\w+ : (\w+) X ≤ \((ℵ₀|𝔠) :', args)
        if output not in BOUNDS or any(a not in BRIDGES for a, _ in inputs):
            continue
        premises = [(guard[2:4].lower(), True)] if guard else []
        premises.extend((BRIDGES[a], True) for a, _ in inputs)
        yield Rule(lemma, tuple(premises), (BOUNDS[output], True),
                   lemma, CARDINAL_MODULES, 'cardinal')


def exclusion_rule(key, row, declaration, module):
    """Orient a disproof as one implication. Preserve the existential binder order."""
    *premises, last = row
    return Rule(key, tuple(premises), opposite(last), declaration, (module,), 'exclusion', small_only=True)


def exclusion_candidates(content, index, targets=None):
    rows, _, records, _ = targets or catalogue_targets(content)
    modules = defaultdict(set)
    for d in index.declarations:
        if d.visibility == 'public':
            modules[d.name].add(d.module)
    for key, row in sorted(rows.items()):
        if key in records and records[key].resolution == 'disproved':
            decl = records[key].lean_declaration
            module = next(iter(modules[decl])) if len(modules[decl]) == 1 else solution_module(decl)
            yield exclusion_rule(key, row, decl, module)


def candidates(content, cache_path, *, index=None, targets=None):
    index = index or LeanIndex.build(cache_path=cache_path)
    proposals = []
    skipped = []
    for item in harvest_implications(index, content=content, tiers=('canonical',)):
        if item.has_sorry or item.pinned_type0 or item.unmapped_assumptions:
            skipped.append(item.to_dict())
            continue
        proposals.append(Rule(item.decl_name, item.hypotheses, item.conclusion,
                              item.decl_name, (item.module,), 'signature'))
    proposals.extend(exclusion_candidates(content, index, targets))
    proposals.extend(cardinal_rules((LEAN / 'TopologyByExample/Cardinals/Inequalities.lean').read_text()))
    proposals.extend(Rule(r.source, r.premises, r.conclusion, r.source, r.imports, 'relation')
                     for r in implications())
    with closing(Theory(content)) as theory:
        redundant = [r for r in proposals if not theory.consistent(r.forbidden)]
    return proposals, redundant, skipped
