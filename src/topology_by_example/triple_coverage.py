"""Stream all signed triples meeting a given list of properties.

Use the unconditional theory and *the same profiles* as the pair audit. A
nonempty intersection of three support masks identifies an actual witness.
After excluding impossible pairs, one SAT closure per pair settles all of
its forced third signs. Satisfiable triples without examples are gaps.
No conditional statements are combined in this calculation.
"""
from __future__ import annotations

from collections import Counter
import csv
from itertools import product
from math import comb

from .pair_coverage import Literal, Theory


def _name(literal: Literal) -> str:
    return ('' if literal[1] else '~') + literal[0]


def _obstructions(pairs):
    excluded = set()
    for (a, *rest), answer in pairs.items():
        if len(rest) == 1 and '' in answer.refutations:
            b = rest[0]
            excluded.update(((a, b), (b, a)))
    return excluded


def signed_triples(theory: Theory, support, pairs, properties, focus):
    """Yield a triple, its outcome and, for gaps, the least support of a pair.

    Put the requested properties first so a triple touching several of them
    is processed once. The pairs argument must cover all signed pairs from
    this theory. Pair exclusions are separated from genuinely ternary ones.
    """
    focus = sorted(set(focus))
    if not focus or not set(focus).issubset(properties):
        raise ValueError('The focus must be a nonempty subset of the properties')
    order = focus + sorted(set(properties) - set(focus))
    excluded = _obstructions(pairs)
    signs = [[(p, True), (p, False)] for p in order]
    for i in range(len(focus)):
        for j in range(i + 1, len(order) - 1):
            for a, b in product(signs[i], signs[j]):
                ab = support.get(a, 0) & support.get(b, 0)
                blocked = (a, b) in excluded
                forced = None
                for choices in signs[j + 1:]:
                    for c in choices:
                        q = a, b, c
                        if ab & support.get(c, 0):
                            yield q, 'witness', None
                        elif blocked or (a, c) in excluded or (b, c) in excluded:
                            yield q, 'pair exclusion', None
                        else:
                            if forced is None:
                                forced = theory.consequences((a, b))
                            if (c[0], not c[1]) in forced:
                                yield q, 'triple exclusion', None
                                continue
                            mask = support.get(c, 0)
                            least = min(ab.bit_count(), (support.get(a, 0) & mask).bit_count(),
                                        (support.get(b, 0) & mask).bit_count())
                            yield q, 'missing' if least else 'missing pair', least


def report(directory, theory, support, pairs, properties, focus, *, progress=lambda _: None):
    """Save a compact audit with a gap list suitable for targeted replay."""
    focus = set(focus)
    totals = Counter()
    per_property = {p: Counter() for p in sorted(focus)}
    last = None
    with (directory / 'triple-gaps.csv').open('w', newline='', encoding='utf8') as f:
        writer = csv.writer(f)
        writer.writerow(('a', 'b', 'c', 'min_pair_support'))
        for q, status, least in signed_triples(theory, support, pairs, properties, focus):
            if last != q[0][0]:
                last = q[0][0]
                progress(f'Triples with {last} ({sum(totals.values())} processed)')
            totals[status] += 1
            for p, _ in q:
                if p in per_property:
                    per_property[p][status] += 1
            if least is not None:
                writer.writerow((*map(_name, q), least))
    n = len(properties)
    if sum(totals.values()) != 8 * (comb(n, 3) - comb(n - len(focus), 3)):
        raise RuntimeError('Incomplete triple audit')
    outcomes = ('witness', 'pair exclusion', 'triple exclusion', 'missing', 'missing pair')
    with (directory / 'triple-summary.csv').open('w', newline='', encoding='utf8') as f:
        writer = csv.writer(f)
        writer.writerow(('property', *outcomes))
        for name, counts in [('all', totals), *per_property.items()]:
            writer.writerow((name, *(counts[k] for k in outcomes)))
    progress(f'{sum(totals.values())} signed triples {dict(totals)}')
    return totals
