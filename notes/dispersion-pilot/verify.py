"""Compare the proposed recipes with the checked index.

This checks combinatorics only. No assertion here verifies an informal lemma.
Written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
"""
import argparse
from collections import Counter
from lean.checked_rows import PATTERNS, accepts, lookup, rows
from pilot import ALL, PRIOR, PROPS, bits, construct, compact

# Starting with an all-positive profile, each choice removes the listed signs.
PRISM = {
    'unit interval': '',
    'Hilbert cube': 'z',
    'compact star on aleph-one arms': 'p',
    'countable weak star': 'a',
    'metric bouquet of suspended projective planes': 'g',
    'Klein bottle attachment K': 'h',
    'five-sheet presentation complex': 't',
    'closed half-line': 'F',
    'comb': 'l',
    'replace point by compact star on 2^c arms': 'w',
    'replace point by metric star on aleph-one arms': 's',
    'attach finite-support cube with extra point times interval': 'b',
    'attach cone over two exceptional corners': 'c',
    'attach restricted corner cube': 'Am',
    'attach unrestricted corner cube': 'm',
    'double boundary point': 'AF',
    'multiply by Sierpinski space': 'Al',
}
DISPERSION = {
    'Sierpinski space': 'Al',
    'countable weak star': 'a',
    'open extension of the rationals': 'Alb',
    'open extension of a discrete aleph-one': 'Alp',
    'open extension of RSW': 'Alz',
    'open extension of the strong ultrafilter space': 'Alw',
    'closed extension of discrete naturals': 'Alsc',
    'three-point upper fork': 'Alc',
    'face poset of the five-sheet complex': 'Alct',
    'closed half-line': 'F',
    'disc face space': 'Alch',
    'circle': 'hF',
    'closed sine curve': 'Alm',
    'shrinking bouquet of closed sine curves': 'Almg',
    'discrete naturals': 'AFg',
    # Only used where F is already false. Swapping the last two poles
    # and acting without fixed points on all earlier levels works too.
    'double suspension poset': 'AlcgF',
    'locally finite chain of circles': 'ghF',
    'unit interval': '',
}


def readback(ctx, how, recipe):
    if how == 'prism':
        assert ctx == 'ZFC' and recipe[0].startswith('prism over wedge of unit interval')
        choices = recipe[0].removeprefix('prism over wedge of ').split(', ') + recipe[1:]
        pos = ALL - {'D'}
        if choices[-1] == 'append interval':
            choices.pop()
        else:
            pos -= {'C'}
        if 'multiply by Sierpinski space' in choices:
            assert choices[-1] == 'multiply by Sierpinski space'
        for part in choices:
            pos -= set(PRISM[part])
        return pos
    old = how.startswith('prior ')
    method = how.removeprefix('prior ')
    if old:
        pool = PRIOR[ctx + ' ' + method]
    else:
        assert ctx == 'ZFC'
        pool = {k: (ALL-set(n)-{'C'}, set(n)) for k, n in DISPERSION.items()}
    if method == 'direct':
        name, = recipe
        assert pool[name][0] == ALL - pool[name][1]
        return pool[name][0]
    if method == 'sum':
        assert len(recipe) >= 2 and all('interval' in part for part in recipe[-2:])
        pos, neg = ALL - set('AFC'), set('AFC')
    else:
        assert method == 'bridge' and recipe and 'discrete naturals' not in recipe
        pos, neg = ALL - {'C'}, set()
    for part in recipe:
        p, n = pool[part]
        assert not p & n
        pos &= p
        neg |= n - {'C'}
    if method == 'bridge':
        pos |= {'C'}
    assert pos == ALL - neg
    return pos


def check():
    # Calculate both family sizes independently from their defining sign patterns.
    counts = Counter()
    checked = set()
    examples = {}
    for i, pos, neg, theorem, recipe in rows():
        assert i not in checked and set(pos) == bits(i) and set(neg) == ALL - bits(i)
        checked.add(i)
        examples.setdefault(theorem, (i, recipe))
    for theorem, (i, recipe) in examples.items():
        assert lookup(i) == (theorem, recipe)
    assert len(checked) == 34959
    added = Counter()
    prior = Counter()
    affected = Counter()
    for i in range(65536):
        assert (i in checked) == accepts(i)
        row = bits(i)
        r = construct(row)
        if 'D' not in row:
            predicted = not ('A' not in row and set('lFm') <= row)
        else:
            predicted = (not row & set('Al')
                         and ('F' not in row or 'C' in row)
                         and ('c' not in row or (set('st') <= row and
                              ('h' in row or 'F' not in row)))
                         and ('g' in row or 'm' not in row or
                              ('F' not in row and not set('cCh') <= row)))
        assert predicted == bool(r and not r[1].startswith('prior')), compact(row)
        if i in checked and not r:
            added["D+" if "D" in row else "D-"] += 1
        if r:
            assert i in checked, (i, compact(row), r)
            if r[1].startswith("prior"):
                prior[r[0]] += 1
            if r[1] == 'prism' and 'F' in row and 'b' not in row:
                affected['checked' if i in checked else 'outstanding'] += 1
            actual = readback(*r)
            assert actual == row, (i, r, compact(actual), compact(row))
            counts['old only' if not predicted else 'D+' if 'D' in row else 'D-'] += 1
    assert counts == {'D-': 30720, 'D+': 3392, 'old only': 364}
    assert prior == {"ZFC": 186, "CH": 178}
    assert affected == {"checked": 7168}
    assert added == {"D+": 483}
    print("Compared all 65,536 assignments. All 34,476 proposed assignments have checked witnesses.")
    print("Earlier recipes by hypothesis", dict(prior))
    print("Assignments affected by the original spokes error", dict(affected))
    print("Additional assignments", dict(added))
    return checked


def catalogue(checked):
    from topology_by_example.content import load_content
    from topology_by_example.profile_dag import family_witness

    content = load_content(study_manifests=False)
    assert not content.problems, content.problems
    families = [content.profile_families['dispersion-' + k] for k in PATTERNS]
    assert all(list(dict(f.initial)) == list(PROPS.values()) for f in families)
    for i in range(65536):
        row = bits(i)
        request = {pid: k in row for k, pid in PROPS.items()}
        found = [name for name, f in zip(PATTERNS, families) if family_witness(f, request) is not None]
        assert len(found) == int(i in checked), i
        if found:
            assert ALL - row in PATTERNS[found[0]], (i, found)
    print('The nine catalogue families match the checked index on all 65,536 assignments.')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--catalogue', action='store_true', help='also query the project profile families')
    args = parser.parse_args()
    checked = check()
    if args.catalogue:
        catalogue(checked)
