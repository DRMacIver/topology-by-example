"""Subspace experiment invariants, without loading the space inventory."""
import json
import random
from collections import defaultdict
from contextlib import closing
from io import StringIO
from itertools import product
from pathlib import Path

import pytest

from topology_by_example.pair_coverage import Theory
from topology_by_example.subspaces import REL, bounds, paired_sums, search
from topology_by_example.subspaces.examples import Inclusion, clopen_sum, structural, witnesses
from topology_by_example.subspaces.survey import survey, write_cells, write_refutations, write_rules
from topology_by_example.subspaces.theory import applies, doubled, embedding_rules, qualifiers

ROOT = Path(__file__).resolve().parents[1]


def test_two_copies_and_relations():
    names = sorted(p.stem for p in (ROOT / 'content/properties').glob('*.md'))
    variables = {p: i for i, p in enumerate([*names, '?local'], 1)}
    rules = [('guard', [-variables['?local'], variables['compact']])]
    with closing(doubled(variables, rules)) as theory:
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
        assert not possible('X.r1', 'X.countable-tightness', 'compact-closure',
                            '~Y.countable-pi-character')
        assert possible('X.r1', 'X.countable-tightness', '~Y.countable-pi-character')
        assert not possible('X.corson-compact', 'Y.separable', '~Y.metrizable')
        assert possible('X.corson-compact', '~Y.metrizable')
        assert not possible('X.proximal', 'Y.t1', 'Y.countable-extent', '~Y.countably-paracompact')
        assert possible('X.proximal', 'Y.t1', 'X.countable-extent', '~Y.countably-paracompact')
        assert not possible('X.corson-compact', 'X.scattered', 'Y.normal', '~Y.countably-paracompact')
        assert not possible('X.corson-compact', 'Y.scattered', 'Y.locally-compact', 'Y.normal',
                            '~Y.countably-paracompact')
        assert possible('X.corson-compact', 'Y.scattered', 'X.locally-compact', 'Y.normal',
                        '~Y.countably-paracompact')
        assert not possible('X.has-dispersion-point', 'Y.connected', '~Y.empty-space-property',
                            '~Y.has-dispersion-point')
        assert possible('X.has-dispersion-point', 'Y.connected', 'Y.empty-space-property',
                        '~Y.has-dispersion-point')


def test_partial_packing_and_hidden_bits():
    rows = [('a', {1}), ('b', {2}), ('c', {-1, 2}), ('d', {1, -2})]
    support = bounds.index_rows(rows, {1, 2})
    assert bounds.distinct(rows, {1, 2}, support) == 2
    assert bounds.distinct(rows, {2}, support) == 2
    with closing(Theory({'a': 1, 'b': 2, 'hidden': 3}, [('h', [-1, 3]), ('b', [-3, 2])])) as t:
        assert bounds.projected_count(t, {1, 2}) == 3
        assert bounds.projected_count(t, set()) == 1
    with closing(Theory({'free': 1, 'unused': 2}, [])) as t:
        assert bounds.projected_count(t, {1, 2}) == 4


def test_mixed_only_and_diagonal():
    names = ['X.a', 'X.b', 'Y.a', 'proper']
    variables = dict(zip(names, range(1, 5)))
    with closing(Theory(variables, [('hereditary', [-1, 3]), ('equal', [4, -3, 1])])) as t:
        report = StringIO()
        excluded = []
        counts, conflicts = survey(t, names, [], defaultdict(int), report, exclusions=excluded)
        assert sum(counts['XY'].values()) == 8
        assert counts['XY']['excluded'] == 1
        assert counts['XY']['gap'] == 1
        assert counts['XY']['diagonal-gap'] == 4
        assert counts['XY']['inherited-gap'] == 2
        assert bounds.block_bound(set(variables.values()), conflicts) == 12
        assert 'X.a\tX.b' not in report.getvalue()
        rules, proofs = StringIO(), StringIO()
        write_rules(rules, t)
        write_refutations(proofs, t, iter(excluded))
        assert 'hereditary\t~X.a Y.a' in rules.getvalue()
        assert 'X.a\t~Y.a\t' in proofs.getvalue() and 'hereditary' in proofs.getvalue()
        with pytest.raises(ValueError, match='reproduce'):
            write_refutations(StringIO(), t, [(('X.a', True), ('Y.a', True))])


