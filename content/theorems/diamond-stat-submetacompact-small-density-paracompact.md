---
name: Under $\diamondsuit_{\mathrm{stat}}$, countably paracompact, locally relatively compact submetacompact spaces of density at most $\mathfrak c$ are paracompact
kind: implication
hypotheses: [countably-paracompact, locally-relatively-compact, submetacompact, density-at-most-c]
conclusion: paracompact
axioms: [diamond-for-stationary-systems]
status: lean
lean: TopologyByExample.DiamondCovers.para_of_submeta
---
## Statement

Assume [diamond for stationary systems](../axioms/diamond-for-stationary-systems.md).
Let $X$ be [countably paracompact](../properties/countably-paracompact.md)
and [locally relatively compact](../properties/locally-relatively-compact.md),
of [density at most the continuum](../properties/density-at-most-c.md).
If $X$ is [submetacompact](../properties/submetacompact.md), then $X$ is
[paracompact](../properties/paracompact.md).

## Proof

Take a [partition into clopen $\sigma$-compact subspaces](diamond-stat-clopen-partition.md).
Each piece is [Lindelöf](sigma-compact-implies-lindelof.md) and
[countably paracompact as a closed subspace](closed-subspace-countably-paracompact.md),
hence [paracompact](lindelof-countably-paracompact-implies-paracompact.md).
Given an open cover, take a locally finite open refinement on each piece.
The union of these refinements is open and locally finite in $X$,
since each point has an open neighbourhood contained in its own piece. $\blacksquare$
