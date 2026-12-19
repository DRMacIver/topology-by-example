"""Union certificates provide existence evidence without materialising their closure."""

from itertools import product

import pytest

from topology_by_example.catalogue import profile_families
from topology_by_example.content import load_content
from topology_by_example.profile_dag import (
    build_profile_dag, count_profile_family, family_witness, profile_family_counts,
)
from topology_by_example.scoring import capture_bounds_snapshot


@pytest.fixture
def catalogue(tmp_path):
    def record(folder, key, meta):
        path = tmp_path / folder / (key + ".md")
        path.parent.mkdir(exist_ok=True)
        path.write_text("---\n" + meta + "\n---\n", encoding="utf-8")

    for p in "abcd":
        record("properties", p, f"""name: {p}
lean: {p.upper()} X
forms:
  predicate: is {p}
  negation: is not {p}
  plural: are {p}
  plural_negation: are not {p}
  adjective: {p}""")
    record("axioms", "ch", """name: CH
lean: CH
consistency: Assumed for test
references:
  - {source: test, locator: A, note: consistency of CH}
  - {source: test, locator: B, note: consistency of the negation of CH}""")
    record("profile-families", "test", """status: lean
property: Property
seed: Seed
realise: Realise
initial: [a, ~b, c, d]
fixed: [4]
generators:
  - {changes: [1, 2], lean: First}
  - {changes: [2, 3], lean: Second}
  - {changes: [1, 2, 3], lean: Redundant}
  - {changes: [1], lean: Third, axiom: ~ch}
  - {changes: [3], lean: Fourth, axiom: ch}""")
    return tmp_path


def test_coverage_and_guards(catalogue):
    c = load_content(catalogue)
    assert not c.problems
    f = c.profile_families["test"]
    assert family_witness(f, dict(a=True, b=False, c=True, d=True)) == ()
    assert family_witness(f, {"other": True}) is None
    assert family_witness(f, dict(a=False, b=True, c=False)) == ("First", "Second")
    assert family_witness(f, dict(a=False, b=False)) is None
    assert family_witness(f, dict(a=False, b=False), "~ch") == ("Third",)
    # The opposite guards can never supply a and c together without changing b.
    assert profile_family_counts(c, "abcd") == {"test": {"zfc": 4, "ch": 5, "~ch": 5}}
    for props in ("", "b", "ac", "abc", "abcd"):
        for guard in (None, "ch", "~ch"):
            assignments = (dict(zip(props, values)) for values in product((True, False), repeat=len(props)))
            assert count_profile_family(f, props, guard) == sum(
                family_witness(f, a, guard) is not None for a in assignments
            )
    checks = list(profile_families(c))
    assert len(checks) == 10
    assert checks[-2]["target"][:2] == ["implies", ["not", "CH"]]


def test_counts_enter_the_snapshot_and_dag(catalogue):
    c = load_content(catalogue)
    report = build_profile_dag(c, ["a", "b", "c"], ambient=["d"])
    assert report.witnessed_zfc_closure == 4
    assert report.witnessed_cons_extra == 2
    assert build_profile_dag(c, ["a", "b", "c"], ambient=["~d"]).witnessed_zfc_closure == 0
    snapshot = capture_bounds_snapshot(c, snapshot_id="test", date="2026-12-18",
                                       commit="abc", label="test", include_studies=False)
    for scope in (snapshot.main, snapshot.all_props):
        assert scope.l_zfc_closure == 4
        assert scope.l_cons_closure == 5


@pytest.mark.parametrize("change", ["[1, 1]", "[0]", "[4]", "[5]", "[true]", "[]"])
def test_invalid_labels_are_rejected(catalogue, change):
    path = catalogue / "profile-families/test.md"
    path.write_text(path.read_text().replace("[1, 2]", change))
    c = load_content(catalogue)
    assert c.problems and not c.profile_families


def test_axiom_cannot_replace_unconditional_count(catalogue):
    (catalogue / "axioms/zfc.md").write_text("---\nname: Extra\nlean: Extra\n---\n")
    path = catalogue / "profile-families/test.md"
    path.write_text(path.read_text().replace("axiom: ch", "axiom: zfc"))
    c = load_content(catalogue)
    assert not c.profile_families
    assert any("reserved" in problem for problem in c.problems)
