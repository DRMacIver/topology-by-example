"""The Rust prover of π-Base's theorems (``_query.PiProver``, behind ``PiBase.deduce`` and
``PiBase.refute``) against its Python reference implementation (``pibase.Prover``): the same
values and derivations, in the same order, and the same contradictions."""

from __future__ import annotations

import pickle
import random
from pathlib import Path

import pytest

from topology_by_example import pibase as pibase_mod
from topology_by_example.pibase import And, Atom, Or, PiBase, PiTheorem, Prover, _NativeProver, load_pibase
from topology_by_example import SOURCES_DIR

pytestmark = pytest.mark.skipif(not pibase_mod.NATIVE_PROVER, reason="the Rust extension is not built")


def _same(native, reference) -> None:
    assert native.values == reference.values
    assert list(native.values) == list(reference.values)
    assert native.derivations == reference.derivations
    assert list(native.derivations) == list(reference.derivations)
    assert native.contradiction == reference.contradiction


def _formula(rng: random.Random, props: list[str], depth: int):
    if depth == 0 or rng.random() < 0.5:
        return Atom(rng.choice(props), rng.random() < 0.5)
    subs = tuple(_formula(rng, props, depth - 1) for _ in range(rng.randint(1, 3)))
    return And(subs) if rng.random() < 0.5 else Or(subs)


def test_random_theories_agree():
    rng = random.Random(20261220)
    contradictions = derived = 0
    for _ in range(400):
        props = [f"P{i}" for i in range(rng.randint(2, 9))]
        theorems = [PiTheorem(f"T{i}", _formula(rng, props, 2), _formula(rng, props, 2), (), "")
                    for i in range(rng.randint(1, 12))]
        native = _NativeProver(theorems)
        for _ in range(8):
            # (a given property may be one no theorem mentions)
            given = {p: rng.random() < 0.5
                     for p in rng.sample([*props, "Q"], rng.randint(0, len(props)))}
            reference = Prover(theorems, given).run()
            _same(native.run(given), reference)
            contradictions += reference.contradiction is not None
            derived += len(reference.values) - len(given)
    assert contradictions > 50 and derived > 500  # (both outcomes are exercised)


def test_a_snapshot_deduces_and_refutes_as_the_reference(monkeypatch):
    theorems = {
        "T1": PiTheorem("T1", Atom("P1", True), Atom("P2", True), (), ""),
        "T2": PiTheorem("T2", And((Atom("P2", True), Atom("P3", True))), Or((Atom("P4", True), Atom("P5", False))), (), ""),
    }

    def results() -> tuple:
        pb = PiBase(Path("."), theorems=theorems)
        return pb.refute({"P1": True, "P3": True, "P4": False, "P5": True}), pb.refute({"P1": True}), pb._deduce({"P4": False, "P5": True, "P2": True})

    native = results()
    monkeypatch.setattr(pibase_mod, "NATIVE_PROVER", False)
    reference = results()
    assert native[0] == reference[0] and native[0] is not None
    assert native[1] is None and reference[1] is None
    _same(native[2], reference[2])


def test_theorems_with_one_id_go_to_the_reference():
    theorems = [PiTheorem("T", Atom("P1", True), Atom("P2", True), (), ""),
                PiTheorem("T", Atom("P2", True), Atom("P3", True), (), "")]
    assert _NativeProver(theorems).kernel is None


def test_the_prover_is_pickled_by_its_theorems():
    theorems = [PiTheorem("T", Atom("P1", True), Atom("P2", True), (), "")]
    copy = pickle.loads(pickle.dumps(_NativeProver(theorems)))
    _same(copy.run({"P1": True}), Prover(theorems, {"P1": True}).run())


@pytest.mark.integration
def test_the_real_snapshot_agrees():
    pb = load_pibase(SOURCES_DIR / "pi-base")
    theorems, by_property = pb._get_prover_index()
    rng = random.Random(7)
    spaces = sorted(pb.spaces)
    for space in rng.sample(spaces, min(40, len(spaces))):
        _same(pb.deduce(space), Prover(theorems, pb.asserted(space), by_property=by_property).run())
    # ... and from values that contradict the theorems
    properties = sorted(pb.properties)
    refuted = 0
    for _ in range(60):
        given = {p: rng.random() < 0.5 for p in rng.sample(properties, 6)}
        reference = Prover(theorems, given, by_property=by_property).run()
        _same(pb._deduce(given), reference)
        refuted += reference.contradiction is not None
    assert refuted
