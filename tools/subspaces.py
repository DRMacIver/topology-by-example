"""Experimental ZFC bounds and mixed signed pairs for Y ⊆ X. See notes/subspaces."""
from __future__ import annotations

import argparse
from collections import Counter, defaultdict
from contextlib import closing, nullcontext
from itertools import chain, combinations, product
from math import log2
from pathlib import Path

from pysat.solvers import Solver

from topology_by_example.content import load_content
from topology_by_example.pair_coverage import Theory, canonical_rules, named_profiles

REL = 'open closed dense nowhere-dense locally-closed compact-closure proper'.split()
CORE = 'empty-space-property subsingleton finite discrete t0 t1 t2 compact connected'.split()
HEREDITARY = """
empty-space-property subsingleton finite countable cardinality-at-most-c cardinality-at-most-2-to-c
cardinality-less-than-c cardinality-less-than-2-to-c locally-countable locally-finite
discrete indiscrete partition-topology alexandrov artinian noetherian finitely-many-open-sets
gdelta-space perfectly-normal perfectly-normal-t1 finite-cantor-bendixson-rank
countable-dimensional punctiform anticompact semimetrizable k1-hausdorff k2-hausdorff
kc-square strongly-kc separable-compression w-space reznichenko pytkeev radial well-based
countable-k-network sigma-locally-finite-k-network sigma-locally-finite-network
sigma-locally-finite-base aleph-space aleph-zero-space sigma-space
t-d go-space monotonically-normal developable moore-space
countable-fan-tightness countable-strong-fan-tightness alpha-1 alpha-1-5 alpha-2 alpha-3 alpha-4
door scattered hereditarily-connected hereditarily-lindelof hereditarily-separable
hereditarily-paracompact hereditarily-realcompact hereditarily-collectionwise-normal
t0 t1 t2 r0 r1 regular regular-hausdorff completely-regular tychonoff-space
completely-normal completely-normal-hausdorff functionally-hausdorff urysohn
locally-hausdorff kc-space weak-hausdorff unique-sequential-limits
first-countable second-countable countable-network countable-spread countable-tightness
weight-at-most-c frechet-urysohn sequentially-discrete countable-sets-closed
gdelta-points gdelta-diagonal p-space zero-dimensional totally-separated
totally-disconnected totally-path-disconnected has-countable-dispersion-set
metrizable pseudometrizable submetrizable ultrametrizable locally-metrizable
locally-pseudometrizable embeddable-in-real-line embeddable-in-euclidean-space
""".split()
CLOSED = """
compact countably-compact sequentially-compact lindelof sigma-compact normal
paracompact metacompact countably-paracompact countably-metacompact
completely-metrizable polish realcompact menger rothberger
sequential countable-extent weakly-locally-compact
""".split()
OPEN = """
locally-connected locally-path-connected separable countable-chain-condition
baire hyperconnected extremally-disconnected sequential
""".split()


