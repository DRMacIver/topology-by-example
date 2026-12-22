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


def example_posets() -> list[tuple[str, Order, str]]:
    """The worked examples: the four-point circle and the face poset of the six-vertex
    projective plane."""
    sys.path.insert(0, str(Path(__file__).parent))
    from finite_poset_constructions import PROJECTIVE_PLANE, face_poset
    return [("Circle", (1, 2, 7, 11), "The four-point circle."),
            ("ProjectivePlane", face_poset(PROJECTIVE_PLANE),
             "The face poset of the six-vertex projective plane.")]


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    parser.add_argument("--witnesses", type=Path,
                        default=Path("work/finite-poset-study/full32-witnesses-final.json"))
    parser.add_argument("--manifest", type=Path, help="measure every core; write JSON here")
    parser.add_argument("--verify", action="store_true", help="replay certificates in Python")
    parser.add_argument("--threshold", type=int, default=500,
                        help="largest fill-in of h allowed for one elimination")
    args = parser.parse_args()
    if not args.manifest:
        parser.error("--manifest is required")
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


if __name__ == "__main__":
    main()
