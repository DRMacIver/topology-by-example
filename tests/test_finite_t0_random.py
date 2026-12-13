"""Tests of the random finite T₀ generators (`tools/finite_t0_random.py`) and of the
small-cancellation checks added to `tools/finite_t0_reduce.py`."""

from __future__ import annotations

import json
import random
import sys
from argparse import Namespace
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))

import finite_poset_constructions as fc  # noqa: E402
import finite_t0_random as T  # noqa: E402
import finite_t0_reduce as R  # noqa: E402
from finite_poset_search import upper_sets  # noqa: E402

ALLOWED = R.load_allowed() if R.ALLOWED.exists() else None
needs_allowed = pytest.mark.skipif(ALLOWED is None, reason="work/finite-poset-study not present")


def w(text: str, names: str = "abcdef") -> tuple[int, ...]:
    return tuple(2 * names.index(c.lower()) + c.isupper() for c in text)


# ---------------------------------------------------------------- generators

@pytest.mark.parametrize("name", sorted(T.GENERATORS))
def test_generators_give_posets_labelled_along_linear_extensions(name):
    rng = random.Random(name)
    for _ in range(15):
        down, params = T.GENERATORS[name](rng, 200)
        assert R.is_poset(down)
        assert fc.is_linear_extension(down)
        assert isinstance(params, dict)


@pytest.mark.parametrize("name", sorted(T.GENERATORS))
def test_draws_are_reproducible(name):
    mix = {k: (1.0 if k == name else 0.0) for k in T.GENERATORS}
    for i in range(5):
        a = T.draw(i, 7, mix)
        b = T.draw(i, 7, mix)
        assert a[0] == b[0] == name
        assert R.canonical(a[1]).digest == R.canonical(b[1]).digest
        assert a[2] == b[2]
        assert 10 <= len(a[1]) <= 200 or a[3] == 50


def test_graded_parameters_are_respected():
    rng = random.Random(1)
    for _ in range(30):
        down, params = T.gen_graded(rng)
        assert len(down) == sum(params["widths"])
        if params["connect"]:
            assert T.is_connected(down)
        else:
            assert R.height(down) <= params["layers"] - 1


def test_lm_parameters_are_respected():
    rng = random.Random(2)
    for _ in range(30):
        down, params = T.gen_lm(rng)
        assert len(down) == params["n"] + params["edges"] + params["triangles"]
        assert R.height(down) <= 2
        if params["q"] == 1.0:
            assert params["edges"] == params["n"] * (params["n"] - 1) // 2


def test_surfaces_without_edits_are_closed_surfaces():
    rng = random.Random(3)
    seen = 0
    for _ in range(40):
        down, params = T.gen_surface(rng)
        if params["removed"] or params["added"]:
            continue
        seen += 1
        chi = R.euler_characteristic(down)
        expected = 2 - sum({"S2": 0, "RP2": 1, "T2": 2}[p] for p in params["parts"])
        assert chi == expected, params
    assert seen


def test_presentation_sizes():
    rng = random.Random(4)
    for _ in range(20):
        down, params = T.gen_presentation(rng)
        rels = params["relators"]
        assert 3 <= min(map(len, rels)) and max(map(len, rels)) <= 12
        assert len(down) == 4 * sum(map(len, rels)) + 1 + 3 * params["gens"] + len(rels)
        for r in rels:
            assert all(r[i] != -r[i + 1] for i in range(len(r) - 1)) and r[0] != -r[-1]


def test_pending_replay_preserves_poset_and_sampler_origin(tmp_path, monkeypatch):
    params = {"gens": 1, "relators": [[1, 1, 1]]}
    down = fc.presentation_complex(params["gens"], params["relators"])
    item = {
        "digest": R.canonical(down).digest,
        "n": len(down),
        "covers": [list(edge) for edge in R.covers_of(down)],
        "unknown": [R.ASPH],
        "origin": {"generator": "presentation", "index": 0, "params": params},
    }
    pending = tmp_path / "pending.json"
    resolved = tmp_path / "resolved.json"
    T.write_json(pending, {"rows": {R.row_string(0): [item]}})
    monkeypatch.setattr(T, "PENDING", pending)
    monkeypatch.setattr(T, "RESOLVED", resolved)
    monkeypatch.setattr(T, "load_best", lambda: ({}, {}))
    monkeypatch.setattr(T, "load_index", R.CoreIndex)
    monkeypatch.setattr(R, "load_allowed", lambda: [0])

    def leave_pending(self, sp):
        assert sp.sample_origin == item["origin"]
        sp.status = "pending"

    monkeypatch.setattr(R.Evaluator, "run", leave_pending)
    T.resolve_pending(Namespace(sat=1, group=1, minutes=1))

    replay = json.loads(resolved.read_text())["still_pending"][item["digest"]]
    assert replay["covers"] == item["covers"]
    assert replay["origin"] == item["origin"]


def test_small_operators():
    assert T.crown(2) == fc.CIRCLE_4
    assert R.euler_characteristic(T.crown(5)) == 0
    assert R.euler_characteristic(T.sphere(2)) == 2
    join = T.ordinal_sum(T.crown(2), (1, 2))          # S¹ * S⁰ = S²
    assert R.euler_characteristic(join) == 2
    assert R.is_poset(T.dual(T.crown(3)))