def doubled(variables, rules):
    """Keep all condition variables private to their copy, even on small projections."""
    n = len(variables)
    ids = {side + p: i + offset for side, offset in [('X.', 0), ('Y.', n)]
           for p, i in variables.items()}
    ids.update((p, 2*n+i) for i, p in enumerate(REL, 1))
    clauses = []
    for label, clause in rules:
        clauses.append(('X.' + label, clause))
        clauses.append(('Y.' + label, [i+n if i > 0 else i-n for i in clause]))

    def implies(premises, conclusions):
        def lit(s):
            return -ids[s[1:]] if s.startswith('~') else ids[s]

        for conclusion in conclusions.split():
            clauses.append((f'{premises} => {conclusion}',
                            [-lit(p) for p in premises.split()] + [lit(conclusion)]))

    for p in variables:
        if not p.startswith('?'):
            implies(f'~proper X.{p}', f'Y.{p}')
            implies(f'~proper Y.{p}', f'X.{p}')
    for guard, props in [('', HEREDITARY), ('closed ', CLOSED), ('open ', OPEN)]:
        for p in props:
            implies(f'{guard}X.{p}', f'Y.{p}')
    for p in ('nondegenerate at-least-three-points at-least-four-points has-nontrivial-convergent-sequence '
              'contains-beta-nat').split():
        implies('Y.' + p, 'X.' + p)

    implies('~proper', 'open closed dense')
    implies('closed dense', '~proper')
    implies('X.empty-space-property', '~proper')
    implies('Y.empty-space-property', 'open closed nowhere-dense')
    implies('X.subsingleton proper', 'Y.empty-space-property')
    implies('open', 'locally-closed')
    implies('closed', 'locally-closed')
    implies('dense locally-closed', 'open')
    implies('open nowhere-dense', 'Y.empty-space-property')
    implies('dense nowhere-dense', 'X.empty-space-property')
    implies('X.compact', 'compact-closure')
    implies('dense compact-closure', 'X.compact')
    implies('closed Y.compact', 'compact-closure')
    implies('closed compact-closure', 'Y.compact')
    implies('X.kc-space Y.compact', 'closed')
    implies('X.t2 Y.locally-compact', 'locally-closed')
    implies('X.locally-compact locally-closed', 'Y.locally-compact')
    implies('X.t1 Y.subsingleton ~open', 'nowhere-dense')
    implies('X.t-d Y.subsingleton', 'locally-closed')
    implies('X.t1 Y.finite', 'closed')
    implies('X.t1 Y.discrete', 'locally-closed')
    implies('X.linearly-orderable', 'Y.go-space')
    implies('X.has-cofinite-topology', 'Y.has-cofinite-topology')
    implies('X.discrete', 'open closed')
    implies('X.indiscrete ~Y.empty-space-property', 'dense')
    implies('X.partition-topology open', 'closed')
    implies('X.partition-topology closed', 'open')
    implies('X.door ~open', 'closed')
    implies('X.connected open closed proper', 'Y.empty-space-property')
    implies('X.hyperconnected open ~Y.empty-space-property', 'dense')
    implies('X.ultraconnected closed', 'Y.ultraconnected')
    implies('open Y.has-isolated-point', 'X.has-isolated-point')
    implies('closed Y.has-closed-point', 'X.has-closed-point')
    for p in 'separable connected hyperconnected countable-chain-condition'.split():
        implies('dense Y.' + p, 'X.' + p)
    return Theory(ids, clauses)


def inclusions(content, profiles):
    """Yield ambient, subspace and facts about the particular inclusion."""
    for x in sorted(profiles):
        facts = profiles[x]
        yield x, x, '~proper'
        yield x, 'empty-space', ''
        if ('empty-space-property', False) in facts:
            yield x, 'one-point-space', ''
        if ('nondegenerate', True) in facts:
            if ('t0', False) in facts:
                yield x, 'two-point-indiscrete', ''
            if ('t0', True) in facts and ('t1', False) in facts:
                yield x, 'sierpinski-space', ''
        space = content.spaces[x]
        args = space.args
        if not args or not all(y in profiles for y in args):
            continue
        op = space.operator
        if op == 'sum':
            for y in args:
                yield x, y, 'open closed'
        elif op == 'product':
            for y, z in (args, args[::-1]):
                if ('empty-space-property', False) in profiles[z]:
                    yield x, y, 'closed' if ('t1', True) in profiles[z] else ''
        elif op == 'countable-power':
            yield x, args[0], ''
        elif op == 'alexandroff-duplicate':
            yield x, args[0], 'closed'
        elif op in ('open-extension', 'closed-extension', 'one-point-compactification'):
            yield x, args[0], 'proper ' + ('closed' if op == 'closed-extension' else 'open')

    for x, y, signs in [
        ('sierpinski-space', 'one-point-space', 'proper open dense'),
        ('sierpinski-space', 'one-point-space', 'proper closed nowhere-dense'),
        ('two-point-indiscrete', 'one-point-space', 'proper dense ~open'),
        ('real-line', 'rationals', 'dense ~open'),
        ('real-line', 'rationals', 'nowhere-dense ~locally-closed'),
        ('niemytzki-plane', 'discrete-reals', 'closed nowhere-dense'),
        ('sorgenfrey-plane', 'discrete-reals', 'closed nowhere-dense'),
        ('real-line', 'baire-space', 'dense ~open'),
        ('real-line', 'discrete-naturals', 'closed nowhere-dense'),
        ('real-line', 'unit-interval', 'proper closed ~open ~nowhere-dense'),
        ('real-line', 'cantor-set', 'closed nowhere-dense'),
        ('unit-interval', 'real-line', 'proper dense open'),
        ('unit-interval', 'cantor-set', 'closed nowhere-dense'),
        ('unit-interval', 'rationals', 'dense ~open'),
        ('unit-interval', 'discrete-naturals', 'nowhere-dense ~closed ~open'),
        ('cantor-set', 'rationals', 'dense ~open'),
        ('tychonoff-plank', 'deleted-tychonoff-plank', 'proper dense open'),
        ('omega-one-plus-one', 'omega-one', 'proper dense open'),
        ('stone-cech-naturals', 'discrete-naturals', 'proper dense open'),
        ('stone-cech-naturals', 'stone-cech-remainder', 'closed nowhere-dense'),
    ]:
        if x not in profiles or y not in profiles:
            raise ValueError(f'Missing named inclusion {y} in {x}')
        yield x, y, signs


