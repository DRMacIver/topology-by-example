"""Homology certificates for finite T₀ spaces, checked in Lean by `decide +kernel`.

A finite T₀ space is given by its poset code (`Slices/FiniteT0/Code.lean`): down masks labelled
along a linear extension. Its homology is that of the order complex, whose `L`-point chains span
level `L` of the augmented chain complex `C` (the empty chain spans level `0`; level `L` is
degree `L - 1` of reduced homology). Chains are written as tuples of labels from the top down.

The script reduces `C` over ℤ by algebraic Morse theory: it eliminates pairs with a unit
incidence while the fill-in of the homotopy stays below a threshold, then diagonalises what is
left by unimodular basis changes (which leave the homotopy alone). The result is a homotopy `h`
and a reduced complex `D` with a diagonal differential, given by *blocks*: free cells, and pairs
`∂ b = v a` (`v ≠ 0`). Each cell `c` comes with a cycle `z_c = ι c` and a cochain `φ_c = π_c`.
The Lean checks (`lean/TopologyByExample/Wip/FiniteT0FullHomologyCertBasic.lean`, meaning in
`...CertHodge.lean`, consequences in `...CertClass.lean`) are:

* at every level `L` and every `L`-point chain `σ`:  `σ = ∂ h σ + h ∂ σ + Σ_c φ_c(σ) z_c`, the sum
  over the cells at level `L`;
* for a free cell: `∂ z = 0`, `φ ∘ ∂ = 0`, `φ(z) = 1`;
* for a pair `∂ b = v a`: `∂ z_a = 0`, `∂ z_b = v z_a`, `φ_a ∘ ∂ = v φ_b`, `φ_b ∘ ∂ = 0`,
  `φ_a(z_a) = 1`.

Then level `L` is exact over ℤ when it has no free cell and every pair there has `v = ±1`; over ℚ
when it has no free cell; its homology is torsion-free when every pair there has `v = ±1`. A free
cell gives a cycle that is not a boundary; a pair with `|v| ≥ 2` a cycle that is not a boundary
while `v` times it is.

Certificate data are streams of 16-bit fields packed into limbs of 19 fields, the encoding the
Lean decoder (`certOf`) reads; the soundness theorems hold for any decoded data, so the encoding
needs no proof. With `--manifest` it measures (and with `--verify` replays in Python) every beat
core of the components of the witnesses in `work/finite-poset-study/full32-witnesses-final.json`;
`--examples` writes the Lean data of the worked examples.

The fast format (`...CertFast.lean`, soundness in `...CertFastSound.lean`, homology values in
`...CertValues.lean`) refers to chains by index and packs every table into a few natural numbers;
the identity at a chain is checked through one packed integer (`FastCertificate`, replayed in
Python by `FastCertificate.replay`). `--fast-dir DIR` writes one Lean module per core of the
witnesses (`fast_module`), and with `--fast-report FILE` compiles each with `lake env lean` and
records the outcome, wall time and peak memory.
"""

from __future__ import annotations

import argparse
from collections import defaultdict
import json
from pathlib import Path
import sys
import time

Order = tuple[int, ...]

FIELD_BITS = 16
FIELDS_PER_LIMB = 19


# ---------------------------------------------------------------- chains


def bits(mask: int):
    while mask:
        low = mask & -mask
        yield low.bit_length() - 1
        mask ^= low


def all_tuples(down: Order) -> list[tuple[int, ...]]:
    """Every chain as a tuple of labels from the top down, in the order of the Lean `allTuples`.

    Points are processed in label order; point `i` extends every chain found so far that is
    empty or whose top lies below `i`, and the extensions are appended.
    """
    chains: list[tuple[int, ...]] = [()]
    for i, row in enumerate(down):
        chains = chains + [(i,) + t for t in chains if not t or (row >> t[0]) & 1]
    return chains


def mask(t) -> int:
    m = 0
    for p in t:
        m |= 1 << p
    return m


def faces(t: tuple[int, ...]) -> list[tuple[tuple[int, ...], int]]:
    """The faces of a top-down tuple with the signs of the Lean `faces`: removing the vertex of
    rank `j` (counting from the bottom) has sign `(-1) ^ j`."""
    k = len(t)
    return [(t[:i] + t[i + 1:], -1 if (k - 1 - i) % 2 else 1) for i in range(k)]


# ---------------------------------------------------------------- reduction


def _add(d: dict, key, value) -> None:
    v = d.get(key, 0) + value
    if v:
        d[key] = v
    else:
        d.pop(key, None)


