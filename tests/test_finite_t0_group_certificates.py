"""Fast checks of the group-certificate generator (Knuth--Bendix with proofs, coset tables,
permutation representations), against the Python mirror of the Lean checkers."""

from __future__ import annotations

import sys
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))

import finite_t0_group_certificates as gc  # noqa: E402


def pres(gens: int, rels: list[str], names: str) -> gc.Pres:
    return gc.Pres(gens, [gc.parse_word(r, names) for r in rels], names)


S3 = pres(2, ["aa", "bbb", "abab"], "ab")
BINARY_ICOSAHEDRAL = pres(2, ["ststSSS", "sssTTTTT"], "st")


def table_and_derivation(p: gc.Pres) -> tuple[gc.Derivation, gc.CosetTable]:
    kb = gc.complete(p)
    t = gc.coset_table(kb)
    d, flat = kb.deriv.pruned([fs for row in t.edges for _, fs in row])
    it = iter(flat)
    return d, gc.CosetTable(t.reps, [[(j, next(it)) for j, _ in row] for row in t.edges])


def test_free_reduce_and_inverse():
    w = gc.parse_word("abBAab", "ab")
    assert gc.free_reduce(w) == gc.parse_word("ab", "ab")
    assert gc.free_reduce(w + gc.inv_word(w)) == ()


@pytest.mark.parametrize(
    ("p", "order"),
    [(pres(1, ["aa"], "a"), 2), (pres(1, ["aaa"], "a"), 3), (S3, 6), (BINARY_ICOSAHEDRAL, 120)],
)
def test_coset_tables_have_the_right_order_and_check(p, order):
    d, t = table_and_derivation(p)
    assert len(t.reps) == order
    assert gc.check_derivation(d)
    assert gc.check_coset_table(d, t)
    r = gc.relabel_bfs(gc.regular_rep(t, p.gens))
    assert gc.check_perm_rep(p, r)
    assert gc.transitivity_tree(r) is not None


def test_coset_table_proof_extraction_from_transitions():
    _, table = table_and_derivation(S3)
    rep = gc.regular_rep(table, S3.gens)
    transitions = [[rep.act(letter ^ 1, i) for letter in range(2 * S3.gens)]
                   for i in range(rep.deg)]
    d, proof = gc.certify_coset_table(S3, transitions)
    assert len(proof.reps) == 6
    assert gc.check_derivation(d) and gc.check_coset_table(d, proof)

    # A one-vertex quotient of an infinite group gives no proof of an upper bound.
    assert gc.certify_coset_table(gc.Pres(1, []), [[0, 0]]) is None


def test_corrupted_certificates_are_rejected():
    d, t = table_and_derivation(S3)
    # change one edge target
    i, s = 1, 0
    j, fs = t.edges[i][s]
    bad = gc.CosetTable(t.reps, [list(row) for row in t.edges])
    bad.edges[i][s] = ((j + 1) % len(t.reps), fs)
    assert not gc.check_coset_table(d, bad)
    # corrupt a lemma target
    if d.lemma_targets:
        d.lemma_targets[0] = d.lemma_targets[0] + (0,)
        assert not gc.check_derivation(d)


def test_membership_and_abelian_claims():
    z2 = gc.Bundle("z2", pres(2, ["abAB"], "ab"))
    idx = z2.claim(gc.parse_word("abaBAAbB", "ab"))
    z2.finalize()
    w = gc.parse_word("abaBAAbB", "ab")
    assert gc.proves(z2.deriv, w, z2.final[idx])
    with pytest.raises(ValueError):
        z2.claim(gc.parse_word("a", "ab"))


def test_trivial_group():
    kb = gc.complete(pres(2, ["AbaBB", "BabAA"], "ab"))
    assert kb.normal_forms() == [()]
    for w, fs in gc.trivial_claims(kb):
        assert gc.proves(kb.deriv, w, fs)


def test_binary_icosahedral_is_perfect_and_the_235_triangle_presentation_is_not():
    kb = gc.complete(BINARY_ICOSAHEDRAL.with_commutators())
    assert kb.normal_forms() == [()]
    # <s, t | s^2 = t^3 = (ts)^5> has abelianisation Z/19, so it is not perfect
    tri = pres(2, ["ssTTT", "tttSTSTSTSTST"], "st")
    assert len(gc.complete(tri.with_commutators()).normal_forms()) == 19


