"""Count projections realised by marked sums of pairs, with one embedding per summand.

The mathematical argument and the proof boundary are in notes/subspaces/bounds.md.
In the terminology of SumCoordinates.realise_pairs, a move supplies one change in
the subspace and may require some changes in the ambient space. The seed determines
the exact image pattern. All other summands need only preserve its positive signs.
"""
from __future__ import annotations

import csv
from dataclasses import dataclass
from itertools import product
import json

from .. import REPO_ROOT
from ..content import expr_str, parse_expr
from ..cube_recipes import _Evidence, _finite_clopens, _finite_rational, _replay_sum
from ..finite_sums import EMPTY, EULER, GROUPS, HFPP
from ..profile_dag import OperatorEngine, extract_theory_cnf
from .theory import applies, embeddings, qualifiers

LOCAL = frozenset({'locally-closed'})
OPEN = LOCAL | {'open'}
CLOSED = LOCAL | {'closed'}
PATTERNS = {
    'clopen': OPEN | CLOSED,
    'open only': OPEN,
    'closed only': CLOSED,
    'locally closed only': LOCAL,
    'not locally closed': frozenset(),
}


@dataclass(frozen=True)
class Move:
    change: str
    subspace: str
    ambient: str
    image: frozenset[str]
    needs: frozenset[str]
    via: str


def count_pairs(changes, moves, required):
    """Count pairs of change sets witnessing at least the required image signs.

    Condition on the union of the ambient prerequisites. Each remaining coordinate
    has three choices, or four if a suitable extra summand can supply it in Y alone.
    An already settled ambient sign leaves one or two choices for the Y sign.
    """
    axes = set(changes)
    options = [m for m in moves if required <= m.image]
    prerequisites = sorted({p for m in options for p in m.needs})
    if not set(prerequisites) <= axes or any(m.change not in axes for m in options):
        raise ValueError('Move outside the projection')
    free = axes.difference(prerequisites)
    total = 0
    for bits in product((False, True), repeat=len(prerequisites)):
        fixed = {p for p, b in zip(prerequisites, bits, strict=True) if b}
        extra = {m.change for m in options if m.needs <= fixed}
        binary = len((fixed | extra) - free)
        total += 2**binary * 4**len(free & extra) * 3**len(free - extra)
    return total


def _undominated(moves):
    """Prefer the least restrictive way to obtain each change and image pattern."""
    kept = []
    for m in sorted(moves, key=lambda m: (m.change, len(m.needs), -len(m.image),
                                          len(m.ambient), m.ambient)):
        if not any(t.change == m.change and t.needs <= m.needs and m.image <= t.image
                   for t in kept):
            kept.append(m)
    return kept


def _extensions(recipe, operators, *, outer=True):
    """Include one factor into an extension, leaving all other factors fixed."""
    for op, image, rule in operators:
        extended = f'{op}({recipe})'
        yield extended, image, rule
        if outer and op == 'open-extension':
            # Use a closed singleton in the second factor. The resulting slice
            # is closed in the open product, and hence locally closed.
            yield f'product({extended},pointed-sign-triples)', LOCAL, rule + '/closed-point'
    expr = parse_expr(recipe)
    if isinstance(expr, tuple) and expr[0] == 'product':
        a, b = [expr_str(arg).replace(', ', ',') for arg in expr[1]]
        for x, image, rule in _extensions(a, operators, outer=False):
            yield f'product({x},{b})', image, 'left/' + rule
        for x, image, rule in _extensions(b, operators, outer=False):
            yield f'product({a},{x})', image, 'right/' + rule


SHEET = 'nonzero-sign-triples'
SHEET_EXTENSION = 'product(sphere,open-extension(nonzero-sign-triples))'
DOUBLE = 'product(sphere,two-point-indiscrete)'

# Each of these inclusions is closed. See the specific constructions in the note.
SPECIAL = (
    ('h-space', 'unit-interval', 'sphere-cylinder', 'vertical interval'),
    ('locally-connected', 'product(sphere,closed-infinite-broom)',
     'product(sphere,closed-square)', 'planar broom'),
    ('semiregular', 'product(sphere,sierpinski-space)', SHEET_EXTENSION, 'closed two-point chain'),
)


def _candidates(certificate, laws, relations):
    operators = []
    for rule in embeddings(relations):
        op = rule['operator']
        if op not in {'open-extension', 'closed-extension', 'uniform-cone'}:
            continue
        if rule['arg_index'] != 0 or not applies(rule, (), {}):
            continue
        flags = set(qualifiers(rule))
        if 'open' in flags or 'closed' in flags:
            operators.append((op, OPEN if 'open' in flags else CLOSED, rule['id']))
    for p in laws:
        y = certificate['changes'][p]
        for x, image, rule in _extensions(y, operators):
            yield p, y, x, image, rule
    for p, y, x, rule in SPECIAL:
        if p in laws:
            yield p, y, x, CLOSED, rule


