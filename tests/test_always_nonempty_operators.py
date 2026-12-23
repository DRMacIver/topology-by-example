"""Constructions that add points of their own supply nonemptiness without a nonempty argument."""

import pytest

from test_frontier import NONEMPTY, two_property_content, write
from topology_by_example.content import CONDITION_TRANSFERS, SpaceCondition, established_conditions, evaluate, load_content

# Each adds a point (or decoration points) to its argument, so its Lean type has an unconditional
# `Nonempty` instance: the added point of `CofinitePoint` and `ClosedExtension`, the poles of
# `TwoPoleExtension`, the points at infinity of `OpenExtension` and `OnePoint`, the empty vertex of
# `FiniteSupportExtension`, the root of `PrivateStar`, the apexes of `LevelCone` and `BladeFan`, and `OrdinalSumLeft.instNonempty` for the two decorated suspensions.
ALWAYS = ["cofinite-point", "asymmetric-suspension", "s3-decorated-suspension", "two-pole-extension",
          "closed-extension", "open-extension", "one-point-compactification", "finite-support-extension",
          "private-star", "thin-level-cone", "thick-level-cone",
          "finite-blade-fan", "countable-blade-fan", "layered-blade-fan"]

# Each contains a copy of its argument or is a quotient of it, so its Lean type is nonempty when the
# argument is.
FROM_ARGUMENT = ["alexandroff-duplicate", "private-extension", "finite-leaf-extension",
                 "cofinite-refinement", "kolmogorov-quotient", "cocountable-extension",
                 "private-cocountable-extension", "cantor-sheet", "layered-cantor-sheet",
                 "square-sheet", "layered-square-sheet"]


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


@pytest.mark.parametrize("op", FROM_ARGUMENT)
def test_operator_preserves_nonempty(tmp_path, op):
    assert CONDITION_TRANSFERS[("nonempty", op)] == "all"
    two_property_content(tmp_path)
    write(tmp_path / 'conditions.yaml', NONEMPTY)
    write(tmp_path / f'operators/{op}.md', f'---\nname: Op\narity: 1\nlean: TopologyByExample.Op {{arg1}}\n---\nOp.\n')
    c = load_content(tmp_path)
    c.spaces['x'].lean = {'type': 'Empty'}
    assert established_conditions(c, evaluate(c, (op, ('x',))).subject) == {}


def test_wedge_of_copies_needs_both_arguments(tmp_path):
    op = "wedge-of-copies"
    two_property_content(tmp_path)
    write(tmp_path / 'conditions.yaml', NONEMPTY)
    write(tmp_path / f'operators/{op}.md',
          f'---\nname: Op\narity: 2\nlean: TopologyByExample.Op {{arg1}} {{arg2}}\n---\nOp.\n')
    c = load_content(tmp_path)
    c.spaces['x'].lean = {'type': 'Empty'}
    assert established_conditions(c, evaluate(c, (op, ('x', 'x'))).subject) == {}
    c.spaces['x'].conditions['nonempty'] = SpaceCondition('nonempty', status='lean', lean='instance')
    assert established_conditions(c, evaluate(c, (op, ('x', 'x'))).subject) == {'nonempty': 'lean'}
