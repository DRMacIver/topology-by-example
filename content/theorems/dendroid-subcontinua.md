---
name: 'Subcontinua of dendroids'
kind: general
concerns:
  properties: [continuum-space, metrizable, arc-connected]
status: lean
lean: TopologyByExample.PlanarLipschitz.dendroid_subcontinuum
---
## Statement

Every nondegenerate subcontinuum of a
[dendroid](dendroid-endpoints-exist.md) is a dendroid.

## Proof

Let $K$ be a nondegenerate subcontinuum of the dendroid $X$.
It is already compact and metrizable. Two subcontinua of $K$
are subcontinua of $X$, so their intersection is connected or
empty.

For distinct $a,b\in K$, take an arc $A$ in $X$ from $a$ to $b$.
Then $A\cap K$ is connected and contains both endpoints of $A$.
A connected subset of an interval containing both endpoints is
the whole interval. Thus $A\subseteq K$, giving
[arc connectedness](../properties/arc-connected.md). $\blacksquare$
