"""Check transport from the original point labels to the certified orders."""

from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_small_cores as cores  # noqa: E402


def test_relabel():
    for rows, points in [(cores.SEIFERT, cores.LOOP), (cores.BUNDLE, cores.MARK)]:
        down, mark, perm = cores.relabel(rows, points)
        assert tuple(perm[i] for i in mark) == points
        for i, old in enumerate(perm):
            assert down[i].bit_length() == i + 1
            assert sum(1 << perm[j] for j in range(i + 1) if down[i] >> j & 1) == rows[old]
        assert [sum(1 << i for i, x in enumerate(mark) if down[y] >> x & 1)
                for y in mark] == [1, 2, 7, 11]


def test_marked_maps():
    for i, j in enumerate(cores.DECK):
        assert j != i
        image = i
        for _ in range(5):
            image = cores.DECK[image]
        assert image == i
        assert cores.SEIFERT[j] == sum(
            1 << cores.DECK[k] for k in range(80) if cores.SEIFERT[i] >> k & 1
        )
    assert [cores.PROJECTION[i] for i in cores.MARK] == list(range(4))
    for i, mask in enumerate(cores.BUNDLE):
        for j in range(70):
            if mask >> j & 1:
                assert (1, 2, 7, 11)[cores.PROJECTION[i]] >> cores.PROJECTION[j] & 1


def test_seifert_links():
    import gen_finite_t0_seifert_links as links

    order = cores.relabel(cores.SEIFERT, cores.LOOP)[0]
    ridges = links.incidence(order)
    assert len(ridges) == 1080
    assert len({t for pair in ridges.values() for t in pair}) == 540
    for x in range(len(order)):
        tree, complement = links.solve(ridges, x)
        star = {r for r in ridges if x in r}
        assert len(tree) + len(complement) == len(star)
        remaining = {r for r, _ in tree}
        for r, chamber in tree:
            assert {s for s in remaining if chamber in ridges[s]} == {r}
            remaining.remove(r)
            star.remove(r)
        for r, edge in complement:
            assert x in edge
            assert {s for s in star if set(edge) <= set(s)} == {r}
            star.remove(r)
        assert not star


def test_seifert_pairs():
    import gen_finite_t0_seifert_pairs as pairs

    ridges = pairs.incidence(cores.relabel(cores.SEIFERT, cores.LOOP)[0])
    positive = set(pairs.positive_flags(ridges))
    assert len(positive) == 270
    assert all(len(positive.intersection(pair)) == 1 for pair in ridges.values())


def test_seifert_rows():
    import gen_finite_t0_seifert_rows as rows

    for down in rows.rows().values():
        assert down[:80] == rows.CORE
        assert all(mask ^ (1 << i) in rows.CORE for i, mask in enumerate(down[80:], 80))


def test_joined_rows():
    import gen_finite_t0_small_joined as joined
    import gen_finite_t0_joined_row as rows

    down = joined.cylinder()
    f = rows.free_map()
    assert len(down) == len(f) == 154
    for i, mask in enumerate(down):
        assert 0 <= f[i] < 80 and f[i] != i
        assert all(down[f[i]] >> f[j] & 1 for j in range(154) if mask >> j & 1)
    extended = rows.rows()[rows.WORD | 1024]
    assert extended[:154] == down
    assert all(mask ^ (1 << i) in down for i, mask in enumerate(extended[154:], 154))


def test_split_sphere():
    import gen_finite_t0_split_rows as rows
    import gen_finite_t0_split_sphere as split

    order, collapse, cell = split.split()
    assert len(order) == 82
    assert sorted(collapse) == sorted([*range(80), cell, cell])
    base = cores.relabel(cores.SEIFERT, cores.LOOP)[0]
    checks = list(rows.fibres(order, collapse))
    assert len(checks) == 80
    for i, (mask, root, steps) in enumerate(checks):
        assert mask.bit_count() == len(steps) + 1
        assert mask >> root & 1
        if i == cell:
            assert len(steps) == 10
        else:
            assert order[root] == mask
            assert collapse[root] == i
        assert {collapse[j] for j in range(82) if mask >> j & 1} == {
            j for j in range(80) if base[i] >> j & 1
        }


