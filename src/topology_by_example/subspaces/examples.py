"""One example per map, including its provenance and the hypotheses used.

A missing operand denotes an explicit construction described by the reference.
All named operands must resolve. In particular, a spelling error can never
silently turn an unknown name into a new space.
"""
from __future__ import annotations

from array import array
from collections import defaultdict
from dataclasses import dataclass
from itertools import chain

from ..construction_queries import parse_recipe
from ..content import expr_str
from .theory import applies, embeddings, qualifiers

EMPTY = 'empty-space-property'
NONEMPTY = (EMPTY, False)


@dataclass(frozen=True)
class Inclusion:
    ambient: str | None
    subspace: str | None
    signs: str
    reference: str

    def __str__(self):
        qualifiers = f' ({self.signs})' if self.signs else ''
        return f'{self.subspace or "Y"} in {self.ambient or "X"}{qualifiers}'


def representatives(profiles, required=()):
    """Cover the available individual signs matching a template's hypotheses."""
    covered = set()
    for key in sorted(profiles, key=lambda k: (len(k), k)):
        row = profiles[key]
        if all(lit in row for lit in required) and not row <= covered:
            covered.update(row)
            yield key


def product_slices(x, args, profiles):
    """Fix a point of the other factor, recording only signs of that slice."""
    for y, z in (args, args[::-1]):
        if y not in profiles or z not in profiles or NONEMPTY not in profiles[z]:
            continue
        signs = []
        if ('t1', True) in profiles[z]:
            signs.append('closed')
        if NONEMPTY in profiles[y] and ('nondegenerate', True) in profiles[z]:
            signs.append('proper')
        if ('has-isolated-point', True) in profiles[z]:
            yield Inclusion(x, y, ' '.join([*signs, 'open']), 'slice/isolated')
        if NONEMPTY in profiles[y] and ('discrete', False) in profiles[z]:
            if ('t-d', True) in profiles[z]:
                signs.append('nowhere-dense')
            yield Inclusion(x, y, ' '.join([*signs, '~open']), 'slice/nonisolated')
        else:
            yield Inclusion(x, y, ' '.join(signs), 'slice/point')


def structural(content, profiles, kb):
    """Named spaces and replayed recipes. Keep each embedding rule separate."""
    operators = defaultdict(list)
    for rule in embeddings(kb['operator_relations']):
        operators[rule['operator']].append(rule)
    for x in sorted(profiles):
        space = content.spaces.get(x)
        if space and space.operator:
            op, args = space.operator, space.args
        elif '(' in x:
            op, operands = parse_recipe(x)
            args = tuple(expr_str(a).replace(' ', '') for a in operands)
        else:
            continue
        if op == 'product':
            yield from product_slices(x, args, profiles)
        for rule in operators[op]:
            index = rule['arg_index']
            y = args[index]
            if y not in profiles or not applies(rule, args, profiles):
                continue
            yield Inclusion(x, y, ' '.join(qualifiers(rule)), 'query/' + rule['id'])
    for rule in embeddings(kb['concrete_relations']):
        x, y = rule['target'], rule['source']
        if x in profiles and y in profiles and applies(rule, (), profiles):
            yield Inclusion(x, y, ' '.join(qualifiers(rule)), 'query/' + rule['id'])


_POWER = {
    'named:sierpinski-space': ('sierpinskiPower', 'X.b-space X.spectral X.has-generic-point '
                               'X.has-focal-point X.fixed-point-property'),
    'named:unit-interval': ('tychonoffCube', 'X.dyadic X.contractible X.locally-path-connected'),
    'discrete:2': ('cantorCube', 'X.dyadic X.zero-dimensional X.admits-topological-group-structure'),
}


def universal(profiles, kb):
    """Check weight and space hypotheses before instantiating a universal target."""
    for rule in embeddings(kb['universal_relations']):
        if not applies(rule, (), profiles):
            continue
        required = [(p, True) for p in rule['required_props']]
        required.extend(('?' + c, True) for c in rule.get('required_conds', ()))
        target = rule['universal_space']
        source = 'query/' + rule['id']
        bound = rule.get('card_bound')
        if bound and rule.get('card_func') != 'weight':
            continue
        if target['kind'] == 'power' and bound == 'exp' and target['base'] in _POWER:
            # Pad by countably many unused coordinates. The new, particular
            # embedding need not have any other qualifiers of the original.
            label, signs = _POWER[target['base']]
            for y in representatives(profiles, required):
                yield Inclusion(None, y, 'proper nowhere-dense ' + signs, source + '/' + label)
            continue
        if target['kind'] == 'named':
            x = target['id']
        elif target['kind'] == 'countable_power' and target['base'].startswith('named:'):
            x = 'countable-power(' + target['base'][6:] + ')'
        else:
            continue
        if bound == 'c':
            required.append(('weight-at-most-c', True))
        elif bound not in ('power', None):
            continue
        eligible = profiles
        if bound == 'power':
            # Every topology on at most c points has at most 2^c open sets.
            eligible = {k: row for k, row in profiles.items()
                        if ('weight-at-most-c', True) in row or ('cardinality-at-most-c', True) in row}
        for y in representatives(eligible, required):
            yield Inclusion(x, y, ' '.join(qualifiers(rule)), source)


