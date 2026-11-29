"""Data-integrity tests for the real canonical layer, content/.

These never run Lean: `lake build` (from lean/) checks the generated ContentCheck.lean. Here we
check that the content is valid against the source layers and crosswalks, that the grid is
complete, that every slice passes its check, that the differences from the sources are exactly
the pinned ones, and that the generated Lean file is up to date.
"""

import pytest

from topology_by_example.content import (
    CONTENT_DIR,
    book_claims,
    grid,
    grid_problems,
    load_content,
    load_references,
    validate_content,
)
from topology_by_example.content_lean import GENERATED, GENERATED_MODULE, GENERATOR, render
from topology_by_example.mathlib_crosswalk import LEAN_DIR
from topology_by_example.slices import (
    check_slice,
    compare_pinned,
    decide,
    load_pinned,
    parse_row,
    pibase_crosscheck,
    source_differences,
    status_rollup,
)


@pytest.fixture(scope="module")
def content():
    return load_content(CONTENT_DIR)


@pytest.fixture(scope="module")
def refs():
    return load_references()


@pytest.fixture(scope="module")
def cells(content, refs):
    return grid(content, refs, book_claims())


def test_content_valid(content, refs):
    problems = validate_content(content, refs)
    assert problems == [], "\n".join(problems)


def test_grid_complete(cells):
    problems = grid_problems(cells)
    assert problems == [], "\n".join(problems)


@pytest.mark.parametrize("slice_id", sorted(load_content(CONTENT_DIR).slices))
def test_slice_check(content, slice_id):
    s = content.slices[slice_id]
    rep = check_slice(content, s)
    assert rep.problems == [], "\n".join(rep.problems)
    assert len(rep.results) == 2 ** len(s.properties)


def test_differences_pinned(content, refs, cells):
    computed = []
    for s in content.slices.values():
        computed += pibase_crosscheck(content, s, refs)
    computed += source_differences(content, cells)
    problems = compare_pinned(computed, load_pinned())
    assert problems == [], "\n".join(problems)


def test_s1_shape(content):
    s = content.slices["s1"]
    r = status_rollup(content, s)
    assert r["rows"] == {"total": 64, "refuted": 44, "witness": 20, "independent": 0, "unresolved": 0}
    assert decide(content, s, parse_row(s, "101101")).expression == ("sum", ("k-topology", "sorgenfrey-line"))


def test_generated_lean_up_to_date(content, refs):
    expected = render(content, refs.mathlib_crosswalk)
    assert GENERATED.is_file(), f"{GENERATED} is missing; run `uv run {GENERATOR}`"
    assert GENERATED.read_text(encoding="utf-8") == expected, (
        f"{GENERATED} is out of date; run `uv run {GENERATOR}` and then `lake build` in lean/"
    )


def test_lean_root_imports_generated_check():
    root = (LEAN_DIR / "TopologyByExample.lean").read_text(encoding="utf-8")
    assert f"import {GENERATED_MODULE}" in root