def _moves(engine, certificate, laws, relations, evidence):
    candidates = list(_candidates(certificate, laws, relations))
    neutral = ('sphere', 'sphere-cylinder', SHEET_EXTENSION, DOUBLE)
    evidence.prepare([*neutral, 'unit-interval', SHEET, 'pointed-sign-triples',
                      'two-point-indiscrete', *(r for _, y, x, _, _ in candidates for r in (y, x))])
    marker = evidence.inputs[certificate['marker']][1][0]

    def facts(name):
        return evidence.inputs[name][1][0]

    def allowed(name):
        row, moves_clopens, _ = evidence.inputs[name][1]
        if (row.get(EMPTY) is not False or not _finite_clopens(row)
                or not _finite_rational(engine, name, row)):
            return False
        # A connected space differing on a homeomorphism invariant cannot
        # contain a clopen copy of the nontrivial connected marker.
        return (moves_clopens or row.get('totally-disconnected') or
                (row.get('connected') and any(
                    row.get(p) == (not sign) for p, sign in marker.items()
                    if p in engine.content.properties and engine.content.properties[p].lean_invariant)))

    def cost(name):
        return frozenset(p for p, sign in laws.items() if facts(name).get(p) != sign)

    for name in neutral:
        if not allowed(name) or cost(name):
            raise ValueError(f'Missing neutral summand evidence for {name}: {cost(name)}')
    # An isolated point of the sheet is open and nonclosed in its open extension.
    # A closed point together with the added point gives a closed Sierpiński pair.
    for name, p, b in ((SHEET, 'has-isolated-point', True), (SHEET, 'has-closed-point', True),
                       ('unit-interval', 't1', True), ('unit-interval', 'discrete', False),
                       ('two-point-indiscrete', 'indiscrete', True),
                       ('two-point-indiscrete', 'nondegenerate', True),
                       ('pointed-sign-triples', 'has-closed-point', True)):
        if facts(name).get(p) != b:
            raise ValueError(f'Missing {p} evidence for {name}')
    moves = []
    for p, y, x, image, via in candidates:
        needs = cost(x)
        if p in needs or not allowed(x):
            continue
        # The ordinary suppliers were already checked in _replay_sum, including
        # marker avoidance. Check any alternative suppliers just as strictly.
        if y != certificate['changes'][p] and not (
                allowed(y) and cost(y) == {p} and facts(y).get(p) == (not laws[p])):
            raise ValueError(f'Unconfirmed single change {p} for {y}')
        moves.append(Move(p, y, x, image, needs, via))
    return _undominated(moves)


def write_moves(stream, moves):
    writer = csv.writer(stream, delimiter='\t', lineterminator='\n')
    writer.writerow(['change', 'Y', 'X', 'image guarantees', 'required X changes', 'embedding'])
    for m in moves:
        writer.writerow([m.change, m.subspace, m.ambient, ' '.join(sorted(m.image)),
                         ' '.join(sorted(m.needs)), m.via])


def sum_bound(content, props, relations, *, output=None):
    """Replay the marked cube and the extra pairs, then count their disjoint projections."""
    certificate = json.loads((REPO_ROOT / 'notes/full-cubes/orbit-h34.json').read_text())
    changes = set(certificate['changes'])
    if (set(certificate) != {'marker', 'changes', 'euler'} or certificate['euler'] is not True
            or not set(GROUPS) <= changes):
        raise ValueError('Expected a marked Euler cube with both group axes')
    # Both group axes force the finite-clopen check on every supplier.
    with OperatorEngine(content, extract_theory_cnf(content)) as engine:
        evidence = _Evidence(engine)
        neutral, _ = _replay_sum(engine, certificate, (), evidence)
        if neutral.keys() != changes | {HFPP, EULER}:
            raise ValueError('Unexpected axes in the marked sum certificate')
        axes = sorted(neutral.keys() & set(props))
        laws = {p: neutral[p] for p in axes if p in changes}
        moves = _moves(engine, certificate, laws, relations, evidence)
    if output is not None:
        write_moves(output, moves)
    switches = len(axes) - len(laws)
    counts = {key: count_pairs(laws, moves, image) * 4**switches
              for key, image in PATTERNS.items()}
    counts['identities'] = 2**len(axes)
    if EMPTY in props:
        counts['empty subspaces'] = 2**len(axes) + 1
    return counts, axes, laws
