"""Families of spaces and their members, on a synthetic toy family added to a copy of the fixture
tests/fixtures/content (toy data only)."""

import json
import re
import shutil
from pathlib import Path

import pytest
from test_site import leanify

from topology_by_example.content import (applicable_family_values, condition_closure, grid, inherited_values,
                                         load_content, space_row, validate_content, witness_only)
from topology_by_example.content_lean import render
from topology_by_example.site import build_site

FIXTURE = Path(__file__).parent / "fixtures" / "content"

FAMILY = """---
name: Toy family
parameters: a toy set $X$
conditions:
  - {id: big, statement: "$X$ is big", lean: Big X}
  - id: huge
    statement: "$X$ is huge"
    lean: Huge X
    implies: [big]
    implies_proof: "Toy.big_of_huge h_huge"
lean:
  binders: "(X : Type u)"
  space: Toy X
forms: {subject: a toy family space}
---
## Definition

The toy family, one space for each toy set.
"""

VALUES = {
    "alpha.md": "---\nproperty: alpha\nvalue: true\nwhen: [big]\nstatus: proved\n---\nToy proof for big sets.\n",
    "not-gamma.md": "---\nproperty: gamma\nvalue: false\nstatus: proved\n---\nToy proof for every toy set.\n",
}

RESULT = """---
name: A toy result
status: proved
when: [huge]
---
## Statement

Every huge toy set is toy.

## Proof

Toy. $\\blacksquare$
"""

MEMBER_A = """---
name: Huge member
family: toy-family
hypothesis: [huge]
witness: {X: HugeToy}
example: a huge toy set
construction: base
---
## Definition

The toy family on a huge set. See [the toy result](../../families/toy-family/results/toy-result.md) and
[the alpha value](../../families/toy-family/values/alpha.md).
"""

MEMBER_B = """---
name: Plain member
family: toy-family
hypothesis: []
witness: {X: PlainToy}
example: a plain toy set
construction: base
---
## Definition

The toy family on a plain set.
"""

OWN = "---\nvalue: false\nstatus: proved\n---\nToy proof for the plain example.\n"


def make_family(root: Path) -> Path:
    f = root / "families" / "toy-family"
    (f / "values").mkdir(parents=True)
    (f / "results").mkdir()
    (f / "index.md").write_text(FAMILY)
    for name, text in VALUES.items():
        (f / "values" / name).write_text(text)
    (f / "results" / "toy-result.md").write_text(RESULT)
    a = root / "spaces" / "mem-a"
    a.mkdir()
    (a / "index.md").write_text(MEMBER_A)
    b = root / "spaces" / "mem-b"
    b.mkdir()
    (b / "index.md").write_text(MEMBER_B)
    (b / "alpha.md").write_text(OWN)
    (b / "beta.md").write_text(OWN)
    # a link to a member from another space's prose
    s001 = root / "spaces" / "s001" / "index.md"
    s001.write_text(s001.read_text() + "\nCompare [the huge member](../mem-a/index.md).\n")
    return root


@pytest.fixture()
def fam(tmp_path) -> Path:
    root = tmp_path / "content"
    shutil.copytree(FIXTURE, root)
    return make_family(root)


def test_loading_and_inheritance(fam):
    c = load_content(fam)
    assert validate_content(c) == []
    f = c.families["toy-family"]
    assert list(f.conditions) == ["big", "huge"] and set(f.values) == {"alpha", "not-gamma"}
    assert c.members("toy-family") == ["mem-a", "mem-b"]
    assert condition_closure(f, ["huge"]) == {"huge": None, "big": "huge"}
    # the member's Lean type is the family's space at the witness
    assert c.spaces["mem-a"].lean == {"type": "Toy HugeToy"}
    # huge implies big, so mem-a takes both values; mem-b (no condition) only the unconditional one
    assert {p: v.key for p, v in inherited_values(c, "mem-a").items()} == {
        "alpha": "toy-family/alpha", "gamma": "toy-family/not-gamma"}
    assert [v.key for v in applicable_family_values(c, "mem-b")] == ["toy-family/not-gamma"]
    row = space_row(c, "mem-a")
    assert row.derivations["alpha"].asserted and row.derivations["alpha"].family == "toy-family/alpha"
    assert row.derivations["beta"].theorem == "alpha-implies-beta"  # follows by the theorems
    assert row.derivations["gamma"].family == "toy-family/not-gamma"


