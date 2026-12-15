import pytest

from topology_by_example.open_problems import parse_bonus, parse_solution_file

BASE = {
    "problem_id": "TBE-OP-0001", "resolution": "proved", "date": "2026-01-01",
    "contributor": "A", "lean_declaration": "X.y", "notes": "n",
}


def test_known_keys_accepted():
    assert parse_solution_file(dict(BASE), source="f", expected_pid="TBE-OP-0001")[0].notes == "n"


def test_unknown_key_rejected_single_and_awards():
    bad = {**BASE, "summary": "lost"}
    with pytest.raises(ValueError, match=r"f.*summary.*allowed keys"):
        parse_solution_file(bad, source="f", expected_pid="TBE-OP-0001")
    raw = {"problem_id": "TBE-OP-0001", "awards": [BASE, bad]}
    with pytest.raises(ValueError, match="awards\\[2\\].*summary"):
        parse_solution_file(raw, source="f", expected_pid="TBE-OP-0001")


def test_unknown_bonus_key_rejected():
    raw = {"contributor": "A", "note": "n", "points": 1, "bogus": 1}
    with pytest.raises(ValueError, match="bogus"):
        parse_bonus(raw, source="f", expected_id="b")