def test_describe_and_classes():
    row = "00000001000001000000100100100101"
    assert "aspherical" in T.row_classes(row)
    assert "nonabelian" in T.describe_row(row)


# ---------------------------------------------------------------- small cancellation

def test_small_cancellation_on_known_presentations():
    assert R.small_cancellation(4, [w("abABcdCD")]) == "C′(1/6)"        # genus two
    assert R.small_cancellation(6, [w("abABcdCDefEF")]) == "C′(1/6)"
    assert R.small_cancellation(2, [w("abAB")]) in ("C(4)-T(4)", "C′(1/4)-T(4)")   # torus
    assert R.small_cancellation(1, [w("aa")]) is None                   # RP²: a proper power
    assert R.small_cancellation(2, [w("aa"), w("bb"), w("ababab")]) is None        # S₃
    assert R.small_cancellation(2, [w("abAB"), w("baBA")]) is None      # a repeated relator
    assert R.small_cancellation(2, []) is None
    # The torus is not T(6); the genus-two relator is C(8).
    S = R.symmetrise([w("abAB")])
    assert R.condition_t(S, 4) and not R.condition_t(S, 6)
    assert R.min_pieces(R.symmetrise([w("abABcdCD")])) == 8


def test_small_cancellation_facts():
    facts = {c: v for c, v, _ in R.sc_group_facts(4, [w("abABcdCD")])}
    assert facts == {"torsion-free-fundamental-group": True, "simply-connected": False,
                     "finite-fundamental-group": False, "abelian-fundamental-group": False}
    facts = {c: v for c, v, _ in R.sc_group_facts(2, [w("abAB")])}
    assert "abelian-fundamental-group" not in facts                       # ℤ² is abelian
    facts = {c: v for c, v, _ in R.sc_group_facts(2, [w("abAb")])}      # Klein bottle: H₁ = ℤ ⊕ ℤ/2
    assert facts["abelian-fundamental-group"] is False


def test_small_cancellation_agrees_with_the_group_automations():
    """On random short presentations satisfying a condition, no other check contradicts it."""
    rng = random.Random(11)
    fired = 0
    for _ in range(400):
        g = rng.choice([2, 3])
        rels = [tuple(2 * (abs(x) - 1) + (x < 0) for x in T.random_word(rng, g, rng.randint(3, 10)))
                for _ in range(rng.choice([1, 2, 3]))]
        tz = R.tietze_simplify(g, rels)
        if R.small_cancellation(tz.gens, tz.rels) is None:
            continue
        fired += 1
        f = R.analyse_group(tz.gens, tz.rels, seconds=2)
        assert not (f.finite and f.trivial is False), rels
        for c, v, _ in R.sc_group_facts(tz.gens, tz.rels, f.trivial):
            other = {"torsion-free-fundamental-group": f.torsion_free, "simply-connected": f.trivial,
                     "finite-fundamental-group": f.finite, "abelian-fundamental-group": f.abelian}[c]
            assert other is None or other == v, (rels, c)
    assert fired > 20


@needs_allowed
def test_small_cancellation_step_on_spaces():
    # A two-relator presentation whose edge-path presentation simplifies to a C(6) one:
    # Lyndon's rule does not apply, small cancellation does (found by search, seed 5).
    rels = [[3, 3, -2, -2, -1, -2, -2, -2, -3, -2, -3, 2], [1, 3, -2, -3, 2, -3, -2, -2, 1, 2, -1, -2]]
    down = fc.presentation_complex(3, rels)
    ev = R.Evaluator(ALLOWED, {}, R.CoreIndex(), R.Settings(sat_short=2, sat_long=2))
    pr = ev.profile(down)
    ev.profile_homology(pr)
    ev.profile_pi1(pr)
    pr.facts.pop(R.ASPH, None)
    pr.done.discard("small-cancellation")
    ev.profile_small_cancellation(pr)
    assert pr.facts[R.ASPH][0] is True
    assert "small-cancellation" in pr.facts[R.ASPH][1]
    assert pr.facts["torsion-free-fundamental-group"][0] is True
    assert pr.facts["abelian-fundamental-group"][0] is False       # χ = 1 - 3 + 2 = 0: by other checks
    # The projective plane: never aspherical by this rule.
    ev2 = R.Evaluator(ALLOWED, {}, R.CoreIndex(), R.Settings())
    pr2 = ev2.profile(fc.build({"op": "presentation", "name": "z2"}))
    ev2.profile_homology(pr2)
    ev2.profile_small_cancellation(pr2)
    assert pr2.facts.get(R.ASPH, (False,))[0] is False


@needs_allowed
def test_sampler_records_only_smaller_realisations():
    s = T.Sampler(ALLOWED, full_fraction=0.0)
    mix = {k: (1.0 if k == "presentation" else 0.0) for k in T.GENERATORS}
    for i in range(3):
        res = s.run_sample(i, 12345, mix, 10, 200)
        for rec in res["hits"]:
            assert rec["old_n"] is None or rec["n"] <= rec["old_n"]
            assert R.is_poset(R.from_covers(rec["n"], rec["covers"]))
        assert all(c["status"] in ("pruned", "realises", "pending", "timeout", "contradiction")
                   for c in res["cands"])
    assert upper_sets  # imported for parity with the reducer's tests