def test_split_gluing():
    import gen_finite_t0_split_rows as rows
    import gen_finite_t0_split_sphere as split

    order, collapse = split.joined()
    sphere, projection, exceptional = split.split()
    assert len(order) == 156 and order[:82] == sphere
    assert collapse == projection + list(range(80, 154))
    base = rows.cylinder()
    checks = list(rows.fibres(order, collapse, base))
    assert len(checks) == 154
    for i, (mask, root, steps) in enumerate(checks):
        assert mask.bit_count() == len(steps) + 1
        if i != exceptional:
            assert order[root] == mask and collapse[root] == i
        assert {collapse[j] for j in range(156) if mask >> j & 1} == {
            j for j in range(154) if base[i] >> j & 1
        }


def test_small_klein():
    import gen_finite_t0_small_klein as klein

    orders = dict(core00=klein.CORE, refined=klein.REFINED, common=klein.COMMON,
                  subdivision=klein.TRIANGULATED, kleinQuotientCode=klein.KLEIN)
    for _, src, dst, labels in klein.comparisons():
        domain, target = orders[src], orders[dst]
        assert len(labels) == len(domain)
        assert set(labels) == set(range(len(target)))
        for i, mask in enumerate(domain):
            assert all(target[labels[i]] >> labels[j] & 1
                       for j in range(len(domain)) if mask >> j & 1)


def test_klein_circles():
    import gen_finite_t0_klein_circles as circles

    for order in circles.rows().values():
        _, remaining = circles.projected.dismantle(order)
        assert remaining == (1 << len(circles.CORE)) - 1


def test_small_groups():
    import gen_finite_t0_small_groups as groups

    assert not groups.rows().keys() & groups.eight_rows().keys()


def test_paired_seeds():
    import gen_finite_t0_paired_seeds as seeds

    for order in seeds.BLOCKS.values():
        assert seeds.opposite(seeds.opposite(order)) == order


def test_paired_orders():
    import gen_finite_t0_paired_orders as pairs
    from finite_t0_reduce import decoration_values

    words = set()
    for index, (_, s, g, m) in enumerate(pairs.FAMILIES):
        pass
        core = list(pairs.steps(s, g, m))[-1][0]
        assert len(core) == s + 2 * (g - 1) + 28 * m
        for w, order in pairs.rows(index).items():
            assert decoration_values(order, with_automorphisms=False)["semiregular"] == bool(w & 1024)
            _, kept = pairs.projected.dismantle(order)
            sub = pairs.projected.restrict(order, list(pairs.projected.bits(kept)))
            assert pairs.projected.isomorphism(sub, core) is not None
            words.add(w)
    assert len(words) == 28


def test_acyclic84():
    import gen_finite_t0_acyclic84 as bubble

    assert len(bubble.ORDER) == 84
    assert bubble.presentation().tree.root == 56


def test_bubble_cocycle():
    from itertools import combinations, product

    import gen_finite_t0_bubble as bubble

    labels = bubble.labels()
    weights = bubble.weights()
    tetrahedra = list(bubble.flags(labels))
    assert len(tetrahedra) == 437
    twists = set()
    for a, b, c, d in tetrahedra:
        value = weights.get((b, c, d), 0)
        if value and labels[a, b]:
            twists.add((a, b))
            assert labels[a, b] == (5,)
            value = -value
        value -= weights.get((a, c, d), 0)
        value += weights.get((a, b, d), 0)
        value -= weights.get((a, b, c), 0)
        assert value % 3 == 0
    assert twists == {(24, 50)}
    for t in product((20, 24), (55, 60), (62, 80)):
        assert all(not labels[e] for e in combinations(t, 2))
        assert weights.get(t, 0) == int(t == (24, 60, 80))


def test_bubble_rows():
    import gen_finite_t0_bubble_rows as rows
    from finite_t0_reduce import decoration_values

    for word, order in rows.rows().items():
        assert decoration_values(order, with_automorphisms=False)["semiregular"] == bool(word & 1024)
        _, kept = rows.finite.projected.dismantle(order)
        assert kept == (1 << 84) - 1


def test_seam_orders():
    import gen_finite_t0_seam as seam
    import gen_finite_t0_seam_rows as families
    from finite_t0_reduce import decoration_values

    x, _, y = seam.cores()
    assert (len(x), len(y)) == (304, 462)
    for i, size in enumerate((304, 416, 462, 634)):
        pass
        for w, order in families.rows(i).items():
            assert len(order) == size + (0 if w & 128 else 4)
            values = decoration_values(order)
            assert values["abelian-homeomorphism-group"] == bool(w & 128)
            assert values["semiregular"] == bool(w & 1024)
            assert not values["homeomorphism-fixed-point-property"]
            _, kept = seam.projected.dismantle(order)
            core = x if i < 2 else y
            assert kept == (1 << len(core)) - 1
            assert order[:len(core)] == core
