"""Data-integrity tests for the real Steen & Seebach ↔ Mathlib crosswalk.

"""

import pytest

from topology_by_example import SOURCES_DIR
from topology_by_example.crosswalk import load_crosswalk
from topology_by_example.mathlib_crosswalk import (
    LEAN_DIR,
    check_counterexamples_source,
    load_mathlib_crosswalk,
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


def test_counterexamples_declarations():
    """Counterexamples/ has no prebuilt cache, so its declarations are checked against the
    Mathlib sources that `lake` fetched into lean/.lake (skipped when absent)."""
    mathlib = LEAN_DIR / ".lake" / "packages" / "mathlib"
    if not (mathlib / "Counterexamples").is_dir():
        pytest.skip("no Mathlib checkout in lean/.lake (run `lake exe cache get` in lean/)")
    problems = check_counterexamples_source(load_mathlib_crosswalk(), mathlib)
    assert problems == [], "\n".join(problems)