def test_embedding_directions_and_hypotheses():
    rule = dict(id='r', relation='embeds', premise_prop='p', conclusion_prop='q',
                guards=[('source', 's', False), ('target', 't', True)],
                embed_quals=dict(open=False, closed=True, not_dense=True))
    assert list(embedding_rules([rule])) == [('r', ['closed', '~dense', '~Y.s', 'X.t', 'X.p'],
                                               'Y.q')]
    assert list(embedding_rules([dict(rule, embedding_forward=True)])) == [
        ('r', ['closed', '~dense', '~Y.s', 'X.t', 'Y.p'], 'X.q')]
    assert not list(embedding_rules([dict(rule, axioms=['ch']), dict(rule, relation='surjects'),
                                    dict(rule, embed_guard={'nonempty': 0})]))
    with pytest.raises(ValueError, match='qualifier'):
        list(qualifiers({'embed_quals': {'closedish': True}}))
    assert not applies(rule, (), {})
    guarded = {'embed_guard': {'nonempty': 1, 'noncompact': 0}}
    profiles = {'a': {('compact', False)}, 'b': {('empty-space-property', False)}}
    assert applies(guarded, ('a', 'b'), profiles)
    assert not applies(guarded, ('b', 'a'), profiles)
    assert not applies(guarded, ('a',), profiles)
    assert not applies({'embed_guard': {'other': 0}}, ('a',), profiles)


def test_distinct_placements_stay_separate():
    def placement(ident, **quals):
        return dict(id=ident, source='point', target='sierpinski', relation='embeds',
                    embed_quals=quals)

    kb = {'operator_relations': [], 'concrete_relations': [
        placement('top', open=True, dense=True),
        placement('bottom', closed=True, nowhere_dense=True),
        dict(placement('conditional', open=True, closed=True), axioms=['ch'])]}
    profiles = {'sierpinski': set(), 'point': set()}
    content = type('Content', (), {'spaces': {}})()
    placements = list(structural(content, profiles, kb))
    assert [inc.reference for inc in placements] == ['query/top', 'query/bottom']
    with closing(Theory(dict(zip(REL, range(1, 8))), [])) as theory:
        rows = list(witnesses(theory, profiles, placements))
        support = bounds.index_rows(rows, set(theory.variables.values()))
        assert support[1] and support[2] and not support[1] & support[2]
        with pytest.raises(KeyError):
            list(witnesses(theory, profiles, [Inclusion('typo', 'point', '', 'unknown')]))
        with pytest.raises(ValueError, match='Inconsistent'):
            list(witnesses(theory, profiles, [Inclusion(None, None, 'dense ~dense', 'clash')]))
    assert search.structural_embedding('sierpinski', 'point', kb) == ('top', ('open', 'dense'))
    assert search.structural_embedding('point', 'point', kb) == ('identity', ('~proper',))
    with pytest.raises(ValueError, match='unconditional'):
        search.structural_embedding('point', 'sierpinski', kb)


def test_clopen_obstructions_require_the_same_nonempty_summand():
    profiles = {'a': {('p', False), ('empty-space-property', False)},
                'b': {('p', False), ('q', False)}}
    for z in profiles:
        with pytest.raises(ValueError, match='Missing summand evidence'):
            clopen_sum(profiles, 'y', z, 'p', 'q')
    profiles['a'].add(('q', False))
    inc = clopen_sum(profiles, 'y', 'a', 'p', 'q')
    assert inc.subspace == 'y' and inc.ambient is None
    assert set(inc.signs.split()) == {'proper', 'open', 'closed', '~X.p', '~X.q'}


