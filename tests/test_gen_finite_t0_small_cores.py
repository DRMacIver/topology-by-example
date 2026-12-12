"""Check transport from the original point labels to the certified orders."""

from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_small_cores as cores  # noqa: E402


def test_small_orders_fresh():
    assert cores.OUTPUT.read_text() == cores.render()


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


def test_seifert_presentation_fresh():
    import gen_finite_t0_seifert_group as group

    assert group.OUTPUT.read_text() == group.generate()


def test_seifert_links():
    import gen_finite_t0_seifert_links as links

    assert links.OUTPUT.read_text() == links.generate()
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

    assert pairs.OUTPUT.read_text() == pairs.generate()
    ridges = pairs.incidence(cores.relabel(cores.SEIFERT, cores.LOOP)[0])
    positive = set(pairs.positive_flags(ridges))
    assert len(positive) == 270
    assert all(len(positive.intersection(pair)) == 1 for pair in ridges.values())


def test_small_homotopy_fresh(tmp_path):
    cores.homology(tmp_path)
    for name in ("Free80.lean", "Bundle70.lean"):
        assert (cores.OUTPUT.with_suffix("") / name).read_bytes() == (tmp_path / name).read_bytes()


def test_seifert_rows():
    import gen_finite_t0_seifert_rows as rows

    assert rows.OUTPUT.read_text() == rows.generate()
    for down in rows.rows().values():
        assert down[:80] == rows.CORE
        assert all(mask ^ (1 << i) in rows.CORE for i, mask in enumerate(down[80:], 80))


def test_joined_rows():
    import gen_finite_t0_small_joined as joined
    import gen_finite_t0_joined_row as rows

    assert joined.OUTPUT.read_text() == joined.generate()
    assert rows.OUTPUT.read_text() == rows.generate()
    down = joined.cylinder()
    f = rows.free_map()
    assert len(down) == len(f) == 154
    for i, mask in enumerate(down):
        assert 0 <= f[i] < 80 and f[i] != i
        assert all(down[f[i]] >> f[j] & 1 for j in range(154) if mask >> j & 1)
    extended = rows.rows()[rows.WORD | 1024]
    assert extended[:154] == down
    assert all(mask ^ (1 << i) in down for i, mask in enumerate(extended[154:], 154))
