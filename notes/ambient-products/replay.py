"""Run with uv run python notes/ambient-products/replay.py from the repository root."""
import csv
import argparse
from itertools import product
from pathlib import Path

from pysat.solvers import Solver
from topology_by_example.content import evaluate, load_content, parse_expr
from topology_by_example.profile_dag import OperatorEngine, extract_theory_cnf
from topology_by_example.profile_seeds import verified_values
from topology_by_example.recipe_validation import validate_unconditional_recipe
from topology_by_example.sparse_studies import prefetch_recipes, recipe_pattern

root = Path(__file__).resolve().parent

def signs(text):
    return {s.lstrip('~'): not s.startswith('~') for s in text.split()}


basis, rest = map(signs, (root / 'ambient.txt').read_text().strip().split('\n\n'))
ambient = basis | rest
assert len(ambient) == 121 and len(basis) == 24
H = 'product(hewitt-telophase,circle)'
G = 'sparse-gap-grid'
L = 'open-long-ray-plus-sparse-gap-grid'
U = 'uncountably-many-copies-of-sparse-gap-grid'
I = 'two-point-indiscrete'
S = 'sierpinski-space'
W = 'paired-fan-wings'
D = 'divisor-topology'
loop = 'hewitt-star-indiscrete-loop'
target = ['countable-extent', 'collectionwise-hausdorff', 'limit-point-compact']
connection = ['connected', 'path-connected', 'locally-connected', 'locally-path-connected']
cols = 'connected path-connected t0 r0 t1 collectionwise-hausdorff countable-extent has-isolated-point'.split()
truth = (True, False)


def compose(op, expr, *others):
    for other in others:
        if other:
            expr = f'{op}({expr},{other})'
    return expr


def leaves():
    for conn, path in [(True, True), (True, False), (False, False)]:
        for t0, r0 in product(truth, repeat=2):
            for cwh in ([False] if t0 and r0 else [False, True]):
                for ext, iso in ([(None, None)] if conn else
                                 product(([None] if cwh else truth), truth)):
                    if conn or cwh:
                        base = compose('product', H, G if conn and not path else None)
                        if cwh:
                            x = compose('product', base, D if t0 else (None if r0 else S),
                                        None if t0 else I)
                            if not conn:
                                x = compose('sum', x, 'discrete-three' if iso else x)
                            elif path and not t0 and not r0:
                                x = f'indiscrete-double(product({H},{W}))'
                        else:
                            x = compose('product', base, {
                                (True, True): None, (True, False): S,
                                (False, True): loop, (False, False): W,
                            }[t0, r0])
                    else:
                        x = compose('sum', L, None if ext else U, None if r0 else 'gap-grid',
                                    None if t0 else I, 'discrete-three' if iso else None)
                    row = (conn, path, t0, r0, t0 and r0, cwh, ext, iso)
                    yield ''.join('?' if v is None else '+' if v else '-' for v in row), x


def verified(c, x):
    e = parse_expr(x)
    validate_unconditional_recipe(c, e)
    row = evaluate(c, e)
    assert not row.contradictions
    return verified_values(row)


def replay(c):
    trials = dict(leaves())
    assert len(trials) == 36
    checked = prefetch_recipes(c, [(x, ()) for x in trials.values()])
    for pattern, x in trials.items():
        claimed = {p: v == '+' for p, v in zip(cols, pattern) if v != '?'}
        expected = ambient | claimed
        values = verified(c, x)
        diff = [p for p, v in expected.items() if values.get(p) != v]
        assert not diff, (pattern, x, diff)
        result, _ = recipe_pattern(c, tuple(expected), x, checked=checked)
        assert result == sum(1 << i for i, v in enumerate(expected.values()) if v)
    print(len(trials), 'unconditional recipes checked, including every ambient sign', flush=True)
    # Witness two endpoints in the same path-connected, non-T0, non-R0 row.
    for sign, x in [(False, f'product({H},{W})'), (True, f'indiscrete-double(product({H},{W}))')]:
        expected = ambient | dict.fromkeys(connection, True) | dict.fromkeys(target, sign)
        expected.update(dict.fromkeys(['t0', 'r0', 't1', 'has-isolated-point'], False))
        values = verified(c, x)
        assert all(values.get(p) == v for p, v in expected.items())
    assert verified(c, f'sum({L},rationals)')['open-components'] is False
    return trials


def literals(th, data, slot=0):
    return [(1 if value else -1) * (th.var[p] + slot * th.nvars) for p, value in data.items()]


def verify_partition(th, trials):
    """Exclude any omitted pattern with unconditional catalogue implications."""
    a = literals(th, basis)
    with Solver(name='g4', bootstrap_with=th.zfc_clauses) as s:
        assert s.solve(assumptions=a)
        assert all(not s.solve(assumptions=a + [-v]) for v in literals(th, ambient))
        feasible = set()
        for signs in product('+-', repeat=6):
            data = {p: sign == '+' for p, sign in zip(cols, signs)}
            if s.solve(assumptions=a + literals(th, data)):
                feasible.add(''.join(signs))
        assert feasible == {k[:6] for k in trials}
        assert len(feasible) == 21
        for k in trials:
            path = {p: v == '+' for p, v in zip(cols, k) if v != '?'}
            assert s.solve(assumptions=a + literals(th, path)), k
            s.add_clause([-v for v in literals(th, path)])
        assert not s.solve(assumptions=a)
    for k, j in product(trials, repeat=2):
        assert k == j or any({x, y} == {'+', '-'} for x, y in zip(k, j))
    print('21 six-property patterns, all covered. 36 disjoint leaves, no omissions.', flush=True)