def representatives(profiles, required=()):
    """Cover every available signed property, cheaply, under optional restrictions."""
    covered = set()
    for key in sorted(profiles, key=lambda k: (len(k), k)):
        row = profiles[key]
        if all(lit in row for lit in required) and not row <= covered:
            covered.update(row)
            yield key


def templates(profiles):
    # Only generate representatives for the one-coordinate targets of each template.
    for y in representatives(profiles, [('empty-space-property', False)]):
        yield 'open-extension', y, 'proper open dense X.compact X.ultraconnected'
        yield 'closed-extension', y, 'proper closed nowhere-dense X.has-generic-point X.separable'
        yield 'indiscrete double', y, 'proper dense ~open ~X.t0'
        yield 'particular point product', y, 'proper dense ~compact-closure'
    for y in representatives(profiles, [('t0', True)]):
        yield 'Sierpinski power', y, 'X.b-space X.spectral'
    for y in representatives(profiles, [('tychonoff-space', True)]):
        yield 'Tychonoff cube', y, 'X.dyadic X.connected X.contractible X.locally-connected'
    for y in representatives(profiles, [('zero-dimensional', True), ('t2', True)]):
        yield 'Cantor cube', y, 'X.dyadic X.zero-dimensional X.admits-topological-group-structure'
    for x in ['omega-squared-plus-one', 'fortissimo-square', 'stone-cech-naturals']:
        if x not in profiles:
            raise ValueError(f'Missing ambient space {x}')
        yield x, 'isolated points plus one limit', 'dense ~open'
    # A clopen summand preserves each of these failures in the sum.
    for p in ['connected-quasicomponents', 'cozero-complemented', 'torsion-free-homology']:
        x = next(k for k in sorted(profiles) if (p, False) in profiles[k])
        yield f'sum({x},real-line)', 'rationals', f'~X.{p} ~locally-closed'
    yield 'sum(balogh-dowker,real-line)', 'rationals', 'X.dowker ~locally-closed'
    yield 'cantor-set', 'free ultrafilter', '~Y.omega-choose-groupable'
    for x in representatives(profiles, [('discrete', False)]):
        yield x, 'one-point-space', '~open'
        yield x, 'complement of nonisolated point', 'proper dense'
    for x in representatives(profiles, [('t-d', False)]):
        yield x, 'one-point-space', '~locally-closed'


def witnesses(theory, content, profiles):
    ids = theory.variables
    operands = {(s, k): [ids[s+p] if b else -ids[s+p] for p, b in sorted(row)]
                for k, row in profiles.items() for s in ('X.', 'Y.')}
    for x, y, signs in chain(inclusions(content, profiles), templates(profiles)):
        seed = operands.get(('X.', x), []) + operands.get(('Y.', y), []) + [
            -ids[p[1:]] if p.startswith('~') else ids[p] for p in signs.split()]
        name = f'{y} in {x} ({signs})'
        if not theory.solver.solve(assumptions=seed):
            raise ValueError(f'Inconsistent inclusion {name}: '
                             f'{[theory.literals[i] for i in theory.solver.get_core()]}')
        # Unit propagation is sufficient for sound partial profiles.
        ok, extra = theory.solver.propagate(assumptions=seed)
        if not ok:
            raise ValueError(name)
        yield name, frozenset(seed + extra)


def coordinates(props):
    return [s + p for s in ('X.', 'Y.') for p in props] + REL


def index_rows(rows, ids):
    support = defaultdict(int)
    for j, (_, row) in enumerate(rows):
        for lit in row:
            if abs(lit) in ids:
                support[lit] |= 1 << j
    return support


