"""How the grid compares our values with the sources: a book's notion that bundles other properties
(``book_bundles``), a book dash read as false, and negated π-Base cross-ids (``~P000004``). On the
synthetic fixtures (tests/fixtures/content, tests/fixtures/crosswalk, tests/fixtures/pibase) only.

In the fixture content s011 is not alpha, beta and gamma (row 011); top has all three."""

import shutil
from pathlib import Path
from types import SimpleNamespace

import pytest

from topology_by_example.content import (References, book_expression_matches, grid, load_content,
                                         validate_content)
from topology_by_example.content_references import ReferenceContext, implied_references
from topology_by_example.crosswalk import load_crosswalk
from topology_by_example.pibase import load_pibase

FIXTURES = Path(__file__).parent / "fixtures"
EDITION = "steen-seebach-2e"


@pytest.fixture
def copy(tmp_path) -> Path:
    root = tmp_path / "content"
    shutil.copytree(FIXTURES / "content", root)
    return root


def front(root: Path, rel: str, extra: str) -> None:
    p = root / rel
    p.write_text(p.read_text().replace("---\n", f"---\n{extra}", 1))


def book(cells: dict) -> dict:
    """The book's merged claims, {(example, book property): status}, as ``grid`` takes them."""
    return {EDITION: {k: SimpleNamespace(status=v, marks={"chart": v}) for k, v in cells.items()}}


def flags(c, books, refs=None) -> dict:
    return {(x.space, x.property): x.flags for x in grid(c, refs, books) if x.flags}


def test_book_dash_reads_as_false(copy):
    front(copy, "properties/alpha.md", "cross_ids: {steen-seebach: wobbly}\n")
    front(copy, "spaces/s011/index.md", "cross_ids: {steen-seebach: [1]}\n")
    front(copy, "spaces/top/index.md", "cross_ids: {steen-seebach: [2]}\n")
    c = load_content(copy)
    # a dash where we say false (s011 is not alpha) is no difference; where we say true it is
    got = flags(c, book({(1, "wobbly"): "inapplicable", (2, "wobbly"): "inapplicable"}))
    assert got == {("top", "alpha"): [f"{EDITION}#2 says inapplicable (so false), we say true"]}
    # the source's value is still shown as printed
    cell = next(x for x in grid(c, None, book({(1, "wobbly"): "inapplicable"}))
                if (x.space, x.property) == ("s011", "alpha"))
    assert cell.sources[f"{EDITION}#1"]["value"] == "inapplicable" and cell.flags == []


def test_book_bundles_compare_the_conjunction(copy):
    # the book's "very sticky" is our gamma together with alpha
    front(copy, "properties/gamma.md", "cross_ids: {steen-seebach: very-sticky}\n")
    front(copy, "spaces/s011/index.md", "cross_ids: {steen-seebach: [1]}\n")
    front(copy, "spaces/top/index.md", "cross_ids: {steen-seebach: [2]}\n")
    marks = book({(1, "very-sticky"): "lacks", (2, "very-sticky"): "has"})
    c = load_content(copy)
    # without the bundle, the book's "lacks" on s011 (gamma, not alpha) is a difference
    assert flags(c, marks) == {("s011", "gamma"): [f"{EDITION}#1 says false, we say true"]}
    front(copy, "properties/gamma.md", "book_bundles: [alpha]\n")
    c = load_content(copy)
    assert c.properties["gamma"].book_bundles == ("alpha",)
    # with it, the book is right about its own notion: gamma and alpha is false on s011, true on top
    assert flags(c, marks) == {}
    # a book "has" where the conjunction fails is still a difference
    marks = book({(1, "very-sticky"): "has", (2, "very-sticky"): "has"})
    assert flags(c, marks) == {("s011", "gamma"): [f"{EDITION}#1 says true, we say false"]}


def test_book_bundles_validation(copy):
    refs = References(pibase=load_pibase(FIXTURES / "pibase"), pibase_crosswalk=load_crosswalk(FIXTURES / "crosswalk"))
    # the crosswalk maps the book's very-sticky to P000003 and ~P000004: our gamma (P000003) with the
    # bundled alpha, which is not-smooth (a negated cross-id)
    front(copy, "properties/gamma.md", "cross_ids: {steen-seebach: very-sticky, pi-base: P000003}\n")
    front(copy, "properties/alpha.md", "cross_ids: {pi-base: \"~P000004\"}\n")
    c = load_content(copy)
    assert c.properties["alpha"].pibase_literal == ("P000004", False)
    probs = [x for x in validate_content(c, refs) if "crosswalk" in x]
    assert probs == ["properties/gamma.md: the book--pi-Base crosswalk does not map 'very-sticky' to exactly P000003"]
    front(copy, "properties/gamma.md", "book_bundles: [alpha]\n")
    c = load_content(copy)
    assert [x for x in validate_content(c, refs) if "crosswalk" in x or "book_bundles" in x] == []
    # a bundle names another property, and needs a book cross-id
    front(copy, "properties/beta.md", "book_bundles: [beta, nope]\n")
    probs = validate_content(load_content(copy), refs)
    assert "properties/beta.md: book_bundles names 'beta', which is not another property" in probs
    assert "properties/beta.md: book_bundles names 'nope', which is not another property" in probs
    assert any("properties/beta.md: book_bundles says what the book's column bundles" in x for x in probs)


