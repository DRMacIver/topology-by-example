"""Tests of the homology certificate generator `tools/finite_t0_homology_certificates.py`."""

from __future__ import annotations

import importlib

import pytest


@pytest.fixture(scope="module")
def tools(pytestconfig, monkeypatch_module):
    monkeypatch_module.syspath_prepend(str(pytestconfig.rootpath / "tools"))
    return (importlib.import_module("finite_t0_homology_certificates"),
            importlib.import_module("finite_poset_constructions"))


@pytest.fixture(scope="module")
def monkeypatch_module():
    with pytest.MonkeyPatch.context() as mp:
        yield mp


CIRCLE = (1, 2, 7, 11)  # the four-point circle
POINT = (1,)
TWO_POINTS = (1, 2)


def test_all_tuples_order(tools):
    H, _ = tools
    # The order of the Lean `allTuples`: point i extends the tuples found so far.
    assert H.all_tuples(CIRCLE) == [(), (0,), (1,), (2,), (2, 0), (2, 1), (3,), (3, 0), (3, 1)]


def test_faces_signs(tools):
    H, _ = tools
    # Removing the label at position i from the bottom carries the sign (-1)^i.
    assert sorted(H.faces((3, 1, 0))) == sorted([((3, 1), 1), ((3, 0), -1), ((1, 0), 1)])


@pytest.mark.parametrize("down, betti, torsion", [
    (POINT, [0], [[]]),
    (TWO_POINTS, [1], [[]]),
    (CIRCLE, [0, 1], [[], []]),
])
def test_small_homology(tools, down, betti, torsion):
    H, _ = tools
    cert = H.Certificates(down)
    cert.verify()
    assert cert.betti_torsion() == (betti, torsion)


def test_circle(tools):
    H, _ = tools
    cert = H.Certificates(CIRCLE)
    assert not cert.acyclic() and not cert.acyclic(rational=True)
    assert not cert.exact(2) and cert.torsion_free(2)
    assert cert.nonzero_class(2) is not None


def test_projective_plane(tools):
    H, C = tools
    down = C.face_poset(C.PROJECTIVE_PLANE)
    assert len(down) == 31
    cert = H.Certificates(down)
    cert.verify()
    assert cert.acyclic(rational=True) and not cert.acyclic()
    assert not cert.torsion_free(2)
    assert cert.betti_torsion() == ([0, 0, 0], [[], [2], []])
    assert cert.torsion_class(2) is not None


@pytest.mark.parametrize("threshold", [0, 500, 10 ** 9])
def test_thresholds_agree(tools, threshold):
    H, C = tools
    down = C.face_poset(C.PROJECTIVE_PLANE)
    cert = H.Certificates(down, threshold)
    cert.verify()
    assert cert.betti_torsion() == ([0, 0, 0], [[], [2], []])


def test_encoding_round_trip(tools):
    H, _ = tools
    fields = [0, 1, 65535, 7, 3]
    words = H.limbs(fields)
    decoded = [(w >> (16 * i)) & 0xFFFF for w in words for i in range(H.FIELDS_PER_LIMB)]
    assert decoded[:len(fields)] == fields and not any(decoded[len(fields):])
    assert [H.zigzag(v) for v in (0, -1, 1, -2, 2)] == [0, 1, 2, 3, 4]


def test_lean_certificate_text(tools):
    H, _ = tools
    text = H.lean_certificate("Circle", CIRCLE, "The four-point circle.")
    assert "def cert : Cert := certOf code hData blockData" in text
    assert all(len(line) <= 100 for line in text.splitlines())


@pytest.mark.parametrize("name, values", [
    ("point", (True, True, True, True)),
    ("two points", (False, False, True, True)),
    ("circle", (False, False, True, False)),
    ("projective plane", (False, True, False, False)),
])
def test_fast_certificate_replay(tools, name, values):
    H, C = tools
    down = {"point": POINT, "two points": TWO_POINTS, "circle": CIRCLE,
            "projective plane": C.face_poset(C.PROJECTIVE_PLANE)}[name]
    fc = H.FastCertificate(down)
    fc.replay()
    hv = fc.homology()
    assert (hv["acyclic"], hv["rationally_acyclic"], hv["torsion_free"],
            hv["trivial_h1"]) == values


def test_fast_replay_catches_corruption(tools):
    H, _ = tools
    fc = H.FastCertificate(CIRCLE)
    fc.levels[1]["hent"] ^= 1 << 16  # change a coefficient of the homotopy
    with pytest.raises(AssertionError):
        fc.replay()


def test_lean_nat_limbs(tools):
    H, _ = tools
    x = (5 << 600) | 3
    text = H.lean_nat(x)
    limbs = [int(w.strip().rstrip(",]"), 16) for w in text.splitlines()[1:]]
    assert text.startswith("ofLimbs [")
    assert sum(limb << (256 * k) for k, limb in enumerate(limbs)) == x


def test_fast_module_text(tools):
    H, C = tools
    text, _ = H.fast_module("ProjectivePlane", C.face_poset(C.PROJECTIVE_PLANE),
                             "Fast homology certificate: the projective plane",
                             "the face poset of the six-vertex projective plane", chunk=40)
    assert "theorem agrees : (⟨false, true, false, false⟩ : HomologyValues).Agrees" in text
    assert "FCert.rowsOK_join" in text  # rows split into chunks
    assert all(len(line) <= 100 for line in text.splitlines())
