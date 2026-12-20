---
name: One sequence converging to every point
order: 15
status: lean
lean: TopologyByExample.LiftHull.exists_universal_sequence
---
## Statement

There is an injective sequence in the ultrafilter lift space
converging to every point.

## Proof

Take leaves with tags $n\in\mathbb N$ and rational heights tending
to zero. Distinct tags give distinct points. Every neighbourhood of
every point [contains all sufficiently low points](small-heights.md),
so it contains a tail of the sequence. $\blacksquare$
