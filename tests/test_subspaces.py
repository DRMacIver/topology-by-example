"""Subspace experiment invariants, without loading the space inventory."""
import sys
from collections import defaultdict
from contextlib import closing
from io import StringIO
from pathlib import Path

from topology_by_example.pair_coverage import Theory

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
import subspaces as sub


def test_two_copies_and_relations():
    names = sorted(p.stem for p in (ROOT / 'content/properties').glob('*.md'))
    variables = {p: i for i, p in enumerate([*names, '?local'], 1)}
    rules = [('guard', [-variables['?local'], variables['compact']])]
    with closing(sub.doubled(variables, rules)) as theory:
        def possible(*signs):
            return theory.solver.solve(assumptions=theory.encode(
                (p.lstrip('~'), not p.startswith('~')) for p in signs))

        assert not possible('X.t2', '~Y.t2')
        assert possible('~X.t2', 'Y.t2')
        assert possible('X.?local', '~Y.compact')
        assert not possible('X.compact', 'closed', '~Y.compact')
        assert not possible('dense', 'compact-closure', '~X.compact')
        assert not possible('~proper', 'Y.connected', '~X.connected')
        assert possible('dense', 'nowhere-dense', 'X.empty-space-property')
        assert not possible('dense', 'nowhere-dense', '~X.empty-space-property')
        assert not possible('dense', 'locally-closed', '~open')
        assert possible('nowhere-dense', '~locally-closed')


def test_partial_packing_and_hidden_bits():
    rows = [('a', {1}), ('b', {2}), ('c', {-1, 2}), ('d', {1, -2})]
    support = sub.index_rows(rows, {1, 2})
    assert sub.distinct(rows, {1, 2}, support) == 2
    assert sub.distinct(rows, {2}, support) == 2
    with closing(Theory({'a': 1, 'b': 2, 'hidden': 3}, [('h', [-1, 3]), ('b', [-3, 2])])) as t:
        assert sub.projected_count(t, {1, 2}) == 3


def test_mixed_only_and_diagonal():
    names = ['X.a', 'X.b', 'Y.a', 'proper']
    variables = dict(zip(names, range(1, 5)))
    with closing(Theory(variables, [('hereditary', [-1, 3]), ('equal', [4, -3, 1])])) as t:
        report = StringIO()
        counts, conflicts = sub.survey(t, names, [], defaultdict(int), report)
        assert sum(counts['XY'].values()) == 8
        assert counts['XY']['excluded'] == 1
        assert counts['XY']['gap'] == 1
        assert counts['XY']['diagonal-gap'] == 6
        assert sub.block_bound(set(variables.values()), conflicts) == 12
        assert 'X.a\tX.b' not in report.getvalue()
