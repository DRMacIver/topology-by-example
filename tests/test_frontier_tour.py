"""Small signed examples for the frontier sampler and its retrospective audit."""

import json
from types import SimpleNamespace

import pytest

from topology_by_example.frontier_tour import (
    Contrast, Face, Snapshot, check, contrasts, main, recipes, sample, weakenings,
)


@pytest.fixture
def data():
    # a,b ; a,not c ; b,not c. X has an unknown c, Y explicitly fails b.
    # d implies b, and a,d implies c. The latter has a potential sharpening.
    cols = {"a": 3, "b": 5, "~b": 2, "~c": 6, "~a": 4}
    return Snapshot(
        {"a": 1, "b": 2, "c": 3, "d": 4, "?nonempty": 5},
        [[-4, 2], [-1, -4, 3]],
        {"small": ["d", "~b"], "large": ["a", "d", "~c"]},
        ["x", "y", "z"], cols, cols.copy(),
    )


def test_deletion_witnesses_and_unknowns(data):
    (result,) = check(data, [("a", "b", "~c")])
    assert result.faces == (Face("a", "z", None), Face("b", "y", None), Face("~c", "x", "x"))
    # A catalogue result can settle a cell still missing from the direct profile.
    data.known["c"] = 1
    assert check(data, [result.terms])[0].faces[2].undecided is None


def test_all_faces_must_be_named_and_one_profile_must_supply_every_sign(data):
    query = ("a", "b", "~c")
    data.known["~c"] |= 8
    data.known["a"] |= 16
    check(data, [query])
    data.known["a"] |= 8
    data.known["b"] |= 8
    with pytest.raises(ValueError, match="outside"):
        check(data, [query])
    data.known["a"] ^= 8
    data.direct["a"] = 1
    with pytest.raises(ValueError, match="outside"):
        check(data, [query])


def test_hidden_sat_variables_and_exclusion_independence(data):
    q = ("a", "b", "~c")
    data.clauses.extend([[-1, -2, 5], [-5, 3]])
    with pytest.raises(ValueError, match="outside"):
        check(data, [q])
    data.clauses = [[-4, 2]]
    data.direct["d"] = data.known["d"] = 5
    other = ("a", "d", "~c")
    check(data, [q, other])
    with pytest.raises(ValueError, match="redundant"):
        check(data, [q, other], independent_exclusions=True)
    data.clauses.clear()
    check(data, [q, other], independent_exclusions=True)


def test_duplicate_or_invalid_assignments(data):
    for q in [("a", "a"), ("b", "~b"), ("?nonempty", "a"), ("missing", "a"), ("a",)]:
        with pytest.raises(ValueError):
            check(data, [q])
    with pytest.raises(ValueError, match="duplicate"):
        check(data, [("a", "b", "~c"), ("~c", "b", "a")])
    with pytest.raises(ValueError, match="no assignments"):
        check(data, [])


def test_sharpenings_include_contraposition_and_dropping_a_sign(data):
    data.laws["four"] = ["a", "~b", "c", "e"]
    proposals = list(weakenings(data.laws, 3))
    assert (("a", "~c", "b"), "large") in proposals
    assert (("a", "c", "e"), "four") in proposals
    assert (("a", "c", "e", "~d"), "four") in list(weakenings(data.laws, 4))


def test_draws_roundtrip_and_cli(data, tmp_path, capsys):
    path = tmp_path / "frozen.json"
    data.known["b"] |= 1 << 22000
    data.save(path)
    assert Snapshot.read(path) == data
    options = dict(seed=17, count=20, bias="example", require=("~c",), draws=200)
    batch = sample(data, **options)
    assert batch == sample(Snapshot.read(path), **options)
    assert len(batch) == 1 and batch[0].source == "large"
    assert main(["draw", str(path), "--seed", "17", "--require", "~c", "--draws", "0"]) == 0
    assert json.loads(capsys.readouterr().out)["terms"] == ["a", "b", "~c"]
    questions = tmp_path / "questions"
    questions.write_text("~c b a\n")
    assert main(["check", str(path), str(questions), "--independent-exclusions"]) == 0
    assert json.loads(capsys.readouterr().out)["faces"][0]["witness"] == "x"
    with pytest.raises(ValueError, match="width"):
        sample(data, seed=1, count=1, width=5)


def test_nested_catalogue_proof_is_a_single_operand():
    recipe = "sum(a, solution(tbe-op-6174))"
    sparse = SimpleNamespace(manifest={"witnesses": [
        {"recipe": recipe}, {"recipe": "solution(tbe-op-6174)"}]})
    content = SimpleNamespace(slices={"s": SimpleNamespace(sparse=sparse)})
    profiles = {"TBE-OP-6174": {("a", True)}}
    pool = recipes(content, profiles)
    assert recipe in pool and "solution(tbe-op-6174)" not in pool
    assert profiles["solution(tbe-op-6174)"] is profiles["TBE-OP-6174"]


def test_contrast_requires_known_failures_and_distinct_pairs(data):
    (gap,) = check(data, [("a", "b", "~c")])
    # Y fails b, Z fails a, both satisfy ~c. X has no answer for c.
    pair = Contrast("z", "a", "y", "b", 1, ())
    assert list(contrasts(data, [gap, gap], min_shared=1)) == [(gap, pair)]
    data.known["?nonempty"] = 7
    data.known["~d"] = 2
    assert not list(contrasts(data, [gap], min_shared=2))
    data.known["d"] = 4
    assert not list(contrasts(data, [gap], min_shared=1))
    ((_, other),) = contrasts(data, [gap], min_shared=1, extra_conflicts=1)
    assert other.other_conflicts == ("d",) and other.agreements == 1
    # If only recipes refute a and b, unknowns on the named spaces
    # cannot serve as counterexamples.
    del data.direct["~a"], data.direct["~b"]
    data.known["~a"] = 8
    data.known["~b"] = 16
    assert not list(contrasts(data, [gap], min_shared=0, extra_conflicts=1))


def test_contrast_command(data, tmp_path, capsys):
    path = tmp_path / "snapshot"
    data.save(path)
    args = ["contrast", str(path), "--seed", "8", "--draws", "0", "--min-shared", "1"]
    assert main(args) == 0
    result = json.loads(capsys.readouterr().out)
    assert result["terms"] == ["a", "b", "~c"]
    assert result["contrast"] == dict(left="z", left_fails="a", right="y", right_fails="b",
                                      agreements=1, other_conflicts=[])
    for flag, value in [("--min-shared", "-1"), ("--extra-conflicts", "-1"), ("--count", "0")]:
        with pytest.raises(SystemExit):
            main([*args, flag, value])
