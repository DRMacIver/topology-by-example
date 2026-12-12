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
