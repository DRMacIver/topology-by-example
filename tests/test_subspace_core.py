"""Independent topology checks for the small inclusion classification."""
from itertools import product

from topology_by_example.subspaces import core


def powerset(s):
    return [frozenset(x for x, keep in zip(s, signs, strict=True) if keep)
            for signs in product((False, True), repeat=len(s))]


def finite_examples(n):
    for up in core.preorders(n):
        points = frozenset(range(n))
        opens = [a for a in powerset(points) if all(
            all(j in a for j in points if up[i] & (1 << j)) for i in a)]
        for y in powerset(points):
            yield points, opens, y, core.finite(up, sum(1 << i for i in y))


def classify(x, opens, y):
    """Use open-set definitions, without the minimal-neighbourhood formulas."""
    def flags(s):
        trace = [u & s for u in opens]
        singletons = all({i} in trace for i in s)
        t0 = all(any((a in u) != (b in u) for u in trace) for a in s for b in s if a != b)
        t1 = all(s - {a} in trace for a in s)
        t2 = all(any(a in u and b in v and not u & v for u in trace for v in trace)
                 for a in s for b in s if a != b)
        connected = not any(u and u != s and s - u in trace for u in trace)
        return [not s, len(s) <= 1, True, singletons, t0, t1, t2, True, connected]

    closure = x.difference(*(u for u in opens if not u & y))
    image = [y in opens, x - y in opens, closure == x, not any(u and u <= closure for u in opens),
             any(y == u & closure for u in opens), True, x != y]
    return sum(int(b) << i for i, b in enumerate(flags(x) + flags(y) + image))


def test_preorders_and_extensions():
    for n, expected in enumerate((1, 1, 4, 29, 355)):
        assert len(list(core.preorders(n))) == expected
        if n > 3:
            continue
        for x, opens, y, mask in finite_examples(n):
            assert classify(x, opens, y) == mask
            new = {n}
            for generic, include in product((False, True), repeat=2):
                topology = ([set()] + [u | new for u in opens] if generic else opens + [x | new])
                want = classify(x | new, topology, y | new if include else y)
                assert core.extension(mask, generic=generic, include=include) == want
            if y == x:
                continue
            point = min(x - y)
            lift = [u | new if point in u else u for u in opens]
            attached = {label: result for result, label in core.attachments(mask)}
            assert attached['indiscrete twin'] == classify(x | new, lift, y)
            if mask & core.T1:
                assert attached['ordered twin'] == classify(x | new, lift + opens, y)


def tagged(s, tag):
    return {(tag, x) for x in s}


def test_sums_and_products_including_empty_spaces():
    cases = [case for n in range(3) for case in finite_examples(n)]
    for (x, opens, y, a), (u, others, v, b) in product(cases, repeat=2):
        summed = [tagged(i, 0) | tagged(j, 1) for i in opens for j in others]
        assert core.direct_sum(a, b) == classify(
            tagged(x, 0) | tagged(u, 1), summed, tagged(y, 0) | tagged(v, 1))
        points = frozenset(product(x, u))
        basis = [set(product(i, j)) for i in opens for j in others]
        topology = [s for s in powerset(points) if all(any(p in w <= s for w in basis) for p in s)]
        assert core.direct_product(a, b) == classify(points, topology, set(product(y, v)))


def test_all_core_profiles_have_derivations():
    derivations = core.generate()
    assert len(derivations) == 2463
    assert derivations.keys() == core.envelope()
    # The image-only projection used by the Rust qualifier tests.
    assert len({mask & core.IMAGE for mask in derivations}) == 24
    known = set()
    for mask, (source, *args) in derivations.items():
        if source in ('sum', 'product'):
            assert set(args) <= known
        elif source not in ('finite', 'seed', 'identity'):
            assert args[0] in known
        known.add(mask)
