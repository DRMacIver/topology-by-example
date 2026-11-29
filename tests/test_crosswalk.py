"""Tests for the crosswalk and the book-vs-pi-Base comparison (synthetic data only)."""

import shutil
from pathlib import Path

import pytest
import yaml

from topology_by_example import compare_pibase
from topology_by_example.compare_pibase import (
    build_reports,
    compare,
    computed_disagreements,
    load_pinned,
    strip_ours,
    write_disagreements,
)
from topology_by_example.crosswalk import load_crosswalk, validate_crosswalk
from topology_by_example.pibase import load_pibase
from topology_by_example.sources import load_source

FIXTURES = Path(__file__).parent / "fixtures"


@pytest.fixture
def world(tmp_path, toy):
    """The toy book (as both 'editions'), the toy pi-Base layer and the toy crosswalk."""
    sources = toy.parent
    shutil.copytree(FIXTURES / "pibase", sources / "pi-base")
    cw = tmp_path / "crosswalk"
    shutil.copytree(FIXTURES / "crosswalk", cw)
    return sources, cw


def edit(path: Path, old: str, new: str) -> None:
    text = path.read_text()
    assert old in text, old
    path.write_text(text.replace(old, new, 1))


def problems(world):
    sources, cw = world
    return validate_crosswalk(load_crosswalk(cw), [load_source(sources / "toy")], load_pibase(sources / "pi-base"))


def test_fixture_crosswalk_valid(world):
    assert problems(world) == []
    cw = load_crosswalk(world[1])
    assert cw.spaces[3].correspondence == "family"
    assert cw.spaces[3].not_compared[0].space == "S000004"
    m = cw.properties["very-sticky"]
    assert m.pibase == (("P000003", True), ("P000004", False))
    assert m.formula_text == "P000003 & ~P000004"
    assert m.comparable and not cw.properties["fuzzy"].comparable


@pytest.mark.parametrize(
    "file,old,new,expected",
    [
        ("spaces.yaml", "pibase: [S000002]", "pibase: [S000042]", "unknown pi-Base space S000042"),
        ("spaces.yaml", "name: The pair", "name: The Pear", "is not the book's name"),
        ("spaces.yaml", "correspondence: none", "correspondence: maybe", "is not one of"),
        ("spaces.yaml", "correspondence: alias-or-text", "correspondence: counterexamples-id", "has counterexamples_id None"),
        ("spaces.yaml", "pibase: [S000001]", "pibase: [S000002]", "S000001 has counterexamples_id 1 but the crosswalk row #1"),
        ("spaces.yaml", "pibase: []", "pibase: [S000004]", "correspondence 'none' but pi-Base spaces are listed"),
        ("spaces.yaml", "- number: 4\n", "- number: 9\n", "no mapping for example(s) [4]"),
        ("spaces.yaml", "{space: S000004, reason: Degenerate.}", "{space: S000003, reason: x}", "both listed and not_compared"),
        ("properties.yaml", "pibase: [P000001]", "pibase: [P000009]", "unknown pi-Base property P000009"),
        ("properties.yaml", "pibase_names: [Wobbly]", "pibase_names: [Wibbly]", "pibase_names ['Wibbly'] should be ['Wobbly']"),
        ("properties.yaml", "relation: absent", "relation: missing", "is not one of"),
        ("properties.yaml", "book: fuzzy", "book: furry", "no mapping for book propert"),
        ("properties.yaml", "relation: conjunction", "relation: same", "exactly one positive literal"),
        ("properties.yaml", "pibase: [P000001]", "pibase: [Q1]", "should look like P000016"),
        ("properties.yaml", "  note: Absent.", "  note: Absent.\n  colour: red", "unknown field(s) 'colour'"),
    ],
)
def test_crosswalk_problems(world, file, old, new, expected):
    edit(world[1] / file, old, new)
    found = problems(world)
    assert any(expected in p for p in found), found


def test_upstream_correction(world):
    sources, cw = world
    # S000002 claims to be example 1 upstream; record that as a correction to example 2.
    edit(sources / "pi-base" / "spaces.yaml", "name: The pair", "name: The pair\n  counterexamples_id: 1")
    found = problems(world)
    assert any("S000002 has counterexamples_id 1" in p for p in found), found
    edit(
        cw / "spaces.yaml",
        "  note: By alias.",
        "  upstream_corrections:\n  - {space: S000002, field: counterexamples_id, upstream: 1, corrected: 2, reason: x}\n"
        "  note: By alias.",
    )
    assert problems(world) == []