def test_witness_only_values(fam):
    c = load_content(fam)
    # mem-a's row rests only on family values: it holds for every huge toy set
    assert witness_only(c, "mem-a") == set()
    # mem-b's own value files are about its witness
    assert witness_only(c, "mem-b") == {"alpha", "beta"}
    cells = {(x.space, x.property): x for x in grid(c)}
    assert not cells[("mem-a", "alpha")].witness_only and cells[("mem-b", "alpha")].witness_only
    assert not cells[("mem-b", "gamma")].witness_only  # from the family
    assert not cells[("s001", "beta")].witness_only  # not a member


def test_validation(fam):
    # a member's own value for a property the family gives
    (fam / "spaces" / "mem-a" / "gamma.md").write_text(OWN)
    # two family values for one property that both apply
    (fam / "families" / "toy-family" / "values" / "alpha-huge.md").write_text(
        "---\nproperty: alpha\nvalue: true\nwhen: [huge]\nstatus: proved\n---\nToy.\n")
    # an unknown condition and a witness without the family's parameter
    (fam / "spaces" / "mem-b" / "index.md").write_text(
        MEMBER_B.replace("hypothesis: []", "hypothesis: [tiny]").replace("{X: PlainToy}", "{Y: PlainToy}"))
    problems = "\n".join(validate_content(load_content(fam)))
    assert "the family already gives this value (toy-family/not-gamma)" in problems
    assert "several family values apply to alpha: toy-family/alpha-huge, toy-family/alpha" in problems
    assert "hypothesis names unknown condition 'tiny'" in problems
    assert "the witness must give exactly the family's parameters (X)" in problems


def test_member_fields_are_for_members(fam):
    p = fam / "spaces" / "s001" / "index.md"
    p.write_text(p.read_text().replace("construction: base", "construction: base\nhypothesis: []"))
    assert any("'hypothesis' is for a member of a family" in x for x in validate_content(load_content(fam)))


def test_lean_check(fam):
    c = load_content(leanify(fam))
    text = render(c)
    # the family: its space, the implication between its conditions, each value under its conditions
    assert "noncomputable example (X : Type u) : TopologicalSpace (Toy X) := inferInstance" in text
    assert "example (X : Type u) (h_huge : Huge X) : Big X :=\n    Toy.big_of_huge h_huge" not in text
    assert "example (X : Type u) [h_huge : Huge X] : Big X :=\n    Toy.big_of_huge h_huge" in text
    assert "-- Family value toy-family/alpha: alpha = true when big" in text
    assert "example (X : Type u) [h_big : Big X] :\n    ToyAlpha (Toy X) :=\n    Toy.decl" in text
    # the member: the witness satisfies the hypothesis, and each inherited value holds for every
    # parameter of the hypothesis, deriving the value's condition through the implication
    assert "example : Huge HugeToy :=\n    inferInstance" in text
    assert ("example (X : Type u) [h_huge : Huge X] :\n    ToyAlpha (Toy X) := by\n"
            "  have h_big : Big X := Toy.big_of_huge h_huge\n  exact Toy.decl") in text
    # a member's own values are checked at its witness's type, as any space's
    assert "-- mem-b: alpha = false\nexample : ¬(ToyAlpha (Toy PlainToy)) :=" in text


