"""Tests for the Steen & Seebach ↔ Mathlib crosswalk loader, validator and Lean generator
(synthetic data only; the real crosswalk is checked in test_mathlib_crosswalk_data.py)."""

import shutil
from pathlib import Path

import pytest

from topology_by_example.mathlib_crosswalk import (
    check_counterexamples_source,
    load_mathlib_crosswalk,
    validate_mathlib_crosswalk,
)
from topology_by_example.sources import load_source

FIXTURES = Path(__file__).parent / "fixtures"


@pytest.fixture
def world(tmp_path, toy):
    cw = tmp_path / "mathlib-crosswalk"
    shutil.copytree(FIXTURES / "mathlib_crosswalk", cw)
    lean = tmp_path / "lean"
    lean.mkdir()
    (lean / "lakefile.toml").write_text('[[require]]\nname = "mathlib"\nrev = "0000000000000000000000000000000000000000"\n')
    (lean / "lean-toolchain").write_text("leanprover/lean4:v0.0.0\n")
    return toy, cw, lean


def edit(path: Path, old: str, new: str) -> None:
    text = path.read_text()
    assert old in text, old
    path.write_text(text.replace(old, new, 1))


def problems(world):
    toy, cw, lean = world
    return validate_mathlib_crosswalk(load_mathlib_crosswalk(cw), [load_source(toy)], lean_dir=lean)


def test_local_mathlib_requires_a_matching_snapshot(world):
    lean = world[2]
    (lean / "lakefile.toml").write_text('[[require]]\nname = "mathlib"\npath = "vendor/mathlib"\n')
    stamp = lean / "vendor/mathlib/snapshot.json"
    assert any("cannot read the Mathlib pin" in p for p in problems(world))
    stamp.parent.mkdir(parents=True)
    stamp.write_text('{"commit":"wrong"}')
    assert any("vendor/mathlib/snapshot.json pins wrong" in p for p in problems(world))
    stamp.write_text('{"commit":"' + "0" * 40 + '"}')
    assert problems(world) == []


def test_fixture_valid(world):
    assert problems(world) == []
    cw = load_mathlib_crosswalk(world[1])
    assert cw.properties["wobbly"].declarations[0].name == "WobblySpace"
    assert cw.properties["fuzzy"].expression is None
    assert cw.properties["very-sticky"].equivalent_forms[0].proof == "verySticky_iff_true"
    assert [i.checked for i in cw.implications] == ["full", "full", "name-only"]
    assert not cw.implications[2].instance_search
    assert cw.missing[0].conclusion == "sticky"
    assert cw.spaces[3].realisations[0].facts[0].declarations[1].source == "instance : WobblySpace Triple"


@pytest.mark.parametrize(
    "file,old,new,expected",
    [
        ("properties.yaml", "relation: same", "relation: similar", "is not one of"),
        ("properties.yaml", "book: fuzzy", "book: furry", "no mapping for book propert"),
        ("properties.yaml", "kind: class, module: Mathlib.Toy.Sticky}", "kind: klass, module: Mathlib.Toy.Sticky}", "is not one of"),
        ("properties.yaml", "module: Mathlib.Toy.Sticky}\n  expression", "module: Toy.Sticky}\n  expression", "not a Mathlib module"),
        ("properties.yaml", "expression: null", "expression: 'True'", "should have expression null"),
        ("properties.yaml", "expression: WobblySpace X", "expression: ''", "needs a Lean expression"),
        ("properties.yaml", "building_blocks:", "declarations:", "should list building_blocks"),
        ("properties.yaml", "  note: Toy.\n- book: sticky", "  note: Toy.\n  colour: red\n- book: sticky", "unknown field(s) 'colour'"),
        ("properties.yaml", "{name: WeaklyWobblySpace, kind: class, module: Mathlib.Toy.Wobbly,", "{name: WobblySpace, kind: def, module: Mathlib.Toy.Wobbly,", "recorded as"),
        ("implications.yaml", "conclusion: very-sticky", "conclusion: very-wobbly", "not a book property id"),
        ("implications.yaml", "conclusion: very-sticky", "conclusion: fuzzy", "has no Lean expression"),
        ("implications.yaml", "checked: name-only", "checked: maybe", "is not one of"),
        ("implications.yaml", "kind: theorem, module: Mathlib.Toy.Sticky,\n  proof", "kind: lemma, module: Mathlib.Toy.Sticky,\n  proof", "is not one of"),
        ("implications.yaml", "hypotheses: [very-sticky]", "hypotheses: [very-wobbly]", "not a book property id"),
        ("spaces.yaml", "name: The pair", "name: The Pear", "is not the book's name"),
        ("spaces.yaml", "number: 2", "number: 9", "no example with that number"),
        ("spaces.yaml", "library: Counterexamples", "library: Archive", "is not one of"),
        ("spaces.yaml", "property: sticky", "property: fuzzy", "has no Lean expression"),
        ("snapshot.yaml", "toolchain: leanprover/lean4:v0.0.0", "toolchain: leanprover/lean4:v9", "lean/lean-toolchain has"),
        ("snapshot.yaml", "commit: '0000", "commit: '1111", "lean/lakefile.toml pins"),
    ],
)
def test_problems(world, file, old, new, expected):
    edit(world[1] / file, old, new)
    found = problems(world)
    assert any(expected in p for p in found), found


def test_crosswalk_claims(world):
    from topology_by_example.catalogue import crosswalk

    records = list(crosswalk(load_mathlib_crosswalk(world[1])))
    assert records == list(crosswalk(load_mathlib_crosswalk(world[1])))
    assert any(c["proof"] == "WobblySpace" and c["args"] == ("class", "Mathlib.Toy.Wobbly")
               for c in records)
    assert any(c["target"] and c["proof"] == "verySticky_iff_true" and c["target"][0] == "iff" for c in records)
    assert any(c["proof"] == "WobblySpace.sticky X" and c["vars"][-1][0] == "inst" for c in records)
    assert {c["proof"] for c in records if c["target"] == "WobblySpace X"} >= {"instWobbly", "inferInstance"}
    assert any(c["proof"] == "not_sticky_bot X" and c["target"][0] == "local" and
               c["target"][3][0] == "not" for c in records)


def test_counterexamples_source(world):
    cw = load_mathlib_crosswalk(world[1])
    assert check_counterexamples_source(cw, world[1]) == []
    edit(world[1] / "Counterexamples" / "Toy.lean", "theorem Triple.wobbly", "theorem Triple.wibbly")
    edit(world[1] / "Counterexamples" / "Toy.lean", "instance : WobblySpace Triple", "instance : WibblySpace Triple")
    found = check_counterexamples_source(cw, world[1])
    assert any("no declaration Toy.Triple.wobbly" in p for p in found), found
    assert any("does not occur in Counterexamples.Toy" in p for p in found), found
