"""Check the coset certificates and their use in finite-space witnesses."""

from collections import Counter
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_cosets as gen  # noqa: E402


def test_coset_orders():
    for target, order in zip(gen.targets(), (8, 120, 120, 8), strict=True):
        p = target.pres
        d, table = gen.gc.enumerate_cosets_with_proofs(p)
        assert gen.gc.check_derivation(d)
        assert gen.gc.check_coset_table(d, table)
        assert len(table.reps) == order
        rep = gen.gc.relabel_bfs(gen.gc.regular_rep(table, p.gens))
        assert gen.gc.check_perm_rep(p, rep)
        assert gen.gc.transitivity_tree(rep) is not None


def test_coset_targets():
    cores, labels = gen.reuse.torsion.partition(gen.ROWS)
    names = [gen.target(c).lean for c in cores]
    assert Counter(names[i] for i in labels.values()) == {
        "cosetPres0": 9, "cosetPres1": 56, "cosetPres2": 16, "cosetPres3": 8,
        "finiteAlt4": 3, "finiteAlt2": 1,
    }
    assert sum(w >> 19 & 1 for w in labels) == 12
    assert all(not (w >> 23 & 1) for w in labels)


def test_cosets_current():
    for path, content in gen.generate().items():
        assert path.read_text() == content, path
