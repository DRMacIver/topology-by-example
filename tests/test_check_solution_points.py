"""Unit tests for tools/check_solution_points.py (pure logic; no git)."""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

from topology_by_example.open_problems import problem_points

_SCRIPT = Path(__file__).parents[1] / "tools" / "check_solution_points.py"
_spec = importlib.util.spec_from_file_location("check_solution_points", _SCRIPT)
tool = importlib.util.module_from_spec(_spec)
sys.modules["check_solution_points"] = tool
_spec.loader.exec_module(tool)


def _catalogue(difficulty: str = "D2", legacy: dict | None = None, extra: tuple[str, ...] = ()):
    problems = [{"id": pid, "tier": "B", "difficulty": difficulty} for pid in ("P1", "P2", "P3", *extra)]
    return {"problems": problems, "legacy_points": legacy or {}}


def _rec(pid: str, **kw):
    return {"problem_id": pid, **kw}


def test_existing_awards_must_not_change():
    base = {"P1": _rec("P1", points=30), "P2": _rec("P2"), "P3": _rec("P3")}
    cat = _catalogue(legacy={"P3": 70})
    rated = problem_points("B", "D2")
    ok = {"P1": _rec("P1", points=30), "P2": _rec("P2", points=rated), "P3": _rec("P3")}
    assert tool.check(base, cat, ok, cat) == ([], [])
    # Raising a pin, changing a legacy award, or waiving an existing award all change it.
    bad = {"P1": _rec("P1", points=31), "P2": _rec("P2", points_waived=True), "P3": _rec("P3")}
    errors, _ = tool.check(base, cat, bad, _catalogue(legacy={"P3": 71}))
    assert len(errors) == 3
    # A removed record is reported, not failed.
    errors, notes = tool.check(base, cat, {"P1": ok["P1"], "P3": ok["P3"]}, cat)
    assert errors == [] and notes == ["P2: solution record removed since the base"]


def test_new_records_pin_the_base_rating():
    base_cat = _catalogue("D2")
    rerated = _catalogue("D5", extra=("P4",))
    good = {"P1": _rec("P1", points=problem_points("B", "D2")), "P2": _rec("P2", points_waived=True)}
    assert tool.check({}, base_cat, good, rerated) == ([], [])
    # Re-rating in the same change gains nothing; nor can a newly admitted problem be solved.
    errors, _ = tool.check({}, base_cat, {"P1": _rec("P1", points=problem_points("B", "D5")),
                                         "P4": _rec("P4", points=5),
                                         "P3": _rec("P3", points_waived=True, points=9)}, rerated)
    assert [e.split(":")[0] for e in errors] == ["P1", "P3", "P4"]
    assert "not in the base catalogue" in errors[2]