def relation(th, solver, start, before, after, props):
    """Return all truth-value pairs still allowed by the indicated clauses."""
    assert solver.solve(assumptions=start)
    def possible(p, u, v):
        return solver.solve(assumptions=start + literals(th, {p: u}, before)
                            + literals(th, {p: v}, after))
    output = {}
    for p in sorted(props):
        output[p] = ' '.join(f'{u}{v}' for u, v in product([0, 1], repeat=2)
                             if possible(p, u, v))
        assert output[p]
    return output


def check_output(th, solver, start, slot):
    assert solver.solve(assumptions=start)
    missing = [p for p, value in ambient.items()
               if solver.solve(assumptions=start + literals(th, {p: not value}, slot))]
    assert not missing, missing


def operators(c, th, ops):
    """Use only catalogue rules, including reflection on the indiscrete double."""
    free = set(c.counted_properties) - set(ambient)
    assert len(free) == 152
    result = {}
    a = literals(th, basis)
    with Solver(name='g4', bootstrap_with=ops['indiscrete-double'].clauses) as s:
        check_output(th, s, a, 1)
        d = relation(th, s, a, 0, 1, free)
        assert all(d[p] == '00 11' for p in connection + ['r0', 'open-path-components'])
        assert all(d[p] == '01 11' for p in target)
        assert sum(v == '00 11' for v in d.values()) == 112
        result['indiscrete-double'] = d

    z = verified(c, 'hewitt-telophase')
    circle = verified(c, 'circle')
    assert z['r1'] is False
    assert all(circle[p] for p in ['t2', 'connected', 'at-least-three-points'])
    Hfacts = verified(c, H)
    extra = {'empty-space-property': False, 'open-components': True}
    with Solver(name='g4', bootstrap_with=ops['product'].clauses) as s:
        start = literals(th, Hfacts) + literals(th, extra, 1)
        check_output(th, s, start, 2)
        report = relation(th, s, start, 1, 2, c.counted_properties)
        for p in connection + ['t0', 'r0', 't1', 'open-path-components']:
            assert report[p] == '00 11', (p, report[p])
        result['H-times-Y'] = {p: report[p] for p in free}
        assert not s.solve(assumptions=start + literals(th, {'nowhere-locally-compact': True}, 1)
                           + literals(th, {'nowhere-locally-compact': False}, 2))
        for p in target:
            assert not s.solve(assumptions=start + literals(th, {'has-closed-point': False}, 1)
                               + literals(th, {p: False}, 2))

    # In each use the right factor is exactly ((Z × circle) × K).
    for k in (D, 'cofinite-cross-large'):
        assert verified(c, k)['empty-space-property'] is False
        factor = verified(c, f'product({H},{k})')
        assert basis['r1'] is False and z['empty-space-property'] is False
        with Solver(name='g4', bootstrap_with=ops['product'].clauses) as s:
            start = a + literals(th, factor, 1)
            check_output(th, s, start, 2)
            profile = relation(th, s, start, 0, 2, free)
            assert all(profile[p] == '00 11' for p in connection + ['t0', 'open-path-components'])
            if k == D:
                assert all(profile[p] == '01 11' for p in target)
                assert profile['r0'] == '00 10'
            else:
                assert all(profile[p] == '00 11' for p in ('t1', 'r0'))
                assert profile['nowhere-locally-compact'] == '01 11'
            result[k] = profile
    with Solver(name='g4', bootstrap_with=ops['sum'].clauses) as s:
        check_output(th, s, a + literals(th, extra, 1), 2)
    for name, report in result.items():
        print(name, 'preserves both signs for', sum(v == '00 11' for v in report.values()),
              'properties, forces true', sorted(p for p, v in report.items() if v == '01 11'))
    return result


def tables(output, trials, reports):
    output.mkdir(parents=True, exist_ok=True)
    with (output / 'leaves.csv').open('w', newline='') as f:
        out = csv.writer(f)
        out.writerow([*cols, 'recipe'])
        for k, expr in trials.items():
            out.writerow([*k, expr])
    with (output / 'effects.csv').open('w', newline='') as f:
        out = csv.writer(f)
        out.writerow(['property', *reports])
        for p in sorted(reports['indiscrete-double']):
            out.writerow([p, *(r[p] for r in reports.values())])


if __name__ == '__main__':
    c = load_content(study_manifests=False)
    trials = replay(c)
    theory = extract_theory_cnf(c)
    verify_partition(theory, trials)
    with OperatorEngine(c, theory, only={'sum', 'product', 'indiscrete-double'}) as engine:
        reports = operators(c, theory, engine.operators)
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path)
    args = parser.parse_args()
    if args.output:
        tables(args.output, trials, reports)