def run_compare(world, **kw):
    sources, cw = world
    return compare(load_source(sources / "toy"), load_pibase(sources / "pi-base"), load_crosswalk(cw), **kw)


def by_key(report):
    return {(c.example, c.property, c.pibase_space): c for c in report.comparisons}


def test_compare_categories(world):
    r = run_compare(world)
    assert dict(r.counts()) == {
        "agree": 4,
        "disagree": 2,
        "book-conflict": 2,
        "pibase-unknown": 2,
        "book-unreadable-pibase-known": 1,
        "both-unknown": 1,
    }
    c = by_key(r)
    d = c[(1, "very-sticky", "S000001")]  # book 1; pi-Base: very sticky but smooth
    assert d.category == "disagree" and d.pibase.value is False
    assert d.pibase.basis == "deduced" and d.pibase.reference == "T000002 from P000001, P000002"
    assert d.pibase.proof == ["T000001", "T000002"]
    assert d.pibase.assumptions == ["P000001", "P000003"]
    a = c[(1, "wobbly", "S000001")]
    assert a.category == "agree" and a.pibase.reference == "spaces/S000001/properties/P000001.md"
    assert c[(2, "sticky", "S000002")].category == "book-conflict"
    assert c[(2, "sticky", "S000002")].marks == {"main": "1", "small": "0"}
    assert c[(3, "sticky", "S000005")].category == "disagree"
    assert c[(3, "very-sticky", "S000003")].category == "book-unreadable-pibase-known"
    assert [(n.example, n.reason) for n in r.not_comparable] == [(4, "example has no pi-Base space")] * 3
    diffs = {(n, p): v for n, p, v in r.family_differences}
    assert diffs == {
        (3, "sticky"): {"S000003": False, "S000005": True},
        (3, "very-sticky"): {"S000003": False, "S000005": None},
    }


def test_uncertain_rows_excluded_by_default(world):
    edit(world[1] / "spaces.yaml", "correspondence: alias-or-text", "correspondence: uncertain")
    r = run_compare(world)
    assert not any(c.example == 2 for c in r.comparisons)
    assert any(n.example == 2 and n.reason == "example mapping uncertain" for n in r.not_comparable)
    assert any(c.example == 2 for c in run_compare(world, include_uncertain=True).comparisons)


def test_absent_property_not_comparable(world):
    edit(world[1] / "properties.yaml", "relation: same\n  pibase: [P000002]\n  pibase_names: [Sticky]",
         "relation: absent\n  pibase: []")
    r = run_compare(world)
    assert any(n.reason == "property absent in pi-Base" for n in r.not_comparable)


def test_pinned_disagreements_roundtrip(world, tmp_path):
    sources, cw = world
    reports = build_reports(["toy"], sources, cw)
    path = cw / "disagreements.yaml"
    assert write_disagreements(path, reports) == (4, 0)
    pinned = load_pinned(path)
    assert [strip_ours(e) for e in pinned] == computed_disagreements(reports)
    assert {e["status"] for e in pinned} == {"unadjudicated"}
    # Our status and note survive a rewrite; entries that vanish are dropped.
    pinned[0]["status"] = "book-wrong"
    pinned[0]["note"] = "checked"
    pinned.append(dict(pinned[1], example=99))
    path.write_text(yaml.safe_dump(pinned, sort_keys=False))
    assert write_disagreements(path, reports) == (4, 1)
    again = load_pinned(path)
    assert again[0]["status"] == "book-wrong" and again[0]["note"] == "checked"


def test_cli(world, capsys, tmp_path):
    sources, cw = world
    # The CLI only knows the real book ids; exercise it through build_reports + formatters.
    reports = build_reports(["toy"], sources, cw)
    text = compare_pibase.to_text(reports)
    assert "disagree: 2" in text and "#1 very-sticky" in text and "Family rows whose instances differ" in text
    csv_text = compare_pibase.to_csv(reports)
    assert csv_text.splitlines()[0].startswith("book,example,property,category")
    assert "not-comparable" in csv_text
    import json

    data = json.loads(compare_pibase.to_json(reports))
    assert data[0]["counts"]["disagree"] == 2
