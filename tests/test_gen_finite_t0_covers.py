"""Check finite permutation actions with integer translation weights."""

from collections import Counter
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_covers as gen  # noqa: E402


def test_lifted_actions():
    for target in gen.targets():
        p = target.pres
        action = gen.action(p)
        weights, loop = gen.lift(p, action)

        def trace(word, at):
            height = 0
            for x in reversed(word):
                after = action.act(x, at)
                row = weights[x // 2]
                height += -row[after] if x % 2 else row[at]
                at = after
            return at, height

        for rel in p.rels:
            for start in range(action.deg):
                assert trace(rel, start) == (start, 0)
        end, translation = trace(loop, 0)
        assert end == 0 and translation != 0


