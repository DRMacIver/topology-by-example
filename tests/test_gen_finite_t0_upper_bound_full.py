"""Tests of the 32-coordinate clause cover and certificate generator for finite T₀ rows."""

from __future__ import annotations

import random
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))

import gen_finite_t0_upper_bound_full as gen  # noqa: E402


def _target(seed: int = 1, size: int = 60) -> list[int]:
    """Random rows on the homotopy coordinates, the other coordinates following simple rules,
    so that the set has short implicates mentioning homotopy coordinates."""
    rng = random.Random(seed)
    rows = set()
    while len(rows) < size:
        low = rng.getrandbits(4)
        high = rng.getrandbits(9)
        word = low | (high << 22)
        if word >> 22 & 1:  # simply connected => abelian pi1
            word |= 1 << 24
        rows.add(word)
    return sorted(rows)


def test_properties_match_the_lean_order():
    text = (gen.ROOT / "lean/TopologyByExample/Slices/FiniteT0/Exclusion.lean").read_text()
    slugs = re.findall(r'\| \.\w+ => "([a-z-]+)"', text)
    assert tuple(slugs) == gen.PROPERTIES


def test_easy_clauses_parse():
    names = {name for name, _ in gen.EASY}
    assert names <= {"contentRules", "emptyRules", "groupRules", "componentRules", "torusRules"}
    for _, clause in gen.easy_clauses():
        assert len({i for i, _ in clause}) == len(clause)


def test_prime_implicates_are_valid_and_prime():
    target = _target()
    implicates = gen.prime_implicates(target, 3, require=None)
    assert ((22, False), (24, True)) in implicates
    for clause in implicates:
        assert all(gen.satisfies(w, clause) for w in target)
        for k in range(len(clause)):
            smaller = clause[:k] + clause[k + 1:]
            assert not all(gen.satisfies(w, smaller) for w in target)


def test_cover_and_certificate_cut_out_exactly_the_target():
    target = _target()
    candidates = gen.prime_implicates(target, 5, require=None)
    chosen = gen.lazy_cover(target, candidates, lambda c: len(c) ** 2, log=lambda _: None)
    assert gen.models_of(chosen) == target
    tree = gen.certificate(chosen, target)
    assert gen.check_tree(tree, chosen, target)
    pieces = gen.split_tree(tree, limit=50)
    assert pieces[-1].kind in ("split", "accept", "reject")


def test_render_is_well_formed():
    target = _target(size=20)
    candidates = gen.prime_implicates(target, 5, require=None)
    chosen = gen.lazy_cover(target, candidates, lambda c: len(c) ** 2, log=lambda _: None)
    tree = gen.certificate(chosen, target)
    text = gen.render("Test", "Test", chosen, target, tree, "test")
    assert all(len(line) <= 100 for line in text.splitlines())
    assert text.count("(") == text.count(")")
    assert f"Certificate 32 {len(target)} {len(chosen)}" in text


def test_rule_groups_and_final_module(tmp_path):
    doc = {"format": "finite-t0-lean-clauses-v1", "groups": [
        {"inputs": [], "rules": [{"reason": "a", "clause": ["~acyclic", "rationally-acyclic"]}]},
        {"inputs": ["FiniteHurewiczAcyclic"],
         "rules": [{"reason": "b", "clause": ["~acyclic", "~simply-connected", "aspherical"]}]},
    ]}
    path = tmp_path / "rules.json"
    path.write_text(__import__("json").dumps(doc))
    plain, conditional = gen.load_rule_groups(path)
    assert plain == [((27, False), (28, True))]
    assert conditional == [((22, False), (23, True), (27, False))]
    text = gen.render_final(2320, 2344)
    assert all(len(line) <= 100 for line in text.splitlines())
    assert "realisedRows.ncard ≤ 2320" in text and "realisedRows.ncard ≤ 2344" in text
