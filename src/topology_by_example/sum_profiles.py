"""Witness projected assignments by finite disjoint sums of nonempty spaces.

For most coordinates the truth value on a sum is the conjunction of the
values on the summands, sometimes after reversing the sign. It suffices to
know *one* negative summand, even if the others have no value. For some
positive conclusions the summands after the first have to satisfy an extra
hypothesis. Check these rules against the compiled transfer theory first.

The count is a lower bound. A sum may realise additional assignments where
these particular sufficient conditions do not apply. All inputs come from
the unconditional witness index of implication_audit.
"""
from __future__ import annotations

import csv
import json
from collections import Counter
from collections.abc import Iterable, Iterator, Mapping, Sequence
from dataclasses import dataclass
from pathlib import Path

from pysat.solvers import Solver

from .implication_audit import complete_profiles
from .pair_coverage import Literal
from .profile_dag import CompiledOperator, OperatorEngine, TheoryCNF, extract_theory_cnf

_EMPTY = 'empty-space-property'

# Hints for coordinates where a conjunction may need an extra hypothesis.
# Each hint must pass the SAT checks below before it can be used.
_GUARDS = {
    'gamma-space': 'strategically-rothberger',
    'delta-space': 'strategically-rothberger',
    'omega-hurewicz': 'strategically-menger',
    'lindelof-square': 'productively-lindelof',
    'lindelof-deleted-square': 'productively-lindelof',
    'powerfully-lindelof': 'compact',
    'projectively-gamma': 'functionally-countable',
}


@dataclass(frozen=True)
class Rule:
    """The lead summand need not have the guard property."""

    positive: bool = True
    guard: str | None = None
    fixed: bool | None = None


def check_rules(theory: TheoryCNF, op: CompiledOperator, coords: Sequence[str]) -> dict[str, Rule]:
    """Certify the two negative reflections and the (possibly guarded) positive rule."""
    if op.operator_id != 'sum' or op.arity != 2:
        raise ValueError('Expected the binary disjoint sum')
    if not coords or len(set(coords)) != len(coords) or not set(coords) <= theory.var.keys():
        raise ValueError('Expected distinct known coordinates')
    var = theory.var
    rules = {}
    with Solver(name='m22', bootstrap_with=op.clauses) as solver:
        def implies(a: int, b: int, result: int, guard: int = 0) -> bool:
            trial = [('arg1', a), ('arg2', b), ('arg2', guard), ('result', -result)]
            assumptions = [op.lit_for(k, abs(v), v > 0) for k, v in trial if v]
            return not solver.solve(assumptions=assumptions)

        # The left fold can reuse the same nonemptiness assumption at every step.
        for name in ('arg1', 'arg2'):
            solver.add_clause([-op.var_for(name, var[_EMPTY])])
        if not solver.solve() or not implies(0, 0, -var[_EMPTY]):
            raise ValueError('Cannot verify nonempty sums')
        for p in coords:
            for sign in (True, False):
                lit = var[p] if sign else -var[p]
                if implies(0, 0, lit):
                    rules[p] = Rule(fixed=sign)
                    break
                if not (implies(-lit, 0, -lit) and implies(0, -lit, -lit)):
                    continue
                if implies(lit, lit, lit):
                    rules[p] = Rule(positive=sign)
                    break
                guard = _GUARDS.get(p)
                if sign and guard in var and implies(lit, lit, lit, var[guard]):
                    rules[p] = Rule(guard=guard)
                    break
            else:
                raise ValueError(f'No certified finite sum rule for {p}')
    return rules


def _indices(x: int) -> Iterator[int]:
    while x:
        b = x & -x
        yield b.bit_length() - 1
        x ^= b


def _compress(keys: Sequence[str], live: int, columns: Sequence[int]) -> tuple[list[str], list[int]]:
    """Keep the shortest recipe per distinct operand, including unknowns and guards."""
    # Transpose the support masks one byte at a time. Indexing large integers
    # repeatedly with shifts is quadratic in the number of examples.
    size = (len(keys) + 7) // 8
    masks = [x.to_bytes(size, 'little') for x in columns]
    rows = {}
    for block, byte in enumerate(live.to_bytes(size, 'little')):
        if not byte:
            continue
        group = [col[block] for col in masks]
        for j in _indices(byte):
            key = keys[8 * block + j]
            row = sum(1 << i for i, col in enumerate(group) if col >> j & 1)
            if row not in rows or len(key) < len(rows[row]):
                rows[row] = key
    rows = sorted(rows.items(), key=lambda pair: (len(pair[1]), pair[1]))
    out = [sum(1 << i for i, (row, _) in enumerate(rows) if row >> j & 1)
           for j in range(len(columns))]
    return [key for _, key in rows], out