def test_site_family_page(fam, tmp_path):
    built = build_site(tmp_path / "site", leanify(fam), with_sources=False)
    out = built.out
    assert not (out / "spaces" / "mem-a.html").exists()  # a member has no page of its own
    page = (out / "families" / "toy-family.html").read_text(encoding="utf-8")
    for anchor in ("m-mem-a", "m-mem-b", "m-mem-a-p-alpha", "m-mem-b-p-gamma", "v-alpha", "v-not-gamma",
                   "r-toy-result", "members-h"):
        assert f'id="{anchor}"' in page, anchor
    # the members' rows side by side, the property where they differ marked
    table = re.search(r'<table class="detail family-members">.*?</table>', page, re.S).group(0)
    assert re.search(r'<tr class="differs"><th scope="row"><a [^>]*>Alpha</a>', table)
    assert "Gamma" in table and table.count('class="differs"') == 2  # alpha and beta differ, gamma does not
    # the inherited value points at the family's proof; the plain member's own values are marked
    sec_a = page[page.index('id="m-mem-a-p-alpha"'):]
    assert "Proved for every space of the family when" in sec_a[:2000] and "#v-alpha" in sec_a[:2000]
    assert "shown for this example only" in page[page.index('id="m-mem-b"'):]
    # links to a member go to its section; the grid groups the members under the family
    s001 = (out / "spaces" / "s001.html").read_text(encoding="utf-8")
    assert 'href="../families/toy-family.html#m-mem-a"' in s001
    grid_html = (out / "grid.html").read_text(encoding="utf-8")
    assert '<tr class="family-row">' in grid_html and 'href="families/toy-family.html#m-mem-a-p-alpha"' in grid_html
    spaces = (out / "spaces" / "index.html").read_text(encoding="utf-8")
    assert 'href="../families/toy-family.html"' in spaces and 'href="../families/toy-family.html#m-mem-b"' in spaces
    index = json.loads((out / "static" / "search-index.js").read_text(encoding="utf-8")[len("window.TBX_SEARCH = "):-2])
    hrefs = {(x["k"], x["h"]) for x in index}
    assert ("Space, in the family “Toy family”", "families/toy-family.html#m-mem-a") in hrefs
    assert ("Family of spaces", "families/toy-family.html") in hrefs
    # the result is cited from the member's description
    res = page[page.index('id="r-toy-result"'):]
    assert "Used in:" in res[:3000]
    # the order: description, results, the members side by side, the family's values, the members
    order = [page.index(f'id="{a}"') for a in ("results-h", "members-h", "values-h", "m-mem-a")]
    assert order == sorted(order)
    # each value headed by what it states, those for the whole family first
    heads = re.findall(r'<h3 id="v-[a-z-]+-h">(.*?)</h3>', page, re.S)
    assert [re.sub(r"<[^>]+>", "", h).strip() for h in heads] == ["Not gamma", "Alpha when \\(X\\) is big"]
    # the members table: the condition beneath the name, set apart
    assert re.search(r'Huge member</a> <span class="member-condition">.*?is huge</span></th>', table)
    # a member's section leads with its condition, its example and how it differs from the others
    sec = page[page.index('id="m-mem-a"'):page.index('id="m-mem-b"')]
    assert "Stands for every space of the family such that" in sec and "a huge toy set" in sec
    assert "Unlike Plain member, it is alpha and beta." in re.sub(r"<[^>]+>", "", sec)
    assert sec.index("member-contrast") < sec.index('id="m-mem-a-row-h"') < sec.index('id="m-mem-a-details-h"')
    # siblings are compared above, not among the spaces most like it
    assert 'id="m-mem-a-similar-h"' not in sec or "#m-mem-b" not in sec[sec.index('id="m-mem-a-similar-h"'):]
    # the description of the family, on the family's own page, is not listed as using a result
    assert "the description of the family" not in page


def test_publishing_build_leaves_out_unverified_family_values(fam, tmp_path):
    root = leanify(fam, keep=("families/toy-family/values/alpha.md",))
    built = build_site(tmp_path / "site", root, with_sources=False)
    assert ("toy-family/alpha", "status proved") in built.exclusions.values
    # mem-a's alpha is then not Lean-verified, so mem-a is not listed; mem-b still is
    assert "mem-a" not in built.site.c.spaces and "mem-b" in built.site.c.spaces
    page = (built.out / "families" / "toy-family.html").read_text(encoding="utf-8")
    assert 'id="m-mem-b"' in page and 'id="m-mem-a"' not in page and 'id="v-alpha"' not in page


