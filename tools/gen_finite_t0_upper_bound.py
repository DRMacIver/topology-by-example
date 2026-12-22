"""Finite T₀ upper bound data and checks."""

from __future__ import annotations

import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN_DIR = ROOT / "lean" / "TopologyByExample" / "Slices" / "FiniteT0"
CLAUSE_MODULES = ("Basic", "Basic2", "Maps", "Aut", "Homotopy")
N = 23

NAMES = (
    "discrete", "indiscrete", "empty", "size-one", "almost-discrete",
    "uniquely-homogeneous", "rigid", "abelian-homeomorphism-group", "normal",
    "completely-normal", "semiregular", "extremally-disconnected", "dim-at-most-one",
    "connected", "hereditarily-connected", "hyperconnected", "ultraconnected",
    "biconnected", "has-dispersion-point", "fixed-point-property",
    "homeomorphism-fixed-point-property", "h-space", "euler-characteristic-zero",
)

T, F = True, False

# (Lean name, clause as (coordinate, value) literals).  Each clause is proved valid in
# the hand-written modules `Slices/FiniteT0/UpperBound{Basic,Basic2,Maps,Aut,Homotopy}.lean`.
CLAUSES: tuple[tuple[str, tuple[tuple[int, bool], ...]], ...] = (
    ("clause_discrete_almostDiscrete", ((0, F), (4, F))),
    ("clause_discrete_completelyNormal", ((0, F), (9, T))),
    ("clause_discrete_semiregular", ((0, F), (10, T))),
    ("clause_discrete_extremallyDisconnected", ((0, F), (11, T))),
    ("clause_uniquelyHomogeneous_discrete", ((0, T), (5, F))),
    ("clause_indiscrete_uniquelyHomogeneous", ((1, F), (5, T))),
    ("clause_indiscrete_biconnected", ((1, F), (17, T))),
    ("clause_empty_indiscrete", ((1, T), (2, F))),
    ("clause_sizeOne_indiscrete", ((1, T), (3, F))),
    ("clause_empty_dispersion", ((2, F), (18, F))),
    ("clause_empty_eulerZero", ((2, F), (22, T))),
    ("clause_sizeOne_dispersion", ((3, F), (18, T))),
    ("clause_almostDiscrete_completelyNormal", ((4, F), (9, T))),
    ("clause_almostDiscrete_hfpp", ((4, F), (20, T))),
    ("clause_uniquelyHomogeneous_abelian", ((5, F), (7, T))),
    ("clause_rigid_abelian", ((6, F), (7, T))),
    ("clause_hereditarilyConnected_rigid", ((6, T), (14, F))),
    ("clause_normal_dimAtMostOne", ((8, F), (12, T))),
    ("clause_completelyNormal_normal", ((8, T), (9, F))),
    ("clause_ultraconnected_normal", ((8, T), (16, F))),
    ("clause_hereditarilyConnected_completelyNormal", ((9, T), (14, F))),
    ("clause_hyperconnected_extremallyDisconnected", ((11, T), (15, F))),
    ("clause_hyperconnected_connected", ((13, T), (15, F))),
    ("clause_ultraconnected_connected", ((13, T), (16, F))),
    ("clause_biconnected_connected", ((13, T), (17, F))),
    ("clause_fpp_connected", ((13, T), (19, F))),
    ("clause_hereditarilyConnected_hyperconnected", ((14, F), (15, T))),
    ("clause_dispersion_biconnected", ((17, T), (18, F))),
    ("clause_fpp_hfpp", ((19, F), (20, T))),
    ("clause_discrete_hfpp_sizeOne", ((0, F), (3, T), (20, F))),
    ("clause_discrete_abelian_uniquelyHomogeneous", ((0, F), (5, T), (7, F))),
    ("clause_normal_eulerZero_discrete", ((0, T), (8, F), (22, F))),
    ("clause_semiregular_extremallyDisconnected_discrete", ((0, T), (10, F), (11, F))),
    ("clause_extremallyDisconnected_discrete_hSpace", ((0, T), (11, F), (21, T))),
    ("clause_rigid_indiscrete_hfpp", ((1, T), (6, F), (20, T))),
    ("clause_normal_empty_hSpace", ((2, T), (8, F), (21, T))),
    ("clause_extremallyDisconnected_eulerZero_empty", ((2, T), (11, F), (22, F))),
    ("clause_almostDiscrete_semiregular_extremallyDisconnected", ((4, F), (10, T), (11, T))),
    ("clause_almostDiscrete_ultraconnected_dispersion", ((4, F), (16, F), (18, T))),
    ("clause_biconnected_almostDiscrete_extremallyDisconnected", ((4, T), (11, T), (17, F))),
    ("clause_dispersion_rigid_hereditarilyConnected", ((6, F), (14, T), (18, F))),
    ("clause_dispersion_abelian_dimAtMostOne", ((7, F), (12, T), (18, F))),
    ("clause_normal_connected_ultraconnected", ((8, F), (13, F), (16, T))),
    ("clause_completelyNormal_hyperconnected_hereditarilyConnected", ((9, F), (14, T), (15, F))),
    ("clause_biconnected_completelyNormal_dispersion", ((9, T), (17, F), (18, T))),
    ("clause_extremallyDisconnected_connected_hyperconnected", ((11, F), (13, F), (15, T))),
    ("clause_connected_hSpace_fpp", ((13, F), (19, T), (21, F))),
    ("clause_connected_hSpace_eulerZero", ((13, F), (21, F), (22, F))),
    ("clause_normal_dispersion_discrete_almostDiscrete", ((0, T), (4, T), (8, F), (18, F))),
    ("clause_completelyNormal_semiregular_rigid_discrete",
     ((0, T), (6, F), (9, F), (10, F))),
    ("clause_dispersion_dimAtMostOne_abelian_normal", ((7, T), (8, T), (12, F), (18, F))),
    ("clause_completelyNormal_semiregular_abelian_hfpp",
     ((0, T), (7, F), (9, F), (10, F), (20, T))),
)