class SumIndex:
    """Each column is a bit mask of verified summands, indexed by recipe."""

    def __init__(self, rules: Mapping[str, Rule], keys: Sequence[str],
                 support: Mapping[Literal, int], theory: TheoryCNF):
        self.coords = list(rules)
        self.bits = {p: 1 << i for i, p in enumerate(self.coords)}
        self.fixed = sum(self.bits[k] for k, r in rules.items() if r.fixed is not None)
        self.fixed_yes = sum(self.bits[k] for k, r in rules.items() if r.fixed)
        self.flip = sum(self.bits[k] for k, r in rules.items() if not r.positive and r.fixed is None)
        self.vary = ((1 << len(rules)) - 1) ^ self.fixed
        live = support.get((_EMPTY, False), 0)
        columns = []
        for k, rule in rules.items():
            yes = support.get((k, rule.positive), 0)
            no = support.get((k, not rule.positive), 0)
            if yes & no:
                raise ValueError(f'Inconsistent profile for {k}')
            columns.extend((yes, no, support.get((rule.guard, True), 0)))
        self.keys, cols = _compress(keys, live, columns)
        self.all = (1 << len(self.keys)) - 1
        self.yes, self.no = cols[::3], cols[1::3]
        self.guards = {}
        # A guard can be omitted when some independently secured property
        # implies this conclusion on the final sum. Never use a cycle here.
        secured = [k for k, rule in rules.items() if not rule.guard]
        with Solver(name='m22', bootstrap_with=theory.zfc_clauses) as sat:
            for k in _GUARDS:
                if k not in rules or not rules[k].guard:
                    continue
                need = self.bits[k]
                yes, no = 0, 0
                for j in secured:
                    lit = theory.var[j] if rules[j].positive else -theory.var[j]
                    if not sat.solve(assumptions=[lit, -theory.var[k]]):
                        yes |= self.bits[j]
                    if not sat.solve(assumptions=[-lit, -theory.var[k]]):
                        no |= self.bits[j]
                self.guards[need] = cols[3 * self.coords.index(k) + 2], yes, no
                secured.append(k)
        if any(rule.guard and self.bits[k] not in self.guards for k, rule in rules.items()):
            raise ValueError('Unknown guard')

    def _roles(self, yes: int, no: int, eligible: int) -> tuple[int, int]:
        """Choose the first summand and a pool that can be appended in any order."""
        pool = eligible
        for bit, (mask, pos, neg) in self.guards.items():
            if yes & bit and not (pos & yes or neg & no):
                pool &= mask
                if not pool:
                    return 0, 0
        # Only the first summand can supply a negative missing from the pool.
        for i in _indices(no):
            if not pool & self.no[i]:
                eligible &= self.no[i]
                if not eligible:
                    return 0, 0
        return eligible, pool

    def example(self, query: Mapping[str, bool]) -> str | None:
        """Return a recipe for any signed conjunction, or None when the search fails."""
        yes = sum(self.bits[k] for k, y in query.items() if y)
        no = sum(self.bits[k] for k, y in query.items() if not y)
        if yes & (self.fixed ^ self.fixed_yes) or no & self.fixed_yes:
            return None
        select = yes | no
        yes ^= self.flip & select
        no ^= self.flip & select
        eligible = self.all
        for i in _indices(yes & self.vary):
            eligible &= self.yes[i]
        first, pool = self._roles(yes & self.vary, no & self.vary, eligible)
        if not first:
            return None

        def choose(mask):
            return (mask & -mask).bit_length() - 1

        chosen = [choose(first)]
        for i in _indices(no & self.vary):
            if not any((self.no[i] >> j) & 1 for j in chosen):
                chosen.append(choose(pool & self.no[i]))
        if len(chosen) == 1:
            # Fixed coordinates and nonemptiness were checked on a binary sum.
            chosen.append(choose(pool))
        recipe = self.keys[chosen[0]]
        for j in chosen[1:]:
            recipe = f'sum({recipe},{self.keys[j]})'
        return recipe

    def assignments(self) -> Iterator[int]:
        """Yield every full profile certified by the sum rules exactly once.

        Work in the order in which a positive value requires every summand.
        Any coordinate for which no eligible summand has a negative value
        must be positive. Restrict to summands known positive there, then
        repeat to a fixed point. A branch dies if a forced bit was already
        excluded. At each fixed point test the guards, and branch by the
        first extra positive coordinate. A failed guard only rules out the
        current row, as another property can make the guard redundant.
        """
        order = sorted(_indices(self.vary), key=lambda j: self.yes[j].bit_count())
        yes, no = self.yes, self.no

        def visit(row, eligible, excluded, start):
            while eligible:
                before = eligible
                for j in order:
                    if row >> j & 1 or eligible & no[j]:
                        continue
                    if excluded >> j & 1:
                        return
                    row |= 1 << j
                    eligible &= yes[j]
                    if not eligible:
                        return
                if eligible == before:
                    break
            if not eligible:
                return
            if self._roles(row, self.vary ^ row, eligible)[0]:
                yield (row ^ self.flip) | self.fixed_yes
            for i in range(start, len(order)):
                j = order[i]
                if not (row >> j & 1):
                    smaller = eligible & yes[j]
                    if smaller:
                        yield from visit(row | (1 << j), smaller, excluded, i + 1)
                    excluded |= 1 << j

        yield from visit(0, self.all, 0, 0)