def test_search_and_recipe_filtering():
    example = {'lean': 'evidence', 'witness_assignments': [
        ['x', '(extension((a + b)) × c)'], ['y', 'extension((a + b))']]}

    class Engine:
        def run(self, query, **options):
            assert query == 'exists(x,y,~p(x) & q(y) & embeds(y,x))'
            assert options['sweep_axioms'] is False
            if options['timeout_ms'] < 20:
                raise ValueError('query timed out')
            return dict(status='yes', axioms=[], proof=example)

    report = StringIO('group\tstatus\tfirst\tsecond\nXY\tgap\t~X.p\tY.q\n'
                      'XY\texcluded\tX.p\tY.q\nYR\tgap\tY.q\topen\n')
    replies, out = StringIO(), StringIO()
    assert list(search.search(Engine(), report, replies, timeouts=[10, 20, 30])) == [
        (10, {'timeout': 1}), (20, {'yes': 1})]
    for ok in (False, True):
        checked = StringIO()
        report.seek(0)
        run = search.search(Engine(), report, checked, timeouts=[20], verify=lambda text: (ok, text))
        if ok:
            assert list(run) == [(20, {'yes': 1})]
        else:
            with pytest.raises(ValueError, match='Lean rejected'):
                list(run)
        entry = json.loads(checked.getvalue())
        assert entry['verified'] is ok and entry['verification_log'] == 'evidence'
        checked.seek(0)
        recipes = StringIO()
        search.save_recipes(checked, recipes)
        assert ('~X.p,Y.q' in recipes.getvalue()) is ok
    for extra in (dict(status='yes', proof=example, axioms=['ch']), dict(status='unknown'),
                  dict(status='yes', proof={}), dict(status='no')):
        print(json.dumps(dict(first='X.z', second='Y.z', result=extra)), file=replies)
    replies.seek(0)
    search.save_recipes(replies, out)
    out.seek(0)
    recipe, = search.load_recipes(out)
    assert recipe == search.Recipe('product(extension(sum(a,b)),c)', 'extension(sum(a,b))',
                                   (('~X.p', 'Y.q'),))
    rules = [{'id': 'slice', 'relation': 'embeds', 'operator': 'product', 'arg_index': 0,
              'embed_guard': {'nonempty': 1}}]
    kb = {'operator_relations': rules, 'concrete_relations': []}
    with pytest.raises(ValueError, match='unconditional'):
        search.structural_embedding(recipe.ambient, recipe.subspace, kb)
    del rules[0]['embed_guard']
    assert search.structural_embedding(recipe.ambient, recipe.subspace, kb) == ('slice', ())
    kb['universal_relations'] = [dict(id='into-line', relation='embeds',
                                     universal_space=dict(kind='named', id='real-line'),
                                     required_props=['embeddable-in-real-line'])]
    for facts in (set(), {('embeddable-in-real-line', False)}):
        with pytest.raises(ValueError, match='unconditional'):
            search.structural_embedding('real-line', 'alternating-line', kb, facts)
    assert search.structural_embedding('real-line', 'alternating-line', kb,
                                       {('embeddable-in-real-line', True)}) == ('into-line', ())
    with pytest.raises(ValueError):
        search.query('Y.p', 'X.q')
    with pytest.raises(ValueError):
        search._recipe('(a + b))')


def test_recipe_replay_checks_both_operands_and_goals(monkeypatch):
    checked = []
    monkeypatch.setattr(search, 'validate_unconditional_recipe', lambda _, term: checked.append(term))
    monkeypatch.setattr(search, 'constructions', lambda _, __, profiles, keys: {
        k: profiles[k] for k in keys})
    kb = {'concrete_relations': [dict(id='embedding', source='a', target='b', relation='embeds')]}
    facts = {'a': {('p', False)}, 'b': {('q', True)}}
    recipe = search.Recipe('b', 'a', (('X.q', '~Y.p'),))
    assert list(search.replay_recipes(None, None, facts, kb, iter([recipe]))) == [
        (recipe, 'embedding', (), facts['b'], facts['a'])]
    assert checked == ['a', 'b']
    for k in facts:
        with pytest.raises(ValueError, match='Cannot replay'):
            list(search.replay_recipes(None, None, {**facts, k: set()}, kb, [recipe]))


def test_guarded_replay_uses_the_other_operand(monkeypatch):
    monkeypatch.setattr(search, 'validate_unconditional_recipe', lambda *_: None)
    monkeypatch.setattr(search, 'constructions', lambda _, __, profiles, keys: {
        k: profiles[k] for k in keys})
    kb = {'concrete_relations': [], 'universal_relations': [], 'operator_relations': [
        dict(id='proper-right', relation='embeds', operator='sum', arg_index=1,
             embed_guard={'nonempty': 0}, embed_quals={'proper': True})]}
    nonempty = ('empty-space-property', False)
    for ambient, rule, qualifiers in [
        ('sum(z,a)', 'proper-right', ('proper',)),
        ('product(z,a)', 'slice/isolated', ('closed', 'open')),
    ]:
        facts = {'a': {('p', True), nonempty}, ambient: {('q', True)}}
        r = search.Recipe(ambient, 'a', (('X.q', 'Y.p'),))

        def replay(z):
            return list(search.replay_recipes(None, None, {**facts, 'z': z}, kb, [r]))

        for z in (set(), {('empty-space-property', True)}):
            with pytest.raises(ValueError, match='unconditional'):
                replay(z)
        result, = replay({nonempty, ('t1', True), ('has-isolated-point', True)})
        assert result[1:3] == (rule, qualifiers)


