"""Tests of topology_by_example.ambient_survey: the pure classification on synthetic witnesses and
oracles, and a small survey of synthetic toy content (written into tmp_path)."""

from pathlib import Path

from topology_by_example import ambient_survey as A
from topology_by_example.content import load_content


def write(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


def prop(root: Path, pid: str) -> None:
    write(root / "properties" / f"{pid}.md",
          f"---\nname: {pid.title()}\nlean: \"Toy{pid.title()} X\"\n"
          f"forms: {{adjective: {pid}, predicate: is {pid}, negation: is not {pid}, plural: are {pid}, "
          f"plural_negation: are not {pid}}}\n---\nToy property {pid}.\n")


def space(root: Path, sid: str, values: dict) -> None:
    write(root / "spaces" / sid / "index.md", f"---\nname: {sid}\nconstruction: base\nlean: null\n---\nToy.\n")
    for pid, v in values.items():
        write(root / "spaces" / sid / f"{pid}.md",
              f"---\nvalue: {'true' if v else 'false'}\nstatus: proved\n---\nToy value.\n")


def implication(root: Path, tid: str, hyps: str, concl: str) -> None:
    write(root / "theorems" / f"{tid}.md",
          f"---\nname: {tid}\nkind: implication\nhypotheses: [{hyps}]\nconclusion: {concl}\n"
          "status: proved\n---\nToy.\n")


def forbid(*combos):
    """An oracle refuting every literal set containing one of ``combos``."""
    def consistent(lits):
        s = set(lits)
        return not any(set(c) <= s for c in combos)
    return consistent


AMB = [("t", True)]


def test_literal_round_trip():
    assert A.parse_literal("~p") == ("p", False)
    assert A.parse_literal("p") == ("p", True)
    assert A.literal_str(("p", False)) == "~p"


def test_free_properties_skip_ambient_excluded_and_decided():
    oracle = forbid([("t", True), ("d", False)])  # the ambient decides d
    assert A.free_properties(["t", "a", "b", "d"], AMB, ["b"], oracle) == ["a"]


def test_units():
    witnesses = {"w1": {"t": True, "a": True}, "w2": {"t": True, "a": False, "b": True}}
    oracle = forbid([("t", True), ("c", False)])
    units = A.classify_units(["a", "b", "c"], AMB, witnesses, oracle)
    assert units[("a", True)] == (A.WITNESSED, "w1")
    assert units[("a", False)] == (A.WITNESSED, "w2")
    assert units[("b", False)] == (A.OPEN, None)
    assert units[("c", False)] == (A.REFUTED, None)
    assert units[("c", True)] == (A.OPEN, None)


def test_pairs_hubs_and_targets():
    witnesses = {"w1": {"a": True, "b": True}, "w2": {"a": False, "b": False, "c": True}, "w3": {"c": False}}
    oracle = forbid([("a", True), ("c", True)])
    s = A.classify_pairs(["a", "b", "c"], [], witnesses, oracle)
    # 3 properties, 6 literals: 12 pairs of literals of distinct properties
    assert s.witnessed == 4  # (a, b) by w1; (~a, ~b), (~a, c), (~b, c) by w2
    assert s.refuted == 1  # (a, c)
    assert len(s.open) == 7
    assert (("a", False), ("b", True)) in s.open
    assert A.fillable((("a", False), ("b", True)), witnesses) == ["w3"]
    assert A.fillable((("a", True), ("b", False)), witnesses) == ["w3"]
    hub, fill = A.hubs(s.open, witnesses)
    # w3 (only ~c) admits the six open pairs without c; w1 (a, b) admits (a, ~c), (b, c), (b, ~c)
    assert fill == A.Counter({"w3": 6, "w1": 3})
    assert not hub
    # w3 knows only ~c: settling a (or b) for it closes the open pairs (a, ~c), (~a, ~c) (or b's)
    assert A.pair_targets(witnesses["w3"], s.open) == A.Counter({"a": 2, "b": 2})
    assert A.pair_targets(witnesses["w1"], s.open) == A.Counter({"c": 3})
    assert A.unit_targets({"a": True}, [("a", False), ("b", True), ("b", False)]) == A.Counter({"b": 2})
    hub, _ = A.hubs([(("a", False), ("b", True))], {"w1": witnesses["w1"]})
    assert hub == A.Counter({("a", False): 1, ("b", True): 1})


def test_survey_on_toy_content(tmp_path):
    for p in ("t", "a", "b", "c"):
        prop(tmp_path, p)
    implication(tmp_path, "a-implies-b", "a", "b")
    space(tmp_path, "x", {"t": True, "a": True})
    space(tmp_path, "y", {"t": True, "a": False, "b": False, "c": True})
    space(tmp_path, "z", {"t": False, "a": False, "b": True})  # outside the ambient
    c = load_content(tmp_path)
    s = A.survey(c, [("t", True)], pairs=True, min_status="proved")
    assert set(s.witnesses) == {"x", "y"}
    assert s.witnesses["x"]["b"] is True  # derived
    assert s.free == ["a", "b", "c"]
    assert s.units[("b", True)] == (A.WITNESSED, "x")
    assert s.open_units == [("c", False)]
    # (a, ~b) is refuted by the theory; (~a, b) is open (only z, outside the ambient, has it)
    assert (("a", False), ("b", True)) in s.pairs.open
    assert s.pairs.refuted == 1
    data = s.to_json()
    assert data["units"]["~c"] == {"kind": "open", "witness": None}
    assert ["~a", "b"] in data["pairs"]["open"]
    paths = A.write_targets(s, tmp_path / "targets")
    assert {p.name for p in paths} <= {"targets-x.txt", "targets-y.txt"}
    assert "c " in (tmp_path / "targets" / "targets-x.txt").read_text()
    assert "open pairs" not in A.report(A.survey(c, [("t", True)], min_status="proved"))