def test_matrix_and_integer_representations():
    p = pres(2, ["aa", "bbb"], "ab")
    fwd = [(-1, 0, 0, 1), (0, -1, 1, -1)]
    w = gc.positive_word(fwd, 2)
    dets = [a * d - b * c for (a, b, c, d) in fwd]
    bwd = [(d * e, -b * e, -c * e, a * e) for (a, b, c, d), e in zip(fwd, dets)]
    assert all(gc.mat_mul(m, n) == gc.ID2 for m, n in zip(fwd, bwd))
    assert all(gc.word_mat(fwd, bwd, r) == gc.ID2 for r in p.rels)
    assert all(x > 0 for x in gc.word_mat(fwd, bwd, w))
    klein = pres(2, ["baBa"], "ab")
    assert all(gc.word_weight([0, 1], r) == 0 for r in klein.rels)


@pytest.mark.parametrize(("p", "order"), [
    (pres(1, ["aa"], "a"), 2),
    (S3, 6),
    (pres(3, ["CaBCaBB", "CaBaBaBC", "CbAcbAcA"], "abc"), 120),
])
def test_enumeration_proves_upper_and_lower_bounds(p, order):
    d, table = gc.enumerate_cosets_with_proofs(p)
    assert len(table.reps) == order
    assert gc.check_derivation(d)
    assert gc.check_coset_table(d, table)
    action = gc.relabel_bfs(gc.regular_rep(table, p.gens))
    assert gc.check_perm_rep(p, action)
    assert gc.transitivity_tree(action) is not None


def test_enumeration_stops_at_temporary_row_limit():
    assert gc.enumerate_cosets_with_proofs(pres(1, [], "a"), 8) is None
    assert gc.enumerate_cosets_with_proofs(S3, 2) is None


def test_normal_form_is_reduce_without_the_proof_and_continues():
    """``normal_form`` is the word ``reduce`` gives, and ``normal_form(w, after)`` that of
    ``after + w`` for a normal form ``after``: so the normal form of each power of a word follows
    from the one before. On random presentations, completed or cut off (not confluent)."""
    import random

    rng = random.Random(1)
    for _ in range(60):
        gens = rng.randint(1, 3)
        rels = [tuple(rng.randrange(2 * gens) for _ in range(rng.randint(1, 6))) for _ in range(rng.randint(1, 3))]
        kb = gc.KnuthBendix(gc.Pres(gens, rels), max_rules=60)
        try:
            kb.complete()
        except RuntimeError:
            pass
        for _ in range(20):
            w = tuple(rng.randrange(2 * gens) for _ in range(rng.randint(0, 7)))
            power = kb.normal_form(w)
            assert power == kb.reduce(w)[0]
            for k in range(2, 8):
                power = kb.normal_form(w, power)
                assert power == kb.reduce(w * k)[0], (rels, w, k)


def test_native_normal_form_is_the_reference(monkeypatch):
    """The Rust kernel of ``normal_form`` (``_query.RewriteTrie``) against the Python loop
    (``normal_form_reference``): the same words on the same systems while they are completed
    (rules added, removed and given new right-hand sides) and after, and a completion that
    rewrites with the kernel ends with the rules of one that rewrites in Python."""
    import random

    if gc._NATIVE_TRIE is None:
        pytest.skip("the extension lacks the rewriting kernel")
    rng = random.Random(2)
    compared = 0
    for _ in range(40):
        gens = rng.randint(1, 3)
        rels = [tuple(rng.randrange(2 * gens) for _ in range(rng.randint(1, 7))) for _ in range(rng.randint(1, 3))]
        kb = gc.KnuthBendix(gc.Pres(gens, rels), max_rules=80, proofs=False)
        assert kb._native is not None
        words = [tuple(rng.randrange(2 * gens) for _ in range(rng.randint(0, 12))) for _ in range(12)]

        def both(w, after=(), kb=kb):
            nonlocal compared
            got = kb._native.normal_form(w, after)
            assert got == kb.normal_form_reference(w, after) and type(got) is tuple
            compared += 1
            return got

        # (every rewriting of the completion is compared as it happens)
        monkeypatch.setattr(kb, "normal_form", both)
        try:
            kb.complete()
        except RuntimeError:
            pass
        assert len(kb._native) == len(kb.rules)
        for w in words:
            power = both(w)
            for _ in range(3):
                power = both(list(w), power)
        with monkeypatch.context() as m:
            m.setattr(gc, "_NATIVE_TRIE", None)
            plain = gc.KnuthBendix(gc.Pres(gens, rels), max_rules=80, proofs=False)
            assert plain._native is None
            try:
                plain.complete()
            except RuntimeError:
                pass
        assert list(plain.rules.items()) == list(kb.rules.items())
        assert [plain.normal_form(w) for w in words] == [kb._native.normal_form(w) for w in words]
    assert compared > 5000
    with pytest.raises(IndexError):
        kb._native.normal_form((2 * gens,))