def _signed(literals: Iterable[str], coords: Sequence[str]) -> dict[str, bool]:
    signs = {}
    for lit in literals:
        p, sign = lit.removeprefix('~'), not lit.startswith('~')
        if p not in coords:
            raise ValueError(f'Not in this projection: {p}')
        if signs.setdefault(p, sign) != sign:
            raise ValueError(f'Contradictory request for {p}')
    return signs


def count_profiles(index: SumIndex, direct: Mapping[int, str], split: Sequence[str],
                   output: Path | None = None) -> dict:
    """Count distinct witnessed profiles and optionally store masks for later set operations."""
    rows = set(index.assignments())
    via_sum = len(rows)
    rows.update(direct)
    groups = Counter(' '.join(p if row & index.bits[p] else '~' + p for p in split) for row in rows)
    if output is not None:
        with output.open('w', encoding='utf8', newline='') as out:
            out.write(' '.join(index.coords) + '\n')
            for row in sorted(rows):
                out.write(f'{row:0{len(index.coords)}b}'[::-1] + '\n')
    return {'direct': len(direct), 'sums': via_sum, 'union': len(rows),
            'by_slice': dict(sorted(groups.items()))}


def main() -> None:
    from argparse import ArgumentParser

    from .content import load_content

    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--audit', type=Path, required=True,
                        help='fresh implication_audit output directory')
    parser.add_argument('--split', nargs='*', default=[], help='group counts by truth values')
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument('--example', nargs='+', help='find a witness for this signed conjunction')
    mode.add_argument('--write', type=Path,
                      help='export the coordinate list and distinct witnessed bit strings')
    args = parser.parse_args()
    with (args.audit / 'witnesses.csv').open(encoding='utf8', newline='') as source:
        coords = next(csv.reader(source))[2:]
    data = json.loads((args.audit / 'support.json').read_text(encoding='utf8'))
    keys = data['examples']
    support = {(lit.removeprefix('~'), not lit.startswith('~')): int(mask, 16)
               for lit, mask in data['support'].items()}
    try:
        query = _signed(args.example or (), coords)
    except ValueError as exc:
        parser.error(str(exc))
    if query:
        hits = (1 << len(keys)) - 1
        for fact in query.items():
            hits &= support[fact]
        if hits:
            print(keys[next(_indices(hits))])
            return
    if not set(args.split).issubset(coords) or len(args.split) != len(set(args.split)):
        parser.error('Expected distinct split coordinates in the projection')
    content = load_content()
    if content.problems:
        raise SystemExit(content.problems[:10])
    theory = extract_theory_cnf(content)
    with OperatorEngine(content, theory, only={'sum'}) as engine:
        rules = check_rules(theory, engine.operators['sum'], coords)
    index = SumIndex(rules, keys, support, theory)
    if query:
        print(index.example(query) or 'No witness found by this search')
        return
    direct = complete_profiles(coords, keys, support)
    print(json.dumps(count_profiles(index, direct, args.split, args.write), indent=2))


if __name__ == '__main__':
    main()