def test_binary_block_count_against_enumeration():
    rng = random.Random(395)
    for n in range(9):
        ids = {3 * i + 1 for i in range(n)}
        choices = [set(row) for row in product(*[(i, -i) for i in ids])]
        literals = sorted(ids | {-i for i in ids})
        for m in range(4 * n + 1):
            conflicts = defaultdict(set)
            for _ in range(m):
                i, j = rng.choices(literals, k=2)
                conflicts[i].add(j)  # Includes asymmetric input, impossible signs and tautologies.
            expected = sum(all(conflicts[i].isdisjoint(row) for i in row) for row in choices)
            assert bounds._pair_count(ids, conflicts) == expected
            assert bounds.block_bound(ids, conflicts) == expected
            assert bounds.block_bound(ids, conflicts, size=3) >= expected
    with pytest.raises(ValueError):
        bounds.block_bound({1}, {}, size=0)


def test_joint_bound_retains_only_compatible_products():
    props = ('empty-space-property', 'compact')
    variables = {props[0]: 1, props[1]: 2}
    names = [s + p for s in ('X.', 'Y.') for p in props] + list(REL)
    ids = dict(zip(names, range(1, len(names) + 1)))
    # In this synthetic theory every identity has a unique relation pattern.
    proper = ids['proper']
    rules = [('empty implies compact', [-1, 2]), ('empty implies compact', [-3, 4]),
             ('empty X', [-1, -proper])]
    for i in (1, 2):
        rules.extend([('equal', [proper, i, -(i + 2)]), ('equal', [proper, -i, i + 2])])
    rules.extend(('identity', [proper, ids[p]]) for p in REL if p != 'proper')
    cells = [((1, 2), 1), ((-1, 2), 1), ((-1, -2), 1)]
    out = StringIO()
    write_cells(out, variables, cells)
    assert '1\t~empty-space-property ~compact' in out.getvalue()
    with closing(Theory(ids, rules)) as theory:
        exact = bounds.projected_count(theory, set(ids.values()))
        assert bounds.joint_bound(theory, variables, props, cells) == exact
        assert bounds.joint_bound(theory, variables, props, [((), 3)]) >= exact
        with pytest.raises(ValueError, match='compactness'):
            bounds.joint_bound(theory, variables, ['compact'], cells)


def test_paired_sums_count_distinct_change_sets():
    s = paired_sums
    axes = 'abcd'
    sets = [set(p for p, b in zip(axes, bits, strict=True) if b)
            for bits in product((False, True), repeat=len(axes))]

    def move(change, image, needs):
        return s.Move(change, 'y', 'x', image, frozenset(needs), 'fixture')

    # Mutually dependent, redundant and alternative suppliers. In particular
    # the open and closed moves for a cannot be used as a single clopen map.
    moves = [move('a', s.OPEN, 'b'), move('a', s.CLOSED, 'b'),
             move('a', s.LOCAL, 'bc'), move('b', s.OPEN, 'a'),
             move('c', s.LOCAL, ''), move('c', s.CLOSED, 'ab'),
             move('d', s.CLOSED, 'a'), move('d', s.CLOSED, 'c')]
    kept = s._undominated([*moves, moves[0]])
    assert len(kept) == len(moves) - 1
    for required in s.PATTERNS.values():
        def realisable(x, y):
            return all(any(m.change == p and m.needs <= x and required <= m.image
                           for m in moves) for p in y - x)

        expected = sum(realisable(x, y) for x, y in product(sets, repeat=2))
        assert s.count_pairs(axes, kept, required) == expected
        assert s.count_pairs(axes, moves, required) == expected
        assert s.count_pairs(axes, [], required) == 3**len(axes)
    for bad in (move('e', s.OPEN, ''), move('a', s.OPEN, 'e')):
        with pytest.raises(ValueError, match='projection'):
            s.count_pairs(axes, [bad], s.OPEN)


def test_paired_sums_preserve_image_guarantees_in_products():
    s = paired_sums
    extensions = list(s._extensions('product(product(a,b),c)',
                                    [('open-extension', s.OPEN, 'lemma')]))
    assert len(extensions) == 6
    assert ('product(product(a,open-extension(b)),c)', s.OPEN, 'left/right/lemma') in extensions
    assert ('product(open-extension(product(product(a,b),c)),pointed-sign-triples)',
            s.LOCAL, 'lemma/closed-point') in extensions
