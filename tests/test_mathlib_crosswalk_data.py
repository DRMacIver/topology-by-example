"""Data-integrity tests for the real Steen & Seebach ↔ Mathlib crosswalk.

These never run Lean: `lake build` (from lean/) is the crosswalk's check. Here we
check that the YAML is valid and that the committed Lean check file is exactly
what the generator produces from it.
"""

import pytest

from topology_by_example import SOURCES_DIR
from topology_by_example.crosswalk import load_crosswalk
from topology_by_example.mathlib_crosswalk import (
    GENERATED_LEAN,
    GENERATOR,
    LEAN_DIR,
    check_counterexamples_source,
    load_mathlib_crosswalk,
    render_lean,
    validate_mathlib_crosswalk,
)
from topology_by_example.sources import load_source

pytestmark = pytest.mark.integration

BOOKS = ("steen-seebach-2e",)


def test_mathlib_crosswalk_valid():
    books = [load_source(SOURCES_DIR / b) for b in BOOKS]
    problems = validate_mathlib_crosswalk(
        load_mathlib_crosswalk(), books, pibase_crosswalk=load_crosswalk(), lean_dir=LEAN_DIR
    )
    assert problems == [], "\n".join(problems)


def test_generated_lean_up_to_date():
    expected = render_lean(load_mathlib_crosswalk())
    assert GENERATED_LEAN.is_file(), f"{GENERATED_LEAN} is missing; run `uv run {GENERATOR}`"
    assert GENERATED_LEAN.read_text(encoding="utf-8") == expected, (
        f"{GENERATED_LEAN} is out of date; run `uv run {GENERATOR}` and then `lake build` in lean/"
    )


def test_lean_root_imports_generated_check():
    root = (LEAN_DIR / "TopologyByExample.lean").read_text(encoding="utf-8")
    assert "import TopologyByExample.Crosswalk.MathlibCheck" in root


def test_counterexamples_declarations():
    """Counterexamples/ has no prebuilt cache, so its declarations are checked against the
    Mathlib sources that `lake` fetched into lean/.lake (skipped when absent)."""
    mathlib = LEAN_DIR / ".lake" / "packages" / "mathlib"
    if not (mathlib / "Counterexamples").is_dir():
        pytest.skip("no Mathlib checkout in lean/.lake (run `lake exe cache get` in lean/)")
    problems = check_counterexamples_source(load_mathlib_crosswalk(), mathlib)
    assert problems == [], "\n".join(problems)
