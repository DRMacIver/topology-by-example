---
name: Under $\diamondsuit_{\mathrm{stat}}$, $\sigma$-compactness from a clopen partition and pseudocompactness
kind: implication
hypotheses: [countably-paracompact, locally-relatively-compact, meta-lindelof, pseudocompact, density-at-most-c]
conclusion: sigma-compact
axioms: [diamond-for-stationary-systems]
status: lean
lean: TopologyByExample.DiamondCovers.sigma_of_pseudo
---
## Statement

Assume [diamond for stationary systems](../axioms/diamond-for-stationary-systems.md).
Let $X$ be [countably paracompact](../properties/countably-paracompact.md)
and [locally relatively compact](../properties/locally-relatively-compact.md),
of [density at most the continuum](../properties/density-at-most-c.md).
If $X$ is [meta-Lindelöf](../properties/meta-lindelof.md) and
[pseudocompact](../properties/pseudocompact.md), then $X$ is
[$\sigma$-compact](../properties/sigma-compact.md).

## Proof

Take a [partition into clopen $\sigma$-compact subspaces](diamond-stat-clopen-partition.md).
Infinitely many pieces would allow us to select distinct nonempty pieces
$P_n$ for $n\in\mathbb N$. The function equal to $n$ on $P_n$ and zero
on the remaining pieces is continuous and unbounded. Thus there are only
finitely many pieces, whose union is $\sigma$-compact. $\blacksquare$
