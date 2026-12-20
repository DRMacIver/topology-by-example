"""Finite T₀ doubles data and checks."""

from __future__ import annotations

from dataclasses import dataclass
from pathlib import Path
import re

DIRECTORY = Path(__file__).resolve().parents[1] / "lean/TopologyByExample/Wip"
BASE = "ReducedCosets"
PRESERVED = (8, 9, 10, 11, 12, 21, 23, 24, 25, 26, 29, 30, 31)
PRESERVED_MASK = sum(1 << i for i in PRESERVED)


@dataclass(frozen=True, order=True)
class Source:
    points: int
    word: int
    namespace: str


def double(word: int, *, connected_only: bool = True) -> int | None:
    """Mirror FastSum.doubleRow on nondiscrete rows, optionally restricting the seed list."""
    if (connected_only and not word & (1 << 13)) or word & 1:
        return None
    return (word & PRESERVED_MASK) | ((word & (1 << 6)) << 1)


def allowed() -> set[int]:
    text = (DIRECTORY / "FiniteT0FullUpperBound.lean").read_text()
    chunks = re.findall(r"def allowedWords\d+ : List ℕ :=\s*\[([\d\s,]+)\]", text)
    return {int(w) for chunk in chunks for w in chunk.split(",")}


def sources(module: str = BASE) -> dict[int, Source]:
    """Follow the cumulative word lists, ignoring unrelated working modules."""
    text = (DIRECTORY / f"FiniteT0{module}.lean").read_text()
    expr = text.split("def words : List ℕ :=", 1)[1].split("\n\n", 1)[0].strip()
    result = {}
    if expr.startswith("["):
        sizes = {int(w): int(n) for w, n in re.findall(
            r"The witness `reduced (\d+)`, with (\d+) points", text)}
        for value in expr.strip("[]").split(","):
            word = int(value)
            # Some early modules refer to codes defined elsewhere.
            result[word] = Source(sizes.get(word, 0), word, module)
    else:
        for part in expr.split("++"):
            name = part.strip().removesuffix(".words")
            child = sources(name)
            assert result.keys().isdisjoint(child)
            result.update(child)
    return result


def additions(base: dict[int, Source]) -> dict[int, Source]:
    result = {}
    for source in sorted(base.values()):
        target = double(source.word)
        if target is not None and target not in base and source.points:
            result.setdefault(target, source)
    return dict(sorted(result.items()))