class Reduction:
    """Algebraic Morse reduction of the augmented order complex over ℤ.

    Cells are top-down tuples. `bd` is the differential of the reduced complex `D` in its current
    basis, `pi[u]` the coordinates of `π u`, `iota[x]` the chain `ι x` and `h[u]` the homotopy.
    """

    def __init__(self, down: Order):
        self.down = down
        self.cells = all_tuples(down)
        self.level = {t: len(t) for t in self.cells}
        self.bd = {t: dict(faces(t)) for t in self.cells}
        self.co: dict = defaultdict(dict)
        for t, f in self.bd.items():
            for a, s in f.items():
                self.co[a][t] = s
        self.alive = set(self.cells)
        self.pi = {t: {t: 1} for t in self.cells}
        self.picol = {t: {t} for t in self.cells}
        self.iota = {t: {t: 1} for t in self.cells}
        self.h: dict = defaultdict(dict)

    # Each operation keeps `id - ι π = ∂ h + h ∂`, `π ι = id` and the chain-map properties.

    def _set_bd(self, x, f, value) -> None:
        _add(self.bd[x], f, value)
        if f in self.bd[x]:
            self.co[f][x] = self.bd[x][f]
        else:
            self.co[f].pop(x, None)

    def _set_pi(self, u, f, value) -> None:
        _add(self.pi[u], f, value)
        if f in self.pi[u]:
            self.picol[f].add(u)
        else:
            self.picol[f].discard(u)

    def eliminate(self, a, b) -> None:
        """Remove the pair `a ∈ D_n`, `b ∈ D_{n+1}` with `⟨∂ b, a⟩ = ±1`."""
        e = self.bd[b][a]
        assert e in (1, -1)
        db, ib = dict(self.bd[b]), dict(self.iota[b])
        for x in list(self.co[a]):
            if x == b:
                continue
            c = self.bd[x][a]
            for f, v in db.items():
                self._set_bd(x, f, -c * e * v)
            for f, v in ib.items():
                _add(self.iota[x], f, -c * e * v)
        for y in list(self.co[b]):
            self.bd[y].pop(b, None)
        for u in list(self.picol[a]):
            c = self.pi[u][a]
            for f, v in db.items():
                self._set_pi(u, f, -c * e * v)
            for f, v in ib.items():
                _add(self.h[u], f, c * e * v)
        for u in list(self.picol[b]):
            self.pi[u].pop(b, None)
        for cell in (a, b):
            for f in self.bd[cell]:
                self.co[f].pop(cell, None)
            self.bd[cell] = {}
            self.co[cell] = {}
            self.picol[cell] = set()
            del self.iota[cell]
            self.alive.discard(cell)

    def column_op(self, x, b, q) -> None:
        """Replace the basis cell `x` by `x - q b` (both in `D_{n+1}`)."""
        for f, v in list(self.bd[b].items()):
            self._set_bd(x, f, -q * v)
        for y in list(self.co[x]):
            self._set_bd(y, b, q * self.bd[y][x])
        for f, v in list(self.iota[b].items()):
            _add(self.iota[x], f, -q * v)
        for u in list(self.picol[x]):
            self._set_pi(u, b, q * self.pi[u][x])

    def row_op(self, a, c, q) -> None:
        """Replace the basis cell `a` by `a + q c` (both in `D_n`): coordinates on `c` drop by
        `q` times those on `a`."""
        for x in list(self.co[a]):
            self._set_bd(x, c, -q * self.bd[x][a])
        for f, v in list(self.bd[c].items()):
            self._set_bd(a, f, q * v)
        for f, v in list(self.iota[c].items()):
            _add(self.iota[a], f, q * v)
        for u in list(self.picol[a]):
            self._set_pi(u, c, -q * self.pi[u][a])

    def _unit_pair(self, threshold):
        """A pair with a unit incidence whose elimination adds at most `threshold` entries to
        `h`, preferring cells with few `π`-preimages and few cofaces."""
        for a in sorted(self.alive, key=lambda a: (len(self.picol[a]), len(self.co[a]), a)):
            for b, v in sorted(self.co[a].items()):
                if v in (1, -1) and len(self.picol[a]) * len(self.iota[b]) <= threshold:
                    return a, b
        return None

    def _smith_step(self) -> bool:
        """One Euclidean basis change on a nonzero entry of least absolute value whose row or
        column has another entry; return whether anything changed."""
        entries = sorted((abs(v), a, b) for a in self.alive for b, v in self.co[a].items())
        for _, a, b in entries:
            v = self.bd[b][a]
            for x, w in sorted(self.co[a].items()):
                if x != b:
                    self.column_op(x, b, w // v)
                    return True
            for c, w in sorted(self.bd[b].items()):
                if c != a:
                    self.row_op(a, c, w // v)
                    return True
        return False

    def run(self, threshold: int = 500) -> "Reduction":
        """Eliminate cheap unit pairs, then diagonalise what is left by basis changes."""
        while True:
            pair = self._unit_pair(threshold)
            if pair:
                self.eliminate(*pair)
            elif not self._smith_step():
                return self

    # ------------------------------------------------------------ reading off

    def pairs(self) -> list[tuple[tuple, tuple, int]]:
        """The entries `∂ b = v a` of the diagonal differential of the reduced complex."""
        out = []
        for b in sorted(self.alive):
            for a, v in self.bd[b].items():
                assert len(self.bd[b]) == 1 and len(self.co[a]) == 1
                out.append((a, b, v))
        return out

    def phi(self, cell) -> dict:
        return {u: self.pi[u][cell] for u in self.picol[cell]}


# ---------------------------------------------------------------- certificates


def level_tuples(down: Order, level: int) -> list[tuple]:
    return [t for t in all_tuples(down) if len(t) == level]


def boundary_of(z: dict) -> dict:
    acc: dict = {}
    for r, a in z.items():
        for f, sg in faces(r):
            _add(acc, f, a * sg)
    return acc


class Certificates:
    """The data of the Lean checks for one poset: the homotopy `h`, and the cells of the reduced
    complex with their cycles `z = ι c` and cochains `φ = π_c`, paired by the diagonal entries
    `∂ b = v a` of its differential; the other cells are free."""

    def __init__(self, down: Order, threshold: int = 500):
        self.down = down
        t = time.time()
        red = Reduction(down).run(threshold)
        self.seconds = time.time() - t
        self.top = max(len(c) for c in red.cells)
        self.h = {u: dict(v) for u, v in red.h.items() if v}
        self.cells = sorted(red.alive, key=lambda c: (len(c), c))
        index = {c: i for i, c in enumerate(self.cells)}
        self.z = [dict(red.iota[c]) for c in self.cells]
        self.phi = [red.phi(c) for c in self.cells]
        self.pairs = [(index[a], index[b], v) for a, b, v in red.pairs()]
        paired = {i for p in self.pairs for i in p[:2]}
        self.free = [i for i in range(len(self.cells)) if i not in paired]

    def level(self, i: int) -> int:
        return len(self.cells[i])

    # homology, by level (a level-L cell lives in homological degree L - 1 of reduced homology)
    def exact(self, level: int, rational: bool = False) -> bool:
        """`H̃_{level-1}` vanishes (over ℚ when `rational`)."""
        if any(self.level(i) == level for i in self.free):
            return False
        return rational or all(abs(v) == 1 for a, _, v in self.pairs if self.level(a) == level)

    def torsion_free(self, level: int) -> bool:
        return all(abs(v) == 1 for a, _, v in self.pairs if self.level(a) == level)

    def acyclic(self, rational: bool = False) -> bool:
        return all(self.exact(L, rational) for L in range(self.top + 1))

    def betti_torsion(self) -> tuple[list[int], list[list[int]]]:
        betti = [0] * self.top
        tors: list[list[int]] = [[] for _ in range(self.top)]
        for i in self.free:
            betti[self.level(i) - 1] += 1
        for a, _, v in self.pairs:
            if abs(v) > 1:
                tors[self.level(a) - 1].append(abs(v))
        return betti, tors

    def nonzero_class(self, level: int, rational: bool = False):
        """The index of a cell whose cycle is not a boundary (over ℚ when `rational`), and the
        modulus of its cochain (`0`: exact), or `None`."""
        for i in self.free:
            if self.level(i) == level:
                return i, 0
        if not rational:
            for a, _, v in self.pairs:
                if self.level(a) == level and abs(v) > 1:
                    return a, abs(v)
        return None

    def torsion_class(self, level: int):
        """The index of a pair `(a, b, v)` with `|v| > 1` at `level`, or `None`."""
        for k, (a, _, v) in enumerate(self.pairs):
            if self.level(a) == level and abs(v) > 1:
                return k
        return None

    # replay of the Lean checks
    def check_identity(self, level: int) -> bool:
        cls = [i for i in range(len(self.cells)) if self.level(i) == level]
        for s in level_tuples(self.down, level):
            acc: dict = {}
            _add(acc, s, 1)
            for r, a in self.h.get(s, {}).items():
                for f, sg in faces(r):
                    _add(acc, f, -a * sg)
            for f, sg in faces(s):
                for r, a in self.h.get(f, {}).items():
                    _add(acc, r, -a * sg)
            for i in cls:
                v = self.phi[i].get(s, 0)
                for r, a in self.z[i].items():
                    _add(acc, r, -v * a)
            if acc:
                return False
        return True

    def check_cells(self) -> bool:
        up = {a: (b, v) for a, b, v in self.pairs}
        down = {b: (a, v) for a, b, v in self.pairs}
        for i in range(len(self.cells)):
            L = self.level(i)
            target = {} if i not in down else {r: down[i][1] * x
                                              for r, x in self.z[down[i][0]].items()}
            if boundary_of(self.z[i]) != target:
                return False
            for s in level_tuples(self.down, L + 1):
                lhs = sum(sg * self.phi[i].get(f, 0) for f, sg in faces(s))
                rhs = up[i][1] * self.phi[up[i][0]].get(s, 0) if i in up else 0
                if lhs != rhs:
                    return False
            if sum(self.phi[i].get(r, 0) * a for r, a in self.z[i].items()) != 1:
                return False
        return True

    def verify(self) -> None:
        for level in range(self.top + 1):
            assert self.check_identity(level), level
        assert self.check_cells()

    def sizes(self) -> dict:
        return {"h": sum(len(v) for v in self.h.values()), "cells": len(self.cells),
                "z": sum(len(z) for z in self.z), "phi": sum(len(p) for p in self.phi)}


# ---------------------------------------------------------------- encoding


def zigzag(v: int) -> int:
    return 2 * v if v >= 0 else -2 * v - 1


def sum_fields(entries: dict) -> list[int]:
    """A formal sum of tuples: its length, then each tuple's labels and zigzag coefficient."""
    out = [len(entries)]
    for t, a in sorted(entries.items()):
        out += list(t) + [zigzag(a)]
    return out


def h_fields(cert: Certificates, level: int) -> list[int]:
    """The values of `h` on the chains with `level` points, in the order of `levelTuples`."""
    out: list[int] = []
    for s in level_tuples(cert.down, level):
        out += sum_fields(cert.h.get(s, {}))
    return out


def block_fields(cert: Certificates) -> list[int]:
    """The blocks of the reduced complex, in the format of the Lean `blocksOf`: their number,
    then per block its kind (`0` free, `1` pair `∂ b = v a`), the level of its first cell, for a
    pair the zigzag of `v`, then each cell's cycle and cochain."""
    out = [len(cert.free) + len(cert.pairs)]
    for i in cert.free:
        out += [0, cert.level(i)] + sum_fields(cert.z[i]) + sum_fields(cert.phi[i])
    for a, b, v in cert.pairs:
        out += [1, cert.level(a), zigzag(v)]
        for i in (a, b):
            out += sum_fields(cert.z[i]) + sum_fields(cert.phi[i])
    return out


def limbs(fields: list[int]) -> list[int]:
    for f in fields:
        assert 0 <= f < 1 << FIELD_BITS, f
    out = []
    for i in range(0, len(fields), FIELDS_PER_LIMB):
        limb = 0
        for j, f in enumerate(fields[i:i + FIELDS_PER_LIMB]):
            limb |= f << (FIELD_BITS * j)
        out.append(limb)
    return out


def lean_list(values: list[int], indent: str = "  ") -> str:
    if not values:
        return "[]"
    return "[\n" + ",\n".join(f"{indent}{x}" for x in values) + "]"


def lean_certificate(name: str, down: Order, doc: str, threshold: int = 500) -> str:
    """Lean definitions of the code and the certificate data of a poset, in the namespace
    `name`."""
    cert = Certificates(down, threshold)
    assert len(down) < 1 << FIELD_BITS
    cert.verify()
    out = [f"namespace {name}\n", f"/-- {doc} -/",
           f"def code : Code := ⟨{lean_list(list(down))}, by decide +kernel⟩\n"]
    for L in range(cert.top + 1):
        out.append(f"/-- The homotopy on the chains with {L} point{'' if L == 1 else 's'}. -/")
        out.append(f"def h{L} : List ℕ := {lean_list(limbs(h_fields(cert, L)))}\n")
    cases = "\n".join(f"  | {L} => h{L}" for L in range(cert.top + 1))
    out.append("/-- The homotopy data by level. -/")
    out.append(f"def hData : ℕ → List ℕ\n{cases}\n  | _ => []\n")
    out.append("/-- The blocks of the reduced complex. -/")
    out.append(f"def blockData : List ℕ := {lean_list(limbs(block_fields(cert)))}\n")
    out.append("/-- The certificate. -/")
    out.append("def cert : Cert := certOf code hData blockData\n")
    out.append(f"/-- The chains have fewer than {cert.top + 1} points. -/")
    out.append(f"def top : ℕ := {cert.top + 1}\n")
    out.append(f"end {name}\n")
    return "\n".join(out)


# ---------------------------------------------------------------- fast format


def pack(values, width: int) -> int:
    """Pack nonnegative values into fields of `width` bits, the first one lowest."""
    x = 0
    for k, v in enumerate(values):
        assert 0 <= v < 1 << width, (v, width)
        x |= v << (width * k)
    return x


class FastCertificate:
    """The data of the fast format (`lean/TopologyByExample/Wip/FiniteT0FullHomologyCertFast.lean`):
    chains by index (their position in `levelTuples`), packed tables per level, and the cells of
    the reduced complex in the order free cells, first cells of the pairs at the level, second
    cells of the pairs of the level below."""

    def __init__(self, down: Order, threshold: int = 500):
        cert = Certificates(down, threshold)
        self.cert = cert
        n = len(down)
        tuples = all_tuples(down)
        top = cert.top + 1
        self.top = top
        levels = [[t for t in tuples if len(t) == L] for L in range(top)]
        index = [{t: i for i, t in enumerate(lv)} for lv in levels]
        self.levels: list[dict] = []

        def fcell(i: int, L: int) -> dict:
            z = sorted((index[L][r], a) for r, a in cert.z[i].items())
            phi = {index[L][r]: a for r, a in cert.phi[i].items() if a}
            supp = sum(1 << f for f in phi)
            vals = pack([zigzag(phi.get(f, 0)) for f in range(max(phi, default=-1) + 1)], 16)
            return {"z": z, "supp": supp, "vals": vals, "phi": phi}

        for L in range(top):
            frees = [fcell(i, L) for i in cert.free if cert.level(i) == L]
            pairs = [(v, fcell(a, L)) for a, b, v in cert.pairs if cert.level(a) == L]
            bcells = [fcell(b, L) for a, b, v in cert.pairs if cert.level(a) == L - 1]
            mt = pack([mask(t) for t in levels[L]], n) if n else 0
            ft = pack([index[L - 1][f] for t in levels[L] for f, _ in faces(t)], 16) if L else 0
            offs, ents, kh = [0], [], 0
            for t in levels[L]:
                row = sorted((index[L + 1][r], a) for r, a in cert.h.get(t, {}).items())
                ents += [j | (zigzag(a) << 16) for j, a in row]
                offs.append(len(ents))
                kh = max(kh, sum(abs(a) for _, a in row))
            cells = frees + [c for _, c in pairs] + bcells
            kphi = max((abs(a) for c in cells for a in c["phi"].values()), default=0)
            self.levels.append({"nl": len(levels[L]), "mt": mt, "ft": ft, "hoff": pack(offs, 32),
                                "hent": pack(ents, 32), "kh": kh, "kphi": kphi, "frees": frees,
                                "pairs": pairs, "bcells": bcells, "cells": cells})
        bound = 0
        for L, lv in enumerate(self.levels):
            kh_prev = self.levels[L - 1]["kh"] if L else 0
            zl1 = sum(abs(a) for c in lv["cells"] for _, a in c["z"])
            bound = max(bound, 1 + (L + 1) * lv["kh"] + L * kh_prev + lv["kphi"] * zl1)
            for c in lv["frees"] + [c for _, c in lv["pairs"]]:
                bound = max(bound, L * sum(abs(a) for _, a in c["z"]))
            if L + 1 < top:
                for (v, a), b in zip(lv["pairs"], self.levels[L + 1]["bcells"]):
                    bound = max(bound, (L + 1) * sum(abs(x) for _, x in b["z"])
                                + abs(v) * sum(abs(x) for _, x in a["z"]))
        self.W = bound.bit_length() + 1

    def replay(self) -> None:
        """Replay in Python the checks of `FCert.ok` on the packed data (tables of masks and
        faces against the chains, the identity and its bound at every chain, the cochain and
        cycle relations), raising `AssertionError` at the first failure."""
        empty = {"nl": 0, "mt": 0, "ft": 0, "hoff": 0, "hent": 0, "kh": 0, "kphi": 0,
                 "frees": [], "pairs": [], "bcells": [], "cells": []}
        lvls = self.levels

        def lvl(L):
            return lvls[L] if 0 <= L < len(lvls) else empty

        def fld(w, x, k):
            return (x >> (w * k)) % (1 << w)

        def unzig(z):
            return z // 2 if z % 2 == 0 else -(z // 2) - 1

        def bd(lv, L, j):
            sign = 1 if (L - 1) % 2 == 0 else -1
            out = []
            for k in range(L):
                out.append((fld(16, lv["ft"], L * j + k), sign))
                sign = -sign
            return out

        def hrow(lv, i):
            a, b = fld(32, lv["hoff"], i), fld(32, lv["hoff"], i + 1)
            return [(e % 65536, unzig(e // 65536)) for e in
                    (fld(32, lv["hent"], k) for k in range(a, b))]

        def phi(C, f):
            return unzig(fld(16, C["vals"], f)) if C["supp"] >> f & 1 else 0

        def add(acc, j, v):
            acc[j] = acc.get(j, 0) + v

        n = len(self.cert.down)
        tuples = all_tuples(self.cert.down)
        for L, lv in enumerate(lvls):
            lvP, lvN = lvl(L - 1), lvl(L + 1)
            ts = [t for t in tuples if len(t) == L]
            assert len(ts) == lv["nl"]
            for i, t in enumerate(ts):
                assert mask(t) == fld(n, lv["mt"], i)
                assert i == 0 or fld(n, lv["mt"], i - 1) < fld(n, lv["mt"], i)
                got = sorted((fld(n, lvP["mt"], q), s) for q, s in bd(lv, L, i))
                assert got == sorted((mask(f), s) for f, s in faces(t)), (L, i)
            cells = lv["cells"]
            zl1 = sum(abs(a) for C in cells for _, a in C["z"])
            assert (1 + (L + 1) * lv["kh"] + L * lvP["kh"] + lv["kphi"] * zl1) < 1 << self.W
            for i in range(lv["nl"]):
                acc: dict = {}
                add(acc, i, 1)
                for j, a in hrow(lv, i):
                    assert j < lvN["nl"]
                    for q, s in bd(lvN, L + 1, j):
                        add(acc, q, -a * s)
                for f, s in bd(lv, L, i):
                    for j, a in hrow(lvP, f):
                        add(acc, j, -s * a)
                for C in cells:
                    assert abs(phi(C, i)) <= lv["kphi"]
                    for j, a in C["z"]:
                        add(acc, j, -phi(C, i) * a)
                assert not any(acc.values()), (L, i)
                assert sum(abs(a) for _, a in hrow(lv, i)) <= lv["kh"]
            for r in range(lvN["nl"]):
                fs = bd(lvN, L + 1, r)
                for C in lv["frees"] + lv["bcells"]:
                    assert sum(s * phi(C, q) for q, s in fs) == 0
                for (v, a), b in zip(lv["pairs"], lvN["bcells"]):
                    assert sum(s * phi(a, q) for q, s in fs) == v * phi(b, r)

            def boundary(z, lv_, L_):
                acc: dict = {}
                for j, a in z:
                    for q, s in bd(lv_, L_, j):
                        add(acc, q, a * s)
                return {k: v for k, v in acc.items() if v}

            for C in lv["frees"] + [c for _, c in lv["pairs"]]:
                assert not boundary(C["z"], lv, L)
                assert sum(a * phi(C, j) for j, a in C["z"]) == 1
            assert len(lv["pairs"]) == len(lvN["bcells"])
            for (v, a), b in zip(lv["pairs"], lvN["bcells"]):
                assert v != 0
                want = {j: v * x for j, x in a["z"] if v * x}
                assert boundary(b["z"], lvN, L + 1) == want
        assert not lvl(0)["bcells"]

    def homology(self) -> dict:
        cert = self.cert
        return {"acyclic": cert.acyclic(), "rationally_acyclic": cert.acyclic(rational=True),
                "torsion_free": all(cert.torsion_free(L) for L in range(cert.top + 1)),
                "trivial_h1": cert.exact(2)}


def lean_nat(x: int, indent: str = "    ") -> str:
    """A natural number literal; past 256 bits, `ofLimbs` of 256-bit limbs, one per line."""
    if x <= 9:
        return str(x)
    if x < 1 << 256:
        return hex(x)
    limbs = []
    while x:
        limbs.append(hex(x & ((1 << 256) - 1)))
        x >>= 256
    return "ofLimbs [\n" + ",\n".join(indent + "  " + limb for limb in limbs) + "]"


def wrap(items: list[str], indent: str, width: int = 88) -> str:
    """Comma-separated items, wrapped at `width` columns, continuation lines at `indent`."""
    lines, line = [], ""
    for k, item in enumerate(items):
        piece = item + ("," if k + 1 < len(items) else "")
        if line and len(indent) + len(line) + 1 + len(piece) > width:
            lines.append(line)
            line = piece
        else:
            line = f"{line} {piece}" if line else piece
    lines.append(line)
    return ("\n" + indent).join(lines)


def lean_fcell(c: dict, indent: str = "    ") -> str:
    z = wrap([f"({j}, {a})" for j, a in c["z"]], indent + "  ")
    return (f"⟨[{z}],\n{indent} {lean_nat(c['supp'], indent + ' ')},\n"
            f"{indent} {lean_nat(c['vals'], indent + ' ')}⟩")


def lean_fast_certificate(name: str, down: Order, doc: str, threshold: int = 500,
                          chunk: int = 400) -> tuple[str, FastCertificate]:
    """Lean definitions of the code and the fast certificate of a poset, in the namespace `name`,
    with the kernel checks split into declarations of at most `chunk` rows, the proof that they
    pass (`ok`) and the homology values of the space (`agrees`)."""
    fc = FastCertificate(down, threshold)
    out = [f"namespace {name}\n", f"/-- {doc} -/",
           f"def code : Code := ⟨{lean_list(list(down))}, by decide +kernel⟩\n"]
    for L, lv in enumerate(fc.levels):
        out.append(f"/-- Level {L}: the chains with {L} point{'' if L == 1 else 's'}. -/")
        out.append(f"def lv{L} : FLevel where")
        for key in ("nl", "mt", "ft", "hoff", "hent", "kh"):
            out.append(f"  {key} := {lean_nat(lv[key], '  ')}")
        out.append(f"  kφ := {lv['kphi']}")
        for key, cells in (("frees", [lean_fcell(c) for c in lv["frees"]]),
                           ("pairs", [f"({v}, {lean_fcell(c, '     ')})" for v, c in lv["pairs"]]),
                           ("bcells", [lean_fcell(c) for c in lv["bcells"]])):
            out.append(f"  {key} := [" + "".join("\n    " + c + ("," if k + 1 < len(cells) else "")
                                               for k, c in enumerate(cells)) + "]")
        out[-1] += "\n"
    top = fc.top
    out.append("/-- The certificate. -/")
    out.append(f"def cert : FCert := ⟨{fc.W}, [{', '.join(f'lv{L}' for L in range(top))}]⟩\n")
    out.append("theorem top_ok : topOK code (llen cert.levels) = true := by decide +kernel\n")
    out.append("theorem valid_ok : lall (validT code) (allTuples code) = true := by "
               "decide +kernel\n")
    out.append("theorem bcells_ok : Nat.beq (llen (cert.lvl 0).bcells) 0 = true := by "
               "decide +kernel\n")
    for L in range(top):
        out.append(f"theorem tuples_ok_{L} : tuplesOK code (cert.lvl ({L} - 1)) (cert.lvl {L}) "
                   f"{L} = "
                   "true := by\n  decide +kernel\n")
    prev = "allBelow_zero"
    for L in range(top):
        out.append(f"theorem tuples_upto_{L + 1} : allBelow {L + 1} (fun L ↦ tuplesOK code "
                   "(cert.lvl (L - 1)) (cert.lvl L) L) =\n    true :=\n"
                   f"  allBelow_succ tuples_ok_{L} {prev}\n")
        prev = f"tuples_upto_{L + 1}"
    out.append("theorem global_ok : cert.globalOK code = true :=\n  Bool.and_intro "
               f"(Bool.and_intro (Bool.and_intro top_ok valid_ok) bcells_ok) {prev}\n")
    for L, lv in enumerate(fc.levels):
        out.append(f"theorem level_ok_{L} : cert.levelOK {L} = true := by decide +kernel\n")
        starts = list(range(0, lv["nl"], chunk)) or [0]
        for k, s0 in enumerate(starts):
            m = min(chunk, lv["nl"] - s0)
            out.append(f"theorem rows_ok_{L}_{k} : cert.rowsOK {L} {s0} {m} = true := "
                       "by decide +kernel\n")
        prev = f"rows_ok_{L}_0"
        for k in range(1, len(starts)):
            end = min(starts[k] + chunk, lv["nl"])
            out.append(f"theorem rows_ok_{L}_upto_{k} : cert.rowsOK {L} 0 {end} = true :=\n"
                       f"  FCert.rowsOK_join {prev} rows_ok_{L}_{k} rfl rfl\n")
            prev = f"rows_ok_{L}_upto_{k}"
        out.append(f"theorem rows_ok_{L} : cert.rowsOK {L} 0 {lv['nl']} = true :=\n  {prev}\n")
    prev = "allBelow_zero"
    for L in range(top):
        out.append(f"theorem levels_upto_{L + 1} : allBelow {L + 1} (fun L ↦ cert.levelOK L && "
                   "cert.rowsOK L 0 (cert.lvl L).nl) =\n    true :=\n"
                   f"  allBelow_succ (Bool.and_intro level_ok_{L} rows_ok_{L}) {prev}\n")
        prev = f"levels_upto_{L + 1}"
    out.append("/-- All the checks. -/")
    out.append(f"theorem ok : cert.ok code = true :=\n  Bool.and_intro global_ok {prev}\n")
    hv = fc.homology()
    vals = ", ".join("true" if hv[k] else "false" for k in
                     ("acyclic", "rationally_acyclic", "torsion_free", "trivial_h1"))
    out.append("theorem low_ok : lall Block.lowOK (cert.toCert code).blocks = true := "
               "by decide +kernel\n")
    out.append(f"theorem values : HomologyValues.ofCert (cert.toCert code) = ⟨{vals}⟩ := by\n"
               "  decide +kernel\n")
    out.append("/-- The homology values of the space. -/")
    out.append(f"theorem agrees : (⟨{vals}⟩ : HomologyValues).Agrees code.Space :=\n"
               "  values ▸ HomologyValues.agrees_ofCert (FCert.sound ok) low_ok\n")
    out.append(f"end {name}\n")
    return "\n".join(out), fc


FAST_HEADER = """/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FullHomologyCertValues

/-!
# {title}

Generated by `uv run tools/finite_t0_homology_certificates.py`; do not edit by hand.

{what}

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HomologyCert

open Code

-- The tables are generated data, long by nature (as in the other generated files).
set_option linter.longDeclaration false

"""


def fast_module(name: str, down: Order, title: str, what: str, threshold: int = 500,
                chunk: int = 400) -> tuple[str, FastCertificate]:
    """A whole Lean module with the fast certificate of a poset."""
    body, fc = lean_fast_certificate(name, down, what[0].upper() + what[1:] + ".", threshold,
                                     chunk)
    import textwrap
    what_text = textwrap.fill(
        f"A fast homology certificate (`TopologyByExample.Wip.FiniteT0FullHomologyCertFast`) for "
        f"{what}, checked by the kernel in chunks, and the four homology values of its space "
        "(`agrees`).", 100)
    text = (FAST_HEADER.format(title=title, what=what_text) + body
            + "end TopologyByExample.FinitePoset.HomologyCert\n")
    return text, fc


def lean_ident(name: str) -> str:
    """A Lean identifier from a witness name."""
    out = "".join(ch if ch.isalnum() else "_" for ch in name)
    return "Core_" + out.strip("_")


def check_fast_module(path: Path, lean_dir: Path, timeout: int = 600) -> dict:
    """Compile a generated module with `lake env lean`; time and memory of the run."""
    import resource
    import subprocess
    start = time.time()
    try:
        proc = subprocess.run(["lake", "env", "lean", "-DElab.async=false", str(path.resolve())],
                              check=False, cwd=lean_dir, capture_output=True, text=True, timeout=timeout)
        ok, err = proc.returncode == 0, (proc.stdout + proc.stderr)[-2000:]
    except subprocess.TimeoutExpired:
        ok, err = False, f"timeout after {timeout} s"
    after = resource.getrusage(resource.RUSAGE_CHILDREN)
    rss = after.ru_maxrss if sys.platform == "darwin" else after.ru_maxrss * 1024
    return {"ok": ok, "seconds": round(time.time() - start, 2),
            "max_rss_gb": round(rss / 2 ** 30, 2), "error": "" if ok else err}


# ---------------------------------------------------------------- witnesses


def components_and_cores(path: Path):
    sys.path.insert(0, str(Path(__file__).parent))
    from finite_poset_constructions import order_from_cover_list
    from finite_poset_search import beat_core, connected_components, upper_sets
    ws = json.loads(path.read_text())["witnesses"]
    cores: dict = {}
    for w in ws:
        down = order_from_cover_list(w["n"], w["covers"])
        up = upper_sets(down)
        n = len(down)
        adj = tuple(down[i] | up[i] for i in range(n))
        for comp in connected_components(adj, (1 << n) - 1):
            core = beat_core(comp, down, up)
            pts = sorted(bits(core))
            idx = {p: i for i, p in enumerate(pts)}
            sub = tuple(sum(1 << idx[q] for q in bits(down[p] & core)) for p in pts)
            entry = cores.setdefault(sub, {"witness": w["name"], "count": 0})
            entry["count"] += 1
    return cores


def measure(down: Order, threshold: int = 500) -> dict:
    cert = Certificates(down, threshold)
    betti, tors = cert.betti_torsion()
    row = {"points": len(down), "chains": len(all_tuples(down)), "betti": betti, "torsion": tors,
           "acyclic": cert.acyclic(), "rationally_acyclic": cert.acyclic(rational=True),
           "torsion_free": all(cert.torsion_free(L) for L in range(cert.top + 1)),
           "trivial_h1": cert.exact(2), "seconds": round(cert.seconds, 3)}
    row.update(cert.sizes())
    return row


EXAMPLES_HEADER = """/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FullHomologyCertBasic

/-!
# Certificate data for the worked examples

Generated by `uv run tools/finite_t0_homology_certificates.py --examples`; do not edit by hand.
The certificates are checked, and their consequences drawn, in
`TopologyByExample.Wip.FiniteT0FullHomologyCertExamples`.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HomologyCert.Examples

"""


def example_posets() -> list[tuple[str, Order, str]]:
    """The worked examples: the four-point circle and the face poset of the six-vertex
    projective plane."""
    sys.path.insert(0, str(Path(__file__).parent))
    from finite_poset_constructions import PROJECTIVE_PLANE, face_poset
    return [("Circle", (1, 2, 7, 11), "The four-point circle."),
            ("ProjectivePlane", face_poset(PROJECTIVE_PLANE),
             "The face poset of the six-vertex projective plane.")]


def examples_file() -> str:
    parts = [EXAMPLES_HEADER]
    for name, down, doc in example_posets():
        parts.append(lean_certificate(name, down, doc))
    parts.append("end TopologyByExample.FinitePoset.HomologyCert.Examples\n")
    return "\n".join(parts)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    parser.add_argument("--witnesses", type=Path,
                        default=Path("work/finite-poset-study/full32-witnesses-final.json"))
    parser.add_argument("--manifest", type=Path, help="measure every core; write JSON here")
    parser.add_argument("--verify", action="store_true", help="replay certificates in Python")
    parser.add_argument("--threshold", type=int, default=500,
                        help="largest fill-in of h allowed for one elimination")
    parser.add_argument("--examples", type=Path,
                        help="write the Lean data file of the worked examples here")
    parser.add_argument("--fast-dir", type=Path,
                        help="write a fast-certificate module for every core into this directory")
    parser.add_argument("--fast-report", type=Path,
                        help="with --fast-dir: compile each module, write timings here (JSON)")
    parser.add_argument("--lean-dir", type=Path, default=Path("lean"))
    parser.add_argument("--only", help="with --fast-dir: comma-separated witness names")
    parser.add_argument("--fast-module", type=Path,
                        help="write the fast-certificate module of the core of the one witness "
                             "named by --only here, with namespace --name")
    parser.add_argument("--name", help="with --fast-module: the namespace of the certificate")
    args = parser.parse_args()
    if args.examples:
        args.examples.write_text(examples_file(), encoding="utf-8")
    if args.manifest:
        cores = components_and_cores(args.witnesses)
        rows = []
        for down, entry in cores.items():
            row = {"witness": entry["witness"], "count": entry["count"], "down": list(down)}
            row.update(measure(down, args.threshold))
            if args.verify:
                Certificates(down, args.threshold).verify()
            rows.append(row)
        rows.sort(key=lambda r: (r["points"], r["chains"]))
        args.manifest.write_text(json.dumps(rows, indent=1) + "\n", encoding="utf-8")
        print(f"{len(rows)} cores", file=sys.stderr)
    if args.fast_dir:
        fast_all(args)
    if args.fast_module:
        cores = components_and_cores(args.witnesses)
        [(down, entry)] = [kv for kv in cores.items() if kv[1]["witness"] == args.only]
        text, _ = fast_module(args.name, down, f"Fast homology certificate: {args.only}",
                              f"the beat core of the space of `{args.only}`", args.threshold)
        args.fast_module.write_text(text, encoding="utf-8")


def fast_all(args) -> None:
    """Emit (and with `--fast-report`, compile) a fast certificate for every core."""
    cores = components_and_cores(args.witnesses)
    only = set(args.only.split(",")) if args.only else None
    args.fast_dir.mkdir(parents=True, exist_ok=True)
    report = []
    for down, entry in sorted(cores.items(), key=lambda kv: len(all_tuples(kv[0]))):
        if only and entry["witness"] not in only:
            continue
        ident = lean_ident(entry["witness"])
        row = {"witness": entry["witness"], "module": ident, "points": len(down)}
        try:
            text, fc = fast_module(ident, down, f"Fast homology certificate: {entry['witness']}",
                                   f"the beat core of a component of `{entry['witness']}`",
                                   args.threshold)
        except Exception as exc:  # noqa: BLE001 - reported, not hidden
            row.update(ok=False, error=f"generator: {exc!r}")
            report.append(row)
            continue
        path = args.fast_dir / f"{ident}.lean"
        path.write_text(text, encoding="utf-8")
        row.update(chains=sum(lv["nl"] for lv in fc.levels), W=fc.W, bytes=len(text),
                   homology=fc.homology())
        if args.fast_report:
            row.update(check_fast_module(path, args.lean_dir))
            print(row["witness"], row["ok"], row["seconds"], row["max_rss_gb"], file=sys.stderr)
        report.append(row)
    if args.fast_report:
        args.fast_report.write_text(json.dumps(report, indent=1) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