def witness_words() -> list[int]:
    """The 230 words of the witness modules, in order."""
    by_batch: dict[str, list[int]] = {}
    for path in sorted((LEAN_DIR / "Witnesses").glob("Batch*.lean")):
        match = re.search(r"Words : List ℕ :=\s*\[([^\]]*)\]", path.read_text(encoding="utf-8"))
        if match is None:
            raise ValueError(f"no word list in {path}")
        by_batch[path.stem] = [int(x) for x in re.findall(r"\d+", match.group(1))]
    for path in sorted(LEAN_DIR.glob("BundlePart*.lean")):
        txt = path.read_text(encoding="utf-8")
        for part in re.split(r"(?=^-- Source: )", txt, flags=re.M):
            m_src = re.match(r"-- Source: TopologyByExample\.Slices\.FiniteT0\.Witnesses\.(Batch\d+)", part)
            if not m_src:
                continue
            batch_name = m_src.group(1)
            match = re.search(r"Words : List ℕ :=\s*\[([^\]]*)\]", part)
            if match is None:
                raise ValueError(f"no word list in {path} ({batch_name})")
            by_batch[batch_name] = [int(x) for x in re.findall(r"\d+", match.group(1))]
    words: list[int] = []
    for batch_name in sorted(by_batch):
        words += by_batch[batch_name]
    return words


def satisfies(word: int, clause: tuple[tuple[int, bool], ...]) -> bool:
    return any(((word >> i) & 1 == 1) == b for i, b in clause)


def models(clauses) -> list[int]:
    """All words below 2^N satisfying every clause."""
    try:
        from topology_by_example import _query
    except Exception:
        _query = None
    if _query is not None and hasattr(_query, "Projector"):
        cnf = [[(i + 1) if b else -(i + 1) for i, b in cl] for cl in clauses]
        proj = _query.Projector(N, cnf)
        res = proj.project(list(range(1, N + 1)), [], 10_000, 10_000_000)
        if isinstance(res, list):
            return sorted(int(s[::-1], 2) for s in res)
    size = 1 << N
    every = (1 << size) - 1

    def lit(i: int, b: bool) -> int:
        mask, width = ((1 << (1 << i)) - 1) << (1 << i), 1 << (i + 1)
        while width < size:
            mask |= mask << width
            width *= 2
        return mask if b else every ^ mask

    masks = {(i, b): lit(i, b) for i in range(N) for b in (False, True)}
    alive = every
    for clause in clauses:
        sat = 0
        for literal in clause:
            sat |= masks[literal]
        alive &= sat
    if alive.bit_count() > 10_000:
        raise ValueError(f"the clauses allow {alive.bit_count()} rows")
    found = []
    while alive:
        low = alive & -alive
        found.append(low.bit_length() - 1)
        alive ^= low
    return found


class Node:
    __slots__ = ("kind", "value", "no", "yes")

    def __init__(self, kind, value, no=None, yes=None):
        self.kind, self.value, self.no, self.yes = kind, value, no, yes


def certificate(clauses, words: list[int]) -> Node:
    """A decision tree: split on coordinates until a clause is falsified or a word is fixed."""
    index = {w: j for j, w in enumerate(words)}

    def build(pos: int, neg: int) -> Node:
        for k, clause in enumerate(clauses):
            if all((neg if b else pos) >> i & 1 for i, b in clause):
                return Node("reject", k)
        if pos | neg == (1 << N) - 1:
            return Node("accept", index[pos])
        free = [i for i in range(N) if not (pos | neg) >> i & 1]
        # Prefer a coordinate whose value some live clause is waiting for; then the most frequent.
        best, score = free[0], (-1, -1)
        for i in free:
            unit = sum(1 for clause in clauses
                       if any(j == i for j, _ in clause)
                       and all((neg if b else pos) >> j & 1 for j, b in clause if j != i))
            freq = sum(1 for clause in clauses for j, _ in clause if j == i
                       and not any(((pos if b else neg) >> j2 & 1) for j2, b in clause))
            if (unit, freq) > score:
                best, score = i, (unit, freq)
        return Node("split", best, build(pos, neg | 1 << best), build(pos | 1 << best, neg))

    return build(0, 0)


def count(node: Node) -> int:
    return 1 if node.kind != "split" else 1 + count(node.no) + count(node.yes)
