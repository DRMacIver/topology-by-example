---
name: Under $\diamondsuit_{\mathrm{stat}}$, $\sigma$-compactness from a clopen partition and connectedness
kind: implication
hypotheses: [countably-paracompact, locally-relatively-compact, meta-lindelof, connected, density-at-most-c]
conclusion: sigma-compact
axioms: [diamond-for-stationary-systems]
status: lean
lean: TopologyByExample.DiamondCovers.sigma_of_connected
---
## Statement

Assume [diamond for stationary systems](../axioms/diamond-for-stationary-systems.md).
Let $X$ be [countably paracompact](../properties/countably-paracompact.md)
and [locally relatively compact](../properties/locally-relatively-compact.md),
of [density at most the continuum](../properties/density-at-most-c.md).
If $X$ is [meta-Lindelöf](../properties/meta-lindelof.md) and
[connected](../properties/connected.md), then $X$ is
[$\sigma$-compact](../properties/sigma-compact.md).

## Proof

Take a [partition into clopen $\sigma$-compact subspaces](diamond-stat-clopen-partition.md).
A nonempty clopen piece is all of a connected space. The empty space is also $\sigma$-compact. $\blacksquare$
