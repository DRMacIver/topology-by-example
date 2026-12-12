from hashlib import sha256

import pytest

from topology_by_example.problem_terms import Dictionary, audit_cohort, lower


def exists(domain, body):
    return ['Exists', domain, ['lam', domain, body]]


def forall(domain, body):
    return ['all', domain, body, 'explicit']


def space(body, binder=exists):
    return binder('Type', binder(['TopologicalSpace', 0], body))


P = ['P', 1, 0]
Q = ['Q', 1, 0]
D = Dictionary({'p': space(P), 'both': space(['And', P, Q])})


def test_cohort():
    ids = list(audit_cohort())
    assert len(set(ids)) == len(ids) == 3903
    assert sha256('\n'.join(ids).encode()).hexdigest() == (
        'c53717005a55be35c2462bc3157c9677e2186d242a04e08c61b95debc036dec8')


def test_dictionary_precedes_decomposition_and_preserves_signs():
    assert D.describe(space(['And', P, Q])).literals == (('both', True),)
    s = D.describe(space(['And', P, ['Not', Q]]))
    assert s.flat and s.category == 'one gap'
    assert s.literals == (('p', True), ('@Q', False))
    s = D.describe(space(forall(P, ['Not', ['Q', 2, 1]]), forall))
    assert s.universal and s.literals == (('p', True), ('@Q', True))


def test_nested_binders_and_dependent_residuals():
    inner = forall(['Set', 2], ['R', 3, 2, 0])
    assert lower(inner, 1) == forall(['Set', 1], ['R', 2, 1, 0])
    with pytest.raises(ValueError, match='Dependent'):
        lower(forall('Nat', ['R', 1, 0]), 1)
    dependent = forall(['Set', 1], ['R', 2, 1, 0])
    s = D.describe(space(forall(P, inner), forall))
    t = D.describe(space(dependent, forall))
    assert not s.flat and s.literals[1:] == t.literals
    assert t.literals[0][0].startswith('$') and not t.literals[0][1]


def test_do_not_confuse_carriers_or_forget_guards():
    assert D.describe(forall('CH', space(P))).category == 'guarded'
    assert D.describe(forall('Type', forall(['Group', 0], P))).category == 'algebra'
    assert D.describe(forall('Type', forall('Type', P))).category == 'multi-type'
    assert D.describe(space(['P', 0, 1])).category == 'complex single prefix'
    assert D.describe(exists('U', forall('H', space(P)))).category == 'other type'
