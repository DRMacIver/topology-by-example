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
    """The Counterexamples sources ship with the project, even without a Lean installation."""
    mathlib = LEAN_DIR / "vendor" / "mathlib"
    assert (mathlib / "Counterexamples").is_dir()
    problems = check_counterexamples_source(load_mathlib_crosswalk(), mathlib)
    assert problems == [], "\n".join(problems)
