"""Sample or count the informal dispersion pilot and look up checked alternatives.

Only the separate checked index refers to a machine-verified witness.
Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
"""
import argparse
import csv
import json
import random
from collections import Counter
from pathlib import Path

HERE = Path(__file__).resolve().parent
PROPS = json.loads((HERE / 'lean' / 'properties.json').read_text())
KEYS = ''.join(PROPS)
ALL = frozenset(KEYS)
PRIOR = {key: {name: (frozenset(p), frozenset(n)) for name, (p, n) in pool.items()}
         for key, pool in json.loads((HERE / 'prior.json').read_text()).items()}
CORE = {
    'z': 'Hilbert cube', 'p': 'compact star on aleph-one arms',
    'a': 'countable weak star', 'g': 'metric bouquet of suspended projective planes',
    't': 'five-sheet presentation complex', 'h': 'Klein bottle attachment K',
    'F': 'closed half-line',
}
DISPERSED = {
    'a': 'countable weak star', 'b': 'open extension of the rationals',
    'p': 'open extension of a discrete aleph-one', 'z': 'open extension of RSW',
    'w': 'open extension of the strong ultrafilter space',
    's': 'closed extension of discrete naturals', 'c': 'three-point upper fork',
    't': 'face poset of the five-sheet complex', 'F': 'closed half-line',
}


def failures(codes, row):
    return [name for prop, name in codes.items() if prop not in row]


def thick(row):
    if 'A' not in row and set('lFm') <= row:
        return None
    core = ['unit interval'] + failures(CORE, row)
    if 'A' in row and 'l' not in row:
        core.append('comb')
    pieces = ['prism over wedge of ' + ', '.join(core)]
    if 'w' not in row:
        pieces.append('replace point by compact star on 2^c arms')
    if 's' not in row:
        pieces.append('replace point by metric star on aleph-one arms')
    if 'b' not in row:
        pieces.append('attach finite-support cube with extra point times interval')
    if 'c' not in row:
        pieces.append('attach cone over two exceptional corners')
    nonarc = 'A' not in row and 'l' in row
    if 'm' not in row:
        pieces.append('attach ' + ('restricted' if nonarc else 'unrestricted') + ' corner cube')
    elif nonarc:
        pieces.append('double boundary point')
    if 'A' not in row and 'l' not in row:
        pieces.append('multiply by Sierpinski space')
    if 'C' in row:
        pieces.append('append interval')
    return 'ZFC', 'prism', pieces


def dispersed(row):
    if row & set('Al') or ('C' not in row and 'F' in row):
        return None
    if 'c' in row and (not set('ts') <= row or 'F' in row and 'h' not in row):
        return None
    parts = ['Sierpinski space'] + failures(DISPERSED, row)
    if 'h' not in row:
        parts.append('disc face space' if 'F' in row else 'circle')
    if 'm' not in row:
        parts.append('closed sine curve' if 'g' in row else 'shrinking bouquet of closed sine curves')
    elif 'g' not in row:
        if 'F' in row:
            return None
        if 'C' not in row:
            parts.append('discrete naturals')
        elif 'c' not in row:
            parts.append('double suspension poset')
        elif 'h' not in row:
            parts.append('locally finite chain of circles')
        else:
            return None
    if 'C' not in row:
        return 'ZFC', 'sum', parts + ['unit interval', 'unit interval']
    return 'ZFC', 'bridge', parts


def prior(row):
    for key, pool in PRIOR.items():
        ctx, how = key.split()
        if how == 'direct':
            for name, (p, n) in pool.items():
                if p == row and n == ALL - row:
                    return ctx, 'prior direct', [name]
            continue
        if how == 'bridge' and 'C' not in row or how == 'sum' and row & set('AFC'):
            continue
        mask = ALL - set('C' if how == 'bridge' else 'AFC')
        need = mask - row
        pieces = []
        for name, (p, n) in pool.items():
            if row & mask <= p and n & need:
                pieces.append(name)
                need -= n
        if not need:
            if how == 'sum':
                pieces.extend(['unit-interval', 'unit-interval'])
            return ctx, 'prior ' + how, pieces or ['unit-interval']
    return None


def construct(row, include_prior=True):
    if not row <= ALL:
        raise ValueError('unknown coordinates')
    if 'D' not in row:
        return thick(row)
    result = dispersed(row)
    if result is None and include_prior:
        result = prior(row)
    return result


def bits(number):
    return frozenset(c for i, c in enumerate(KEYS) if number >> i & 1)


def compact(row):
    return ''.join(c for c in KEYS if c in row)


def check(path=None):
    totals = Counter()
    table = Counter()
    export = []
    for i in range(1 << len(KEYS)):
        row = bits(i)
        r = construct(row)
        ctx, how, parts = r or ('', 'open', [])
        totals[ctx, how] += 1
        group = ''.join(str(int(x in row)) for x in 'AFC')
        table[group, 'D' in row] += int(bool(r))
        if path:
            export.append((i, compact(row), compact(ALL-row), ctx, how, ' | '.join(parts)))
    if path:
        with open(path, 'w', newline='', encoding='utf-8') as f:
            writer = csv.writer(f)
            writer.writerow(('row_id','true','false','context','method','recipe'))
            writer.writerows(export)
    print('AFC    D false   D true')
    for k in sorted({k for k, _ in table}):
        print(f'{k}     {table[k, False]:5}    {table[k, True]:5}')
    for k, ct in sorted(totals.items()):
        print(*k, ct)
    size = sum(totals.values())
    witnessed = size - totals['', 'open']
    independent = sum(n for (ctx, how), n in totals.items()
                      if ctx == 'ZFC' and not how.startswith('prior'))
    for name, n in [('Two families alone', independent), ('Union', witnessed)]:
        print(f'Informal estimate ({name})  {n}/{size} = {n/size:.5%}')
    assert independent == 34112 and witnessed == 34476 and 2 * independent >= size


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    action = parser.add_mutually_exclusive_group()
    action.add_argument('--true', help='letters for the true properties, case sensitive')
    action.add_argument('--row', type=int, help='row number 0 to 65535')
    action.add_argument('--check', action='store_true')
    action.add_argument('--csv', help='write all rows, including unresolved ones')
    action.add_argument('--list', action='store_true')
    parser.add_argument('--seed', type=int, help='optional seed for uniform sampling')
    args = parser.parse_args()
    if args.check or args.csv:
        check(args.csv)
    elif args.list:
        for k, p in PROPS.items():
            print(k, p)
    else:
        if args.true is not None:
            row = frozenset(args.true)
            if not row <= ALL:
                parser.error('use letters from --list')
        else:
            number = args.row if args.row is not None else random.Random(args.seed).randrange(65536)
            if not 0 <= number < 65536:
                parser.error('row out of range')
            row = bits(number)
        from lean.checked_rows import bridge_rows, extra_rows

        number = sum(1 << KEYS.index(k) for k in row)
        print('Row', number)
        print('True', *(PROPS[c] for c in compact(row)))
        print('False', *(PROPS[c] for c in compact(ALL - row)))
        result = construct(row)
        if result:
            context, method, parts = result
            print('Informal recipe', context, method)
            for n, piece in enumerate(parts, 1):
                print(n, piece)
        else:
            print('Unresolved by this search.')

        for i, _, _, theorem, recipe in (*bridge_rows(), *extra_rows()):
            if i == number:
                print('Checked witness', 'TopologyByExample.Pilot.' + theorem)
                print(recipe)
                break
        else:
            print('No witness in the checked dispersion families.')