def test_book_expression_matches_the_conjunction(copy):
    front(copy, "properties/gamma.md", "book_bundles: [alpha]\n")
    c = load_content(copy)
    g = c.properties["gamma"]
    assert book_expression_matches(c, g, "ToyGamma X ∧ ToyAlpha X")
    assert book_expression_matches(c, g, "ToyAlpha X ∧ ToyGamma X")
    assert not book_expression_matches(c, g, "ToyGamma X")
    assert not book_expression_matches(c, g, "ToyGamma X ∧ ToyBeta X")
    assert book_expression_matches(c, c.properties["beta"], "ToyBeta X")


def test_negated_pibase_cross_id(copy):
    refs = References(pibase=load_pibase(FIXTURES / "pibase"))
    front(copy, "spaces/s011/index.md", "cross_ids: {pi-base: S000001}\n")
    front(copy, "properties/beta.md", "cross_ids: {pi-base: P000001}\n")  # S1 wobbles: beta true
    c = load_content(copy)
    cells = {(x.space, x.property): x for x in grid(c, refs)}
    assert cells[("s011", "beta")].sources["pi-base#S000001"]["value"] == "true" and not cells[("s011", "beta")].flags
    # as the negation of wobbly, π-Base's value is false, and disagrees with our true
    p = copy / "properties" / "beta.md"
    p.write_text(p.read_text().replace("pi-base: P000001", 'pi-base: "~P000001"'))
    c = load_content(copy)
    cell = {(x.space, x.property): x for x in grid(c, refs)}[("s011", "beta")]
    assert cell.sources["pi-base#S000001"]["value"] == "false" and cell.flags == ["pi-base#S000001 says false, we say true"]
    assert [x for x in validate_content(c, refs) if "pi-base" in x] == []
    # the reference it implies is π-Base's property itself
    refs_ = implied_references(c.properties["beta"], ReferenceContext())
    assert [(r.source, r.locator) for r in refs_] == [("pi-base", "P000001")]
    # a malformed id is reported
    p.write_text(p.read_text().replace('"~P000001"', '"~X1"'))
    assert any("is not of the form P000000 (or ~P000000, negated)" in x
               for x in validate_content(load_content(copy), refs))


def test_several_pibase_ids(copy):
    """A row may cover several π-Base spaces: each is compared with it under its own key, cited, and
    covered by that row alone; the crosswalk's instances of the row's book examples bound them."""
    refs = References(pibase=load_pibase(FIXTURES / "pibase"))
    front(copy, "properties/beta.md", "cross_ids: {pi-base: P000001}\n")  # S1 wobbles, S2 does not
    front(copy, "spaces/s011/index.md", "cross_ids: {pi-base: [S000001, S000002]}\n")
    c = load_content(copy)
    assert c.spaces["s011"].pibase_ids == ("S000001", "S000002")
    assert [x for x in validate_content(c, refs) if "pi-base" in x] == []
    cell = {(x.space, x.property): x for x in grid(c, refs)}[("s011", "beta")]
    assert cell.sources["pi-base#S000001"]["value"] == "true"
    assert cell.sources["pi-base#S000002"]["value"] == "false"
    assert cell.flags == ["pi-base#S000002 says false, we say true"]  # names the source space that disagrees
    refs_ = implied_references(c.spaces["s011"], ReferenceContext())
    assert [(r.source, r.locator) for r in refs_] == [("pi-base", "S000001"), ("pi-base", "S000002")]
    # the single form is the same as a one-element list
    front(copy, "spaces/top/index.md", "cross_ids: {pi-base: S000005}\n")
    assert load_content(copy).spaces["top"].pibase_ids == ("S000005",)
    # a π-Base space is covered by one row; an id must be in the snapshot; the list must be ids
    front(copy, "spaces/s110/index.md", "cross_ids: {pi-base: [S000002, S000999]}\n")
    problems = "\n".join(validate_content(load_content(copy), refs))
    assert "pi-base space S000002 is already covered by the space s011" in problems
    assert "pi-base space S000999 is not in the snapshot" in problems
    p = copy / "spaces" / "s110" / "index.md"
    p.write_text(p.read_text().replace("[S000002, S000999]", "[S1]"))
    assert any("must be a π-Base space id S000000 or a non-empty list" in x
               for x in validate_content(load_content(copy), refs))


def test_several_pibase_ids_against_the_crosswalk(copy):
    """Each π-Base id must be among the crosswalk's instances of the row's book examples."""
    refs = References(pibase=load_pibase(FIXTURES / "pibase"), pibase_crosswalk=load_crosswalk(FIXTURES / "crosswalk"))
    front(copy, "spaces/s011/index.md", "cross_ids: {steen-seebach: [3], pi-base: [S000003, S000005]}\n")
    assert [x for x in validate_content(load_content(copy), refs) if "crosswalk" in x] == []
    p = copy / "spaces" / "s011" / "index.md"
    p.write_text(p.read_text().replace("[S000003, S000005]", "[S000003, S000002]"))
    assert any("the book--pi-Base crosswalk maps #3 to S000003, S000005, not S000002" in x
               for x in validate_content(load_content(copy), refs))
