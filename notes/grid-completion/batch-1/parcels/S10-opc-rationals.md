# Parcel S10: the one-point compactification of the rationals

Brief for one agent. Size: **small** (1 constructed row, one medium proof). Depends on: the property phase
being integrated. Starts at once.

Read: `CLAUDE.md`; `content/README.md` ("Spaces", "Values", "Results", "Adding a space"); `content/STYLE.md`;
`content/spaces/rational-sequence-compactification/` (another one-point compactification);
`lean/TopologyByExample/Operators/OnePoint.lean`; research §1.2–§1.3, §4.

## Row

`uv run tools/new_space.py opc-rationals --pibase S000029 --construction "one-point-compactification(rationals)"`
(book #35; name "One-point compactification of the rationals"; Lean type `OnePoint ℚ`). 33 cells come
from the transfers. Assert (research §1.3):

| value | argument | difficulty |
|---|---|---|
| strongly connected | for continuous f with f(∞) = c and ε > 0, f⁻¹(c − ε, c + ε) contains the complement of a compact, hence nowhere dense, K ⊆ ℚ; every nonempty open subset of ℚ meets ℚ ∖ K, so |f(q) − c| < 2ε for all q | medium |
| ¬first countable | given compact Kₙ ⊆ ℚ (each nowhere dense), choose xₙ ∈ (−1/n, 1/n) outside K₁ ∪ … ∪ Kₙ; S = {0} ∪ {xₙ} is compact and the neighbourhood of ∞ off S contains no complement of a Kₙ | easy |
| ¬semiregular | every neighbourhood of ∞ is dense, so the only regular open set containing ∞ is the whole space | easy |
| sequentially compact | a sequence lies in a compact subset of ℚ or has a subsequence converging to ∞ | easy–medium |
| *countable*, *no isolated point* (facts) | | easy |

Side conditions `nonempty`, `nontrivial`. Check with `remaining opc-rationals` that nothing else is needed.

## Results

Removing the point at infinity leaves a totally disconnected space, so ∞ is a dispersion point (easy);
the space is strongly connected though not hyperconnected (the row's two values, contrasted; a result only
if it says more than the row, e.g. "every continuous real function is constant although ℚ has disjoint
nonempty open sets").

## Done when

`--check` reports no unsettled cell; Wip file clean; hand back. Commit your files to `main` as checkpoints,
with the session's trailer.