def distinct(rows, ids, support):
    """Greedy packing, removing all rows not known to differ from the chosen one."""
    available = (1 << len(rows)) - 1
    choices = [sorted(i for i in row if abs(i) in ids) for _, row in rows]
    count = 0
    for j in sorted(range(len(rows)), key=lambda j: -len(choices[j])):
        if available & (1 << j):
            count += 1
            different = 0
            for i in choices[j]:
                different |= support[-i]
            available &= different
    return count


def projected_count(theory, ids):
    """Block only the requested bits, leaving hidden coordinates existential."""
    count = 0
    with Solver(name='g4', bootstrap_with=theory.rules.keys()) as solver:
        while solver.solve():
            model = solver.get_model()
            solver.add_clause([-model[i-1] for i in ids])
            count += 1
    return count


def survey(theory, names, rows, support, report):
    """Look for genuinely mixed gaps. Keep same-side exclusions for the upper bound."""
    counts = defaultdict(Counter)
    conflicts = defaultdict(set)
    ids = theory.variables
    if report:
        print('group', 'status', 'first', 'second', 'example', sep='\t', file=report)
    for a, b in combinations(names, 2):
        same = a[:2] in ('X.', 'Y.') and a[:2] == b[:2]
        group = 'XY' if b.startswith('Y.') else a[:1] + 'R' if a not in REL else 'RR'
        for sa, sb in product((1, -1), repeat=2):
            i, j = sa * ids[a], sb * ids[b]
            hits = support[i] & support[j]
            if hits:
                status = 'example'
            elif not theory.solver.solve(assumptions=[i, j]):
                conflicts[i].add(j)
                conflicts[j].add(i)
                status = 'excluded'
            else:
                status = 'gap'
            if same:
                continue
            if group == 'XY' and status == 'gap':
                # Is equality still possible? If so the diagonal alone could settle it.
                if theory.solver.solve(assumptions=[i, j, -ids['proper']]):
                    status = 'diagonal-gap'
            counts[group][status] += 1
            if report:
                witness = rows[(hits & -hits).bit_length()-1][0] if hits else ''
                print(group, status, ('~' if i < 0 else '') + a,
                      ('~' if j < 0 else '') + b, witness, sep='\t', file=report)
    return counts, conflicts


def block_bound(ids, conflicts, size=16):
    """Relax to disjoint blocks of pair constraints, retaining high-degree neighbours."""
    remaining = set(ids)
    bound = 1
    while remaining:
        def score(i):
            adjacent = [abs(j) for s in (i, -i) for j in conflicts[s]]
            return sum(j in block for j in adjacent), sum(j in remaining for j in adjacent), -i

        block = set()
        patterns = [set()]
        for _ in range(min(size, len(remaining))):
            i = max(remaining, key=score)
            remaining.remove(i)
            block.add(i)
            patterns = [row | {s} for row in patterns for s in (i, -i)
                        if conflicts[s].isdisjoint(row)]
        bound *= len(patterns)
    return bound


def run(content, variables, rules, profiles, props, report):
    with closing(doubled(variables, rules)) as theory:
        rows = list(witnesses(theory, content, profiles))
        print(len(rows), 'inclusions')
        names = coordinates(props)
        ids = {theory.variables[p] for p in names}
        support = index_rows(rows, ids)
        small = {theory.variables[p] for p in coordinates(CORE)} & ids
        print('Core', len(small), distinct(rows, small, support), projected_count(theory, small))
        counts, conflicts = survey(theory, names, rows, support, report)
        for group, count in counts.items():
            print(group, dict(count))
        upper = block_bound(ids, conflicts)
        print('Full', len(ids), distinct(rows, ids, support), upper, log2(upper))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--report', type=Path, help='TSV of mixed pairs and first examples')
    parser.add_argument('--all', action='store_true', help='include uncounted properties')
    args = parser.parse_args()
    content = load_content(study_manifests=False)
    variables, rules = canonical_rules(content)
    props = sorted(p for p, prop in content.properties.items() if args.all or prop.counted)
    with closing(Theory(variables, rules)) as theory:
        profiles = {k: theory.consequences(facts, k) for k, facts in named_profiles(content)}
    with args.report.open('w') if args.report else nullcontext() as report:
        run(content, variables, rules, profiles, props, report)


if __name__ == '__main__':
    main()