def elementary(profiles, named):
    for x in sorted(named):
        row = profiles[x]
        yield Inclusion(x, 'empty-space', '', 'empty image')
        if NONEMPTY in row:
            yield Inclusion(x, 'one-point-space', '', 'point')
        if ('t0', False) in row:
            yield Inclusion(x, 'two-point-indiscrete', '', 'indistinguishable points')
        if ('t0', True) in row and ('t1', False) in row:
            yield Inclusion(x, 'sierpinski-space', '', 'strict specialization')


# Extra signs concern the displayed embedding, never all maps with these endpoints.
NAMED = (
    ('two-point-indiscrete', 'one-point-space', 'proper dense ~open', 'indiscrete pair'),
    ('line-two-origins', 'two-limit-sequence', 'closed nowhere-dense', 'two limits'),
    ('lower-toronto', 'opc-discrete-naturals', 'proper open dense', 'initial segment through omega'),
    ('real-line', 'rationals', 'nowhere-dense ~locally-closed compact-closure', 'rationalsNowhereDense'),
    ('niemytzki-plane', 'discrete-reals', 'closed nowhere-dense', 'boundary'),
    ('sorgenfrey-plane', 'discrete-reals', 'closed nowhere-dense', 'antidiagonal'),
    ('real-line', 'baire-space', 'dense ~open', 'irrationals'),
    ('real-line', 'discrete-naturals', 'closed nowhere-dense', 'naturals'),
    ('real-line', 'unit-interval', 'proper closed ~open ~nowhere-dense', 'unit interval'),
    ('real-line', 'cantor-set', 'closed nowhere-dense', 'middle thirds'),
    ('unit-interval', 'real-line', 'proper dense open', 'interior'),
    ('unit-interval', 'cantor-set', 'closed nowhere-dense', 'middle thirds'),
    ('unit-interval', 'discrete-naturals', 'nowhere-dense ~closed ~open', 'reciprocals'),
    ('tychonoff-plank', 'deleted-tychonoff-plank', 'proper dense open', 'deleted corner'),
    ('omega-one-plus-one', 'omega-one', 'proper dense open', 'initial segment'),
    ('stone-cech-naturals', 'stone-cech-remainder', 'closed nowhere-dense '
     '~Y.basically-disconnected ~Y.cozero-complemented', 'Remainder'),
    ('stone-cech-naturals', 'discrete-naturals', 'open dense proper', 'principal ultrafilters'),
)


def clopen_sum(profiles, y, z, *failures):
    """Use the first summand as the image and the second for the obstructions.

    Each listed property passes to clopen subspaces. A witness to failure
    must be present on the *same* nonempty second summand for all of them.
    """
    missing = {NONEMPTY, *((p, False) for p in failures)} - profiles[z]
    if missing:
        raise ValueError(f'Missing summand evidence on {z}: {sorted(missing)}')
    signs = ' '.join([*(f'~X.{p}' for p in failures), 'proper open closed'])
    return Inclusion(None, y, signs, f'clopen summand with {z}')


