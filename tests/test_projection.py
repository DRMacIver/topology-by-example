"""Coverage checks on the same signed implications that are bound to Lean proofs."""

from types import SimpleNamespace

import pytest

from topology_by_example.sparse_studies import check_projection


def test_projection_blocks_only_visible_columns_and_preserves_ambient():
    c = SimpleNamespace(properties=["compact", "a", "b", "hidden"])
    # compact ∧ a → b. Both values of the hidden coordinate are possible.
    laws = [["law", [[1, 2], 3]]]
    check_projection(c, ["a", "b"], ["compact"], ["00", "01", "11"], laws)
    with pytest.raises(ValueError, match="missing SAT projection: 10"):
        check_projection(c, ["a", "b"], [], ["00", "01", "11"], laws)
    with pytest.raises(ValueError, match="invalid or repeated SAT projection: 10"):
        check_projection(c, ["a", "b"], ["compact"], ["10"], laws)
    with pytest.raises(ValueError, match="invalid or repeated SAT projection: 00"):
        check_projection(c, ["a", "b"], ["compact"], ["00", "00"], laws)


def test_projection_respects_negative_premises_false_and_column_order():
    c = SimpleNamespace(properties=["a", "b", "aux"])
    # ¬a → ¬b and a ∧ ¬b → False.
    laws = [["negative", [[-1], -2]], ["exclusion", [[1, -2], 0]]]
    check_projection(c, ["b", "a"], [], ["00", "11"], laws)
    with pytest.raises(ValueError, match="missing SAT projection: 01"):
        check_projection(c, ["b", "a"], [], ["00", "11"], laws[:1])