def test_member_order(fam, tmp_path):
    """Members are listed by their ``order`` (then by name) everywhere: the family's members, its
    table's columns and sections, and the grid."""
    c = load_content(fam)
    assert c.members("toy-family") == ["mem-a", "mem-b"]  # no order: by name ("Huge" < "Plain")
    for sid, n in (("mem-a", 2), ("mem-b", 1)):
        p = fam / "spaces" / sid / "index.md"
        p.write_text(p.read_text().replace("construction: base", f"construction: base\norder: {n}"))
    c = load_content(fam)
    assert validate_content(c) == []
    assert c.members("toy-family") == ["mem-b", "mem-a"]
    out = build_site(tmp_path / "site", leanify(fam), with_sources=False).out
    page = (out / "families" / "toy-family.html").read_text(encoding="utf-8")
    assert page.index('id="m-mem-b"') < page.index('id="m-mem-a"')
    head = re.search(r'<table class="detail family-members">.*?</thead>', page, re.S).group(0)
    assert head.index("Plain member") < head.index("Huge member")
    grid_html = (out / "grid.html").read_text(encoding="utf-8")
    assert grid_html.index("#m-mem-b") < grid_html.index("#m-mem-a")
    # two members may not share a position
    p = fam / "spaces" / "mem-a" / "index.md"
    p.write_text(p.read_text().replace("order: 2", "order: 1"))
    assert any("two members of the family have the same 'order'" in x for x in validate_content(load_content(fam)))
    p.write_text(p.read_text().replace("order: 1", "order: first"))
    assert any("'order' must be an integer" in x for x in validate_content(load_content(fam)))


def test_hypothesis_phrase_and_restated_condition(fam, tmp_path):
    """A member's ``hypothesis_phrase`` is shown wherever its condition is (and for family values under
    exactly its hypothesis), and is linted; a family value that restates its condition is headed
    without the circular "when"."""
    from topology_by_example.content import hypothesis_text
    from topology_by_example.content_lint import lint_content

    a = fam / "spaces" / "mem-a" / "index.md"
    a.write_text(a.read_text().replace("hypothesis: [huge]", 'hypothesis: [huge]\nhypothesis_phrase: "$X$ is enormous"'))
    (fam / "families" / "toy-family" / "values" / "not-beta.md").write_text(
        "---\nproperty: beta\nvalue: true\nwhen: [huge]\nstatus: proved\n---\nToy proof for huge sets.\n")
    f = fam / "families" / "toy-family" / "index.md"
    f.write_text(f.read_text().replace("lean: Big X}", "lean: Big X, property: alpha}"))
    c = load_content(fam)
    assert validate_content(c) == []
    assert c.families["toy-family"].conditions["big"].property == ("alpha", True)
    assert hypothesis_text(c, "mem-a") == "$X$ is enormous"
    assert hypothesis_text(c, "mem-b") == "no condition"
    out = build_site(tmp_path / "site", leanify(fam), with_sources=False).out
    page = (out / "families" / "toy-family.html").read_text(encoding="utf-8")
    table = re.search(r'<table class="detail family-members">.*?</table>', page, re.S).group(0)
    assert re.search(r'Huge member</a> <span class="member-condition">.*?is enormous</span></th>', table)
    heads = [re.sub(r"<[^>]+>", "", h).strip() for h in re.findall(r'<h3 id="v-[a-z-]+-h">(.*?)</h3>', page, re.S)]
    # alpha restates the condition big (no "when"); beta is under exactly mem-a's hypothesis (its phrase)
    assert heads == ["Not gamma", "Alpha", "Beta when \\(X\\) is enormous"]
    sec = page[page.index('id="v-alpha"'):page.index('id="v-not-beta"')]
    assert "The condition that" in sec and "is big" in sec and "restated as a property of the space" in sec
    # the family page's legend says where values are proved
    assert "Values are proved once for the whole family" in page and "Each space page proves" not in page
    # the phrase is prose: linted
    a.write_text(a.read_text().replace("$X$ is enormous", "$X$ is TopologyByExample.Enormous"))
    assert any("lean" in x and "mem-a" in x for x in lint_content(load_content(fam)))
    # a condition's property must exist
    f.write_text(f.read_text().replace("property: alpha}", "property: \"~nosuch\"}"))
    assert any("condition big names unknown property 'nosuch'" in x for x in validate_content(load_content(fam)))
