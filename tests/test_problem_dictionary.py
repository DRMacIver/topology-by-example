from types import SimpleNamespace

import pytest

from topology_by_example.problem_dictionary import DEFINITIONS, OP, extend, vocabulary
from topology_by_example.reconstruction import propagate


def test_dowker_negation_cdh_and_continuum_guard():
    # Use only the vocabulary appearing in the six definitions.
    from dataclasses import dataclass

    @dataclass
    class Tiny:
        properties: dict

    original = Tiny({p: SimpleNamespace(lean='P X') for d in DEFINITIONS for p, _ in d.facts
                     if not p.startswith('@')})
    view = vocabulary(original)
    rules = [r for d in DEFINITIONS for r in d.rules(view)]
    assert len(rules) == 20
    assert not any(k.startswith('@') for k in original.properties)
    assert '@' + OP + 'IsDSpace' not in view.properties
    cdh = ('@' + OP + 'IsCountablyDenseHomogeneous', True)
    dense = ('countable-dense-homogeneous', True)
    assert cdh not in propagate(rules, [dense])
    assert cdh in propagate(rules, [dense, ('separable', True)])
    continuum = ('@' + OP + 'IsMetricContinuum', True)
    partial = [('connected', True), ('compact', True), ('t2', True), ('metrizable', True)]
    assert continuum not in propagate(rules, partial)
    assert continuum in propagate(rules, [*partial, ('@Nontrivial', True)])
    dowker = ('@' + OP + 'IsDowkerSpace', True)
    assert ('countably-paracompact', False) in propagate(rules, [dowker])
    data = dict(variables={p: i for i, p in enumerate(original.properties, 1)}, clauses=[],
                profiles={'one': [dense]}, guarded={'one assuming CH': [dense, ('separable', True)]})
    with pytest.raises(ValueError, match='Missing certificate'):
        extend(data, rules, {})
    augmented = extend(data, rules, {r.source: 'proof' for r in rules})
    assert cdh not in augmented['profiles']['one']
    assert cdh in augmented['guarded']['one assuming CH']
    assert data['profiles']['one'] == [dense]
