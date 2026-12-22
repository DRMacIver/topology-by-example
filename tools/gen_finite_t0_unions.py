"""Certify additional rows using disjoint sums and caps on coded witnesses."""

from __future__ import annotations

import itertools
import re

import gen_finite_t0_doubles as doubles
from gen_finite_t0_witnesses import euler

BOTH = sum(1 << i for i in (6, 7, 8, 9, 10, 11, 12, 23, 24, 25, 26, 29, 30))
EITHER = (1 << 20) | (1 << 21)


def _read_ns_source(ns: str) -> str:
    direct = doubles.DIRECTORY / f"FiniteT0{ns}.lean"
    if direct.exists():
        return direct.read_text()
    marker = f"-- Source: TopologyByExample.Wip.FiniteT0{ns}\n"
    promoted_dir = doubles.DIRECTORY.parent / "Slices/FiniteT0"
    if promoted_dir.exists():
        for path in sorted(promoted_dir.rglob("*.lean")):
            txt = path.read_text()
            if marker in txt:
                return txt
    raise FileNotFoundError(direct)


def codes(base: dict[int, doubles.Source], *, projected: bool = False) -> dict[int, tuple[int, ...]]:
    """Read explicit order masks, optionally including the early shared witnesses."""
    shared = {}
    if projected:
        finite_t0_dir = doubles.DIRECTORY.parent / "Slices/FiniteT0"
        batches = finite_t0_dir / "Witnesses"
        batch_texts = [path.read_text() for path in sorted(batches.glob("Batch*.lean"))]
        if finite_t0_dir.exists():
            for path in sorted(finite_t0_dir.glob("BundlePart*.lean")):
                txt = path.read_text()
                for part in re.split(r"(?=^-- Source: )", txt, flags=re.M):
                    if part.startswith("-- Source: TopologyByExample.Slices.FiniteT0.Witnesses.Batch"):
                        batch_texts.append(part)
        for text in batch_texts:
            for name, rows in re.findall(r"def (w\d+) : Code := ⟨\[([\d\s,]*)\]", text):
                shared["Witnesses." + name] = tuple(map(int, rows.split(","))) if rows else ()
    result = {}
    for ns in sorted({s.namespace for s in base.values()}):
        text = _read_ns_source(ns)
        codes = {name: tuple(map(int, rows.split(","))) for name, rows in
                 re.findall(r"def (w\d+) : Code := ⟨\[([\d\s,]+)\]", text)}
        codes.update(shared)
        pattern = (r"theorem row(\d+)(?: \(a : base\.RealisesWord32 \d+\))?"
                   r"(?:\s+\(h : right\d+\.RealisesWord32 \d+\))? :\s+"
                   r"((?:Witnesses\.)?w\d+)\.RealisesWord32")
        for word, name in re.findall(pattern, text):
            w = int(word)
            if w in base and name in codes and ns == base[w].namespace:
                result[w] = codes[name]
    return result


def metrics(base: dict[int, doubles.Source]) -> dict[int, tuple[int, int]]:
    """Recover size and Euler number for explicit nondiscrete codes."""
    return {w: (len(down), euler(down)) for w, down in codes(base).items() if not w & 1}


def candidates(data: dict[int, tuple[int, int]]) -> dict[int, tuple[int, int, int]]:
    """Choose a smallest eligible pair per word, larger summand first."""
    try:
        from topology_by_example._query import unions_candidates as _native_candidates
    except ImportError:
        _native_candidates = None
    if _native_candidates is not None:
        items = [(w, data[w][0], data[w][1]) for w in sorted(data, key=lambda w: -data[w][0])]
        return {w: (s, x, y) for w, s, x, y in _native_candidates(items, BOTH, EITHER)}
    best = {}
    for x, y in itertools.combinations(sorted(data, key=lambda w: -data[w][0]), 2):
        n, e = data[x]
        m, f = data[y]
        # A larger connected summand is invariant. Otherwise require
        # counterexamples to commutativity and to fixed points on the sum.
        invariant = x & (1 << 13) and n > m
        if not invariant and ((x | y) & (1 << 20) or (x & y) & (1 << 7)):
            continue
        word = (x & y & BOTH) | ((x | y) & EITHER) | ((e + f == 0) << 31)
        pair = n + m, x, y
        if word not in best or pair < best[word]:
            best[word] = pair
    return best


def caps(words: set[int]) -> dict[int, int]:
    """Put one successor above each maximum, turning off semiregularity."""
    return {w ^ (1 << 10): w for w in words
            if w & (1 << 10) and not w & ((1 << 8) | (1 << 11))}