def templates(profiles):
    """Constructions whose endpoints need not have names in the inventory."""
    def reps(*props):
        return representatives(profiles, [(p.lstrip('~'), not p.startswith('~')) for p in props])

    for y in reps('~' + EMPTY):
        for label, signs in (
            ('openExtension', 'proper open dense X.compact X.ultraconnected X.has-focal-point'),
            ('closedExtension', 'proper closed nowhere-dense X.has-generic-point X.separable'),
            ('indiscreteDouble', 'proper dense ~open ~X.t0'),
            ('particularPointProduct', 'proper open dense ~compact-closure'),
        ):
            yield Inclusion(None, y, signs, label)
    for y in reps('tychonoff-space'):
        yield Inclusion(None, y, 'proper nowhere-dense X.realcompact X.contractible '
                        'X.locally-path-connected X.admits-topological-group-structure '
                        'X.real-tvs-topology', 'realPower')
        yield Inclusion(None, y, 'proper nowhere-dense X.dowker', 'dowkerSum/tychonoffCube')
    for y in reps('tychonoff-space', 'extremally-disconnected'):
        yield Inclusion(None, y, 'dense X.stonean', 'dense_stonean')
    for y in reps('regular-hausdorff', 'p-space'):
        yield Inclusion(None, y, 'nowhere-dense X.stonean', 'pSpace_embedding')
    for y in reps('t1'):
        yield Inclusion(None, y, 'closed X.cut-point-space', 'cutPoint_ambient')
    for y in reps('t1', '~' + EMPTY):
        yield Inclusion(None, y, 'X.rigid X.hyperconnected X.t1', 'RigidStarTree.block')
        yield Inclusion(None, y, 'X.uniquely-homogeneous X.t1', 'RigidStarTree.extension')
        yield Inclusion(None, y, 'proper closed nowhere-dense X.semiregular X.t1 '
                        'X.has-isolated-point', 'finite-leaf extension')
    for x in reps('~discrete'):
        yield Inclusion(x, 'one-point-space', '~open', 'nonisolated/point')
        yield Inclusion(x, None, 'proper dense open' if ('t1', True) in profiles[x] else 'proper dense',
                        'nonisolated/complement')
    for x in reps('~t-d'):
        yield Inclusion(x, 'one-point-space', '~locally-closed', 'notTD')
    for x in reps('t2', '~finite'):
        yield Inclusion(x, 'discrete-naturals', 'proper locally-closed', 'discreteNaturals')
    for x in reps('metrizable', 'separable', '~has-isolated-point', '~' + EMPTY):
        yield Inclusion(x, 'rationals', 'proper dense', 'rationalsDense')
    yield Inclusion('omega-squared-plus-one', None, 'dense ~open', 'denseNonopenOrdinal')
    yield Inclusion('fortissimo-square', None, 'dense ~open', 'denseNonopenProduct')
    cylinder = 'product(unit-interval,countable-star)'
    yield Inclusion(cylinder, 'arens-space', 'X.cw-complex closed nowhere-dense ~compact-closure',
                    'arensInStar')
    yield Inclusion(cylinder, 'arens-fort-space', 'X.cw-complex nowhere-dense ~locally-closed '
                    '~compact-closure', 'arensFortInStar')
    yield Inclusion('stone-cech-naturals', None, 'dense ~open ~Y.pseudonormal', 'BetaGrid')
    yield Inclusion('stone-cech-naturals', None, 'proper open dense ~Y.compact-open-homeo-group',
                    'BetaShifts')
    yield Inclusion('stone-cech-naturals', None, '~Y.f-space', 'betaNat_not_hereditarily_fSpace')
    yield Inclusion(None, None, 'X.stonean nowhere-dense ~Y.strongly-zero-dimensional',
                    'StoneanChains.exists_stonean_not_stronglyZeroDimensional')
    yield Inclusion('countable-power(fort-two-to-c)', None, 'X.eberlein-compact proper open dense '
                    '~Y.countably-metacompact ~Y.normal', 'puncturedFortPower')
    yield Inclusion('fort-plank', None, 'proper open dense ~Y.pseudonormal '
                    '~Y.collectionwise-hausdorff ~Y.countably-paracompact '
                    'Y.metacompact Y.closed-discrete-continuum ~Y.realcompact', 'DeletedFort')
    yield Inclusion('opc-arens-space', None, 'dense ~open ~Y.closed-retracts', 'apex retraction')
    yield Inclusion('cofinite-reals', 'cofinite-naturals', 'dense ~open', 'cofinite subset')

    # Disjoint sums retain a clopen summand's obstruction.
    signs = '~locally-closed ~compact-closure ~dense ~nowhere-dense'
    for p in ('connected-quasicomponents', 'cozero-complemented', 'torsion-free-homology'):
        z = next(reps('~' + p, '~' + EMPTY))
        yield Inclusion(None, 'rationals', f'~X.{p} {signs}', f'rationalsSummand/{z}')
    yield Inclusion(None, 'rationals', 'X.dowker ' + signs, 'dowkerSum/balogh-dowker')
    yield clopen_sum(profiles, 'real-line', 'modified-fort', 'connected-quasicomponents')
    yield clopen_sum(profiles, 'balogh-dowker', 'alexandroff-duplicate-cofinite-naturals',
                     'coherent', 'quasi-sober', 'well-filtered')


def examples(content, profiles, kb, named, replays):
    """Try the query results first so their contribution is visible in the report."""
    for r, rule, signs, _, _ in replays:
        yield Inclusion(r.ambient, r.subspace, ' '.join(signs), 'replay/' + rule)
    for x in sorted(profiles):
        yield Inclusion(x, x, '~proper', 'identity')
    yield from elementary(profiles, named)
    yield from structural(content, profiles, kb)
    yield from universal(profiles, kb)
    yield from (Inclusion(*spec) for spec in NAMED)
    yield from templates(profiles)


def witnesses(theory, profiles, inclusions):
    """Only seed signs and their logical consequences are evidence for a placement."""
    operands = {}
    for prefix in ('X.', 'Y.'):
        operands[prefix, None] = ()
        for name, row in profiles.items():
            operands[prefix, name] = array('i', sorted(theory.encode(
                (prefix + p, yes) for p, yes in row)))
    for inc in inclusions:
        facts = theory.encode((s.removeprefix('~'), not s.startswith('~')) for s in inc.signs.split())
        seed = list(chain(operands['X.', inc.ambient], operands['Y.', inc.subspace], facts))
        if not theory.solver.solve(assumptions=seed):
            conflict = [theory.literals[i] for i in theory.solver.get_core()]
            raise ValueError(f'Inconsistent {inc} from {inc.reference}: {conflict}')
        ok, more = theory.solver.propagate(assumptions=seed)
        if not ok:
            raise ValueError(str(inc))
        yield inc, array('i', sorted(set(seed).union(more)))
