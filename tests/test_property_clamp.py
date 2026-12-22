"""Tests of topology_by_example.property_clamp on synthetic content, and one cheap real-data run."""

import json
from pathlib import Path

import pytest

from topology_by_example import property_clamp as P
from topology_by_example.content import load_content

AXIOM = '---\nname: {0}\nconsistency: cited\nlean: "True"\n{1}---\n{0}.\n'
CITED = "references:\n  - {source: godel-1940, note: consistency of the axiom}\n"


def write(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


def prop(root: Path, pid: str) -> None:
    write(root / "properties" / f"{pid}.md",
          f"---\nname: {pid.title()}\nlean: \"Toy{pid.title()} X\"\n"
          f"forms: {{adjective: {pid}, predicate: is {pid}, negation: is not {pid}, plural: are {pid}, "
          f"plural_negation: are not {pid}}}\n---\nToy property {pid}.\n")


def space(root: Path, sid: str, **values) -> None:
    write(root / "spaces" / sid / "index.md", f"---\nname: {sid}\nconstruction: base\nlean: {{type: Toy, module: Toy}}\n---\nToy.\n")
    for pid, v in values.items():
        if v == "independent":
            head = ("value: independent\ncases:\n  - {axioms: [toy], value: true, status: lean}\n"
                    "  - {axioms: [~toy], value: false, status: lean}\n")
        else:
            head = f"value: {'true' if v else 'false'}\nstatus: lean\n"
        write(root / "spaces" / sid / f"{pid}.md", f"---\n{head}---\nToy value.\n")


def implication(root: Path, name: str, hyps: str, concl: str, axioms: str = "") -> None:
    write(root / "theorems" / f"{name}.md",
          f"---\nname: {name}\nkind: implication\nhypotheses: [{hyps}]\nconclusion: {concl}\n{axioms}"
          "status: lean\nlean: Toy.thm\n---\nToy.\n")


@pytest.fixture
def toy(tmp_path):
    for p in "abc":
        prop(tmp_path, p)
    write(tmp_path / "axioms" / "toy.md", AXIOM.format("toy", CITED))
    implication(tmp_path, "a-implies-b", "a", "b")
    return tmp_path


def by_status(c, literal, **kwargs):
    theory = P.extract_theory_cnf(c)
    [result] = P.clamp(c, [literal], jobs=1, **kwargs)
    return {tuple(P.describe(theory, result, p)["values"]): p for p in result.profiles}


def test_a_profile_is_realised_only_by_a_space_that_determines_it(toy):
    space(toy, "full", a=True, c=True)
    space(toy, "partial", a=True)
    found = by_status(load_content(toy), "a")
    assert found["c",].status == "realised" and found["c",].witnesses == (("full", ()),)
    assert found["~c",].status == "open"


def test_a_space_outside_the_literal_is_no_witness(toy):
    # nothing says that this space has a, although its values fit just one profile with a
    space(toy, "unknown", b=True, c=True)
    assert by_status(load_content(toy), "a")["c",].status == "open"


def test_an_independent_value_witnesses_in_each_case(toy):
    space(toy, "indep", a=True, c="independent")
    found = by_status(load_content(toy), "a")
    assert found["c",].status == "conditional" and found["c",].witnesses == (("indep", ("toy",)),)
    assert found["~c",].status == "open"  # the negation of the toy axiom needs its own evidence


def test_exclusions_and_two_sided_profiles(toy):
    implication(toy, "toy-a-implies-c", "a", "c", "axioms: [toy]\n")
    found = by_status(load_content(toy), "a")
    assert found["~c",].status == "excluded" and found["~c",].exclusions == (("toy",),)
    assert found["~c",].one_sided  # no citation for the consistency of its negation
    assert found["c",].status == "open"


def test_one_uncitable_exclusion_is_enough_to_star_a_profile(toy):
    both = CITED + "  - {source: cohen-1963, note: consistency of the negation}\n"
    write(toy / "axioms" / "other.md", AXIOM.format("other", both))
    implication(toy, "other-a-implies-c", "a", "c", "axioms: [other]\n")
    assert not by_status(load_content(toy), "a")["~c",].one_sided
    implication(toy, "toy-a-implies-c", "a", "c", "axioms: [toy]\n")
    assert by_status(load_content(toy), "a")["~c",].one_sided


def test_limit_and_unknown_property(toy):
    c = load_content(toy)
    assert [r.profiles for r in P.clamp(c, ["~a"], limit=3, jobs=1)] == [None]
    assert "~a" not in {r.literal for r in P.clamp(c, limit=3, jobs=1)}
    assert len(P.clamp(c, ["~a"], limit=4, jobs=1)[0].profiles) == 4
    with pytest.raises(ValueError, match="unknown property"):
        P.clamp(c, ["nope"], jobs=1)


def test_real_content_smoke(capsys):
    assert P.main(["empty-space-property", "--json", "--jobs", "1"]) == 0
    [result] = json.loads(capsys.readouterr().out)
    assert [p["status"] for p in result["profiles"]] == ["realised"]


def test_a_conjunction_clamps_several_properties(toy):
    assert len(by_status(load_content(toy), "b+~c")) == 2
    assert len(by_status(load_content(toy), "a+c")) == 1


def test_undetermined_lists_the_variables_with_both_values(toy):
    theory = P.extract_theory_cnf(load_content(toy))
    pad = [[v, -v] for v in range(1, theory.nvars + 1)]
    with P.Solver(name="g4", bootstrap_with=[*map(list, theory.zfc_clauses), *pad]) as solver:
        names = lambda text: [theory.all_props[v - 1] for v in
                              P.undetermined(solver, P.parse_conjunction(theory, text))]
        assert names("a") == ["c"]
        assert names("~a") == ["b", "c"]
        assert P.undetermined(solver, P.parse_conjunction(theory, "a+~b")) is None
