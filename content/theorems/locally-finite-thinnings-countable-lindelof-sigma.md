---
name: Locally finite thinnings in Lindelöf Σ-spaces
kind: general
concerns: {properties: [lindelof-sigma, countable, countable-extent]}
status: lean
lean: TopologyByExample.CoverGames.HasLocallyFiniteThinnings.countable_index
---
## Statement

Let $(S_i)_{i\in I}$ be an indexed family of nonempty subsets of
a [Lindelöf Σ-space](../properties/lindelof-sigma.md).
If every infinite subfamily contains an infinite locally finite
subfamily, then $I$ is countable.

## Proof

Each compact set meets only finitely many $S_i$. Otherwise thin
the indices of sets meeting it to an infinite locally finite
subfamily. Every point has a neighbourhood meeting only finitely
many of those sets. A finite subcover of the compact set by these
neighbourhoods gives a contradiction.

Pick $x_i\in S_i$ for each $i$. The set of chosen points meets
each compact set only finitely, so it is
[countable](lindelof-sigma-finite-compact-traces.md).
Each point is chosen only finitely often since a singleton is
compact. Hence the index set is countable. $\blacksquare$
