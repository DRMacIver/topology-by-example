"""Regression checks for projection, partial summands and missing signs."""
import csv
import sys
from contextlib import closing
from pathlib import Path

from topology_by_example.pair_coverage import Theory

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import countable_t0 as audit


def test_project_blocks_secondary_extensions():
    variables = {"countable": 1, "t0": 2, "a": 3, "hidden": 4}
    with closing(Theory(variables, [("rule", [-3, 4])])) as theory:
        assert sorted(audit.project(theory, ["countable", "t0", "a"])) == [3, 7]


def test_partial_sums_and_second_category():
    props = ("a b second-category connected path-connected strongly-connected ultraconnected "
             "hyperconnected injectively-path-connected biconnected has-dispersion-point").split()
    pool = {
        "x": {("?nonempty", True), ("a", False), ("second-category", True)},
        "y": {("?nonempty", True), ("b", False)},
        "empty": {("a", True), ("b", True), ("second-category", False)},
    }
    # Neither summand is complete. Their sum forces both negatives and second category.
    assert dict(audit.sums(props, range(16), pool)) == {4: "sum(x,y)"}


def test_gaps_require_all_smaller_subsets(monkeypatch, tmp_path):
    monkeypatch.setattr(audit, "OUTPUT", tmp_path)
    audit.gaps(["a", "b", "c"], [7, 3], {"x": {("a", True)}, "y": {("b", True)}})
    with (tmp_path / "gaps.csv").open() as stream:
        assert list(csv.reader(stream))[1:] == [
            ["1", "1", "c"], ["1", "1", "~c"], ["2", "2", "a b"]
        ]
