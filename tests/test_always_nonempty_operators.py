"""Constructions that add points of their own supply nonemptiness without a nonempty argument."""

import pytest

from test_frontier import NONEMPTY, two_property_content, write
from topology_by_example.content import CONDITION_TRANSFERS, established_conditions, evaluate, load_content

# Each adds a point (or decoration points) to its argument, so its Lean type has an unconditional
# `Nonempty` instance: the added point of `CofinitePoint` and `ClosedExtension`, the poles of
# `TwoPoleExtension`, and `OrdinalSumLeft.instNonempty` for the two decorated suspensions.
ALWAYS = ["cofinite-point", "asymmetric-suspension", "s3-decorated-suspension", "two-pole-extension",
          "closed-extension", "open-extension", "one-point-compactification"]


@pytest.mark.parametrize("op", ALWAYS)
def test_operator_supplies_nonempty(tmp_path, op):
    assert CONDITION_TRANSFERS[("nonempty", op)] == "always"
    two_property_content(tmp_path)
    write(tmp_path / 'conditions.yaml', NONEMPTY)
    write(tmp_path / f'operators/{op}.md', f'---\nname: Op\narity: 1\nlean: TopologyByExample.Op {{arg1}}\n---\nOp.\n')
    c = load_content(tmp_path)
    c.spaces['x'].lean = {'type': 'Empty'}
    assert established_conditions(c, 'x') == {}
    row = evaluate(c, (op, ('x',)))
    assert established_conditions(c, row.subject) == {'nonempty': 'lean'}
