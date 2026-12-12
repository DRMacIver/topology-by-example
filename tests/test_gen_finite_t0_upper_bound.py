"""Tests of the generator of the Lean upper bound for the projected finite T₀ rows."""

from __future__ import annotations

import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))

import gen_finite_t0_upper_bound as gen  # noqa: E402


def test_clauses_allow_exactly_the_witness_rows():
    words = gen.witness_words()
    assert len(words) == len(set(words)) == 230
    assert sorted(gen.models([c for _, c in gen.CLAUSES])) == sorted(words)


def test_clause_names_are_distinct_and_coordinates_in_range():
    names = [name for name, _ in gen.CLAUSES]
    assert len(names) == len(set(names))
    assert all(0 <= i < gen.N for _, c in gen.CLAUSES for i, _ in c)


def test_certificate_rejects_only_falsified_clauses_and_accepts_allowed_rows():
    clauses = [c for _, c in gen.CLAUSES]
    words = gen.witness_words()
    tree = gen.certificate(clauses, words)

    def walk(node, pos, neg):
        if node.kind == "reject":
            assert all((neg if b else pos) >> i & 1 for i, b in clauses[node.value])
        elif node.kind == "accept":
            assert pos == words[node.value] and pos | neg == (1 << gen.N) - 1
        else:
            walk(node.no, pos, neg | 1 << node.value)
            walk(node.yes, pos | 1 << node.value, neg)

    walk(tree, 0, 0)


def test_every_clause_has_a_lean_proof():
    sources = "".join((gen.LEAN_DIR / f"UpperBound{m}.lean").read_text(encoding="utf-8")
                      for m in gen.CLAUSE_MODULES)
    for name, clause in gen.CLAUSES:
        lits = ", ".join(f"({i}, {'true' if b else 'false'})" for i, b in clause)
        pattern = rf"theorem {name} :\s*ClauseValid \[{re.escape(lits)}\]"
        assert re.search(pattern, sources), name


def test_generated_files_are_up_to_date():
    words = gen.witness_words()
    tree = gen.certificate([c for _, c in gen.CLAUSES], words)
    assert gen.OUTPUT.read_text(encoding="utf-8") == gen.render(words, tree)
    assert gen.VALID.read_text(encoding="utf-8") == gen.render_valid()
    assert gen.FINAL.read_text(encoding="utf-8") == gen.render_final()
